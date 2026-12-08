#!/usr/bin/env python3
"""Read-only static proofs for selected 26C5035r SkyLight paths; writes only JSON."""
import argparse
import bisect
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import struct
import subprocess

TASK = Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes')
ARCHIVE = Path('/Users/barut/macOS-API-Research')
EXPANDED = Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded/open-ends')


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output', type=Path, default=Path(__file__).with_name('proof.json'))
    args = p.parse_args()
    resolver_path = TASK / 'evidence/sol/host-cache/resolve-islands.py'
    saved_path = resolver_path.with_name('resolved-islands.json')
    frozen = json.loads(saved_path.read_text())
    if sha(resolver_path) != frozen['recipe_sha256']:
        raise ValueError('Frozen resolver identity changed')
    rmod = load_module('frozen_resolver', resolver_path)
    fmod = load_module('retained_image_reader', ARCHIVE / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py')
    reader = rmod.Reader(Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld'))
    current = subprocess.check_output(['/usr/bin/sw_vers'], text=True)
    if '26C5035r' not in current:
        raise ValueError('Host no longer has selected build')
    installed_map = Path(frozen['installed_map'])
    if sha(installed_map) != frozen['map_sha256']:
        raise ValueError('Installed cache map changed')
    contexts, ims, functions, asm = {}, {}, {}, {}
    for build, sid in (('26B123', '27.2-26B123-arm64e'), ('26C5035r', '27.3-26C5035r-arm64e')):
        folder = ARCHIVE / 'snapshots' / sid
        manifest = json.loads((folder / 'manifest.json').read_text())
        inv = {x['path']: x for x in json.loads((folder / manifest['inventory_path']).read_text())}
        binary = folder / 'Binaries/SkyLight'
        digest = sha(binary)
        if digest != inv['Binaries/SkyLight']['sha256']:
            raise ValueError('Archive input hash differs from inventory')
        contexts[build] = {'snapshot': sid, 'architecture': manifest['architecture'], 'binary': str(binary), 'sha256': digest}
        ims[build] = fmod.Image(binary)
        functions[build] = ims[build].functions()
        index = EXPANDED / (build + '-SkyLight') / 'index.tsv'
        rows = {}
        for line_number, line in enumerate(index.read_text().splitlines(), 1):
            parts = line.split('\t')
            source = index.parent / (parts[0] + '.asm')
            if not source.exists():
                continue
            source_info = {'path': str(source), 'sha256': sha(source), 'index': str(index), 'index_line': line_number}
            for n, text in enumerate(source.read_text().splitlines(), 1):
                match = re.match(r'^([0-9a-fA-F]+)\s+(.*)', text)
                if match:
                    rows[int(match[1], 16)] = (text, source_info, n)
        asm[build] = rows
    host_image = ims['26C5035r']

    def bytes_proof(address, count):
        data, loc, mapping = reader.read(address, count)
        sec = host_image.section_for(address)
        old = None
        if sec is not None and address + count <= sec[2] + sec[3]:
            off = sec[4] + address - sec[2]
            old = {'path': contexts['26C5035r']['binary'], 'file_offset': hex(off),
                   'same_bytes': host_image.data[off:off + count] == data}
            if not old['same_bytes']:
                raise ValueError('Selected installed/archive bytes differ')
        return {'address': hex(address), 'size': count, 'bytes_hex': data.hex(), 'host_source': loc, 'archive': old}, data, mapping

    def pointer(address):
        proof, data, mapping = bytes_proof(address, 8)
        raw = struct.unpack('<Q', data)[0]
        with open(mapping['file']['path'], 'rb') as f:
            f.seek(mapping['slide_info_file_offset'])
            version, ps, count, _, add = struct.unpack('<4IQ', f.read(24))
            page = (address - mapping['address']) // ps
            f.seek(mapping['slide_info_file_offset'] + 24 + page * 2)
            first = struct.unpack('<H', f.read(2))[0]
            f.seek(mapping['file_offset'] + page * ps)
            content = f.read(ps)
        if version != 5 or first == 0xffff or page >= count:
            raise ValueError('Pointer not covered by slide v5')
        seen, cursor = set(), first
        while cursor < ps:
            if cursor in seen:
                raise ValueError('Slide chain cycle')
            seen.add(cursor)
            word = struct.unpack_from('<Q', content, cursor)[0]
            delta = (word >> 52) & 2047
            if not delta:
                break
            cursor += delta * 8
        if (address - mapping['address']) % ps not in seen:
            raise ValueError('Pointer absent from chain')
        auth = raw >> 63
        target = add + (raw & ((1 << 34) - 1))
        if not auth:
            target |= ((raw >> 34) & 255) << 56
        proof.update({'raw': hex(raw), 'target': hex(target), 'slide_version': version,
                      'slide_value_add': hex(add), 'page': page, 'page_start': first,
                      'chain_member': True, 'authenticated_format': auth,
                      'runtime_pac_authenticated': False})
        return proof

    memory = {}
    for label, address, size in (('mig_header', 0x1e223b698, 32), ('mig_descriptor', 0x1e2241bf8, 40),
                                  ('vtable_header', 0x1e22368b0, 16), ('entitlement_cfstring', 0x1e2250770, 32),
                                  ('entitlement_string', 0x182c80593, 44), ('touch_storage_initial', 0x1eb1abe44, 1)):
        memory[label] = bytes_proof(address, size)[0]
    pointers = {label: pointer(a) for label, a in (
        ('mig_demux', 0x1e223b698), ('mig_stub', 0x1e2241c00), ('safe_aperture', 0x1e2236a10),
        ('rotation', 0x1e2236b08), ('noncompositing_capability', 0x1e2236f08),
        ('entitlement_right_record', 0x1e0239f78), ('entitlement_cfstring_bytes', 0x1e2250780))}
    header = struct.unpack('<QIII4xQ', bytes.fromhex(memory['mig_header']['bytes_hex']))
    descriptor = struct.unpack('<QQIIQI4x', bytes.fromhex(memory['mig_descriptor']['bytes_hex']))
    message_id, start = 0x77b8, header[1]
    calculated_descriptor = 0x1e223b698 + 32 + (message_id - start) * 40
    if calculated_descriptor != 0x1e2241bf8 or pointers['mig_stub']['target'] != '0x182b84908':
        raise ValueError('MIG descriptor equation did not resolve selected receiver')
    mig = {'message_id': message_id, 'start': start, 'end': header[2], 'max_reply_size': header[3],
           'subsystem_header_bytes': 32, 'routine_stride': 40, 'calculated_descriptor': hex(calculated_descriptor),
           'argc': descriptor[2], 'descriptor_count': descriptor[3], 'routine_max_reply_size': descriptor[5]}
    sdk_mig = Path('/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/mach/mig.h')
    mig['format_reference'] = {'path': str(sdk_mig), 'sha256': sha(sdk_mig), 'lines': [105, 129],
                               'scope': 'local SDK structure reference, no SDK dataset captured'}
    images = rmod.text_images(Path(frozen['retained_map']))
    additional = []
    for stub in (0x1880803c0, 0x18807acb0, 0x18807e1b0, 0x18807a4a0, 0x188072f30):
        row = rmod.resolve(reader, stub)
        image = [x for x in images if x['base'] <= row['unslid_target'] < x['end']][0]
        info, exports = rmod.image_exports(reader, image)
        row['target_image'] = info
        row['actual_exports'] = [x for x in exports if x['target'] == row['unslid_target']]
        additional.append(row)

    # Existing bounded Ghidra exports supply most snippets. Only absent caller
    # snippets use normal static otool; no complete disassembly is saved here.
    fallback = {}
    def instruction_rows(build):
        if build not in fallback:
            cmd = ['otool', '-tvV', contexts[build]['binary']]
            result = subprocess.run(cmd, capture_output=True, text=True, check=True)
            if result.stderr:
                raise ValueError('otool produced diagnostics')
            info = {'command': cmd, 'exit_code': result.returncode,
                    'stdout_sha256': hashlib.sha256(result.stdout.encode()).hexdigest()}
            rows = {}
            for n, text in enumerate(result.stdout.splitlines(), 1):
                match = re.match(r'^([0-9a-fA-F]{8,16})\s+(.*)', text)
                if match:
                    rows[int(match[1], 16)] = (text, info, n)
            fallback[build] = rows
        return fallback[build]

    snippets = []
    def snippet(label, build, a, e):
        rows = asm[build]
        if not all(pc in rows for pc in range(a, e, 4)):
            rows = instruction_rows(build)
        selected = [rows[pc] for pc in range(a, e, 4)]
        image = ims[build]
        offset = image.text[4] + a - image.text[2]
        snippets.append({'label': label, 'build': build, 'start': hex(a), 'end_exclusive': hex(e),
                         'binary_file_offset': hex(offset), 'bytes_hex': image.data[offset:offset + e - a].hex(),
                         'source': selected[0][1], 'source_lines': [selected[0][2], selected[-1][2]],
                         'instructions': [x[0] for x in selected]})
    ranges = [
        ('receiver_validation_and_gate', '26C5035r', 0x182b84924, 0x182b84944),
        ('receiver_state_application', '26C5035r', 0x182b849a8, 0x182b849c4),
        ('receiver_denial_code', '26C5035r', 0x182b849e0, 0x182b84a04),
        ('old_receiver_entitled_stub', '26B123', 0x182b5ed8c, 0x182b5edb0),
        ('audit_callback_security_calls', '26C5035r', 0x182736e50, 0x182736e94),
        ('cached_rights_callback_arguments', '26C5035r', 0x182737504, 0x182737518),
        ('current_format_version', '26C5035r', 0x182af29c8, 0x182af29e4),
        ('old_format_version', '26B123', 0x182ace340, 0x182ace35c),
        ('server_capability_serialization', '26C5035r', 0x182af3ed0, 0x182af3f40),
        ('old_server_serialization_end', '26B123', 0x182acf7d0, 0x182acf810),
        ('client_capability_destination', '26C5035r', 0x18284a5b0, 0x18284a5e4),
        ('client_record_copy', '26C5035r', 0x18284a5e4, 0x18284a608),
        ('old_client_version10_decode', '26B123', 0x18282a174, 0x18282a190),
        ('byte_decoder_copy', '26C5035r', 0x1827f999c, 0x1827f99e8),
        ('capability_rotation_and_once_flag', '26C5035r', 0x182ad6348, 0x182ad63a4),
        ('capability_feature_selector', '26C5035r', 0x182b07654, 0x182b07678)]
    for row in ranges:
        snippet(*row)
    target = 0x182a124dc
    image, fs = ims['26C5035r'], functions['26C5035r']
    starts, callers = [a for _, a, _ in fs], []
    text = image.data[image.text[4]:image.text[4] + image.text[3]]
    for index, (word,) in enumerate(struct.iter_unpack('<I', text)):
        if word & 0xfc000000 not in (0x94000000, 0x14000000):
            continue
        pc = image.text[2] + index * 4
        if pc + fmod.sx(word & 0x3ffffff, 26) * 4 != target:
            continue
        name, a, e = fs[bisect.bisect_right(starts, pc) - 1]
        callers.append({'call_site': hex(pc), 'function': name, 'function_start': hex(a),
                        'function_end_exclusive': hex(e), 'instruction': hex(word)})
        snippet('window_flags_argument_' + hex(pc), '26C5035r', pc - 32, pc + 20)
    result = {'schema_version': 1, 'scope': 'Static selected-byte and bounded-code proofs; no target execution or extraction',
              'sw_vers': current, 'snapshot_inputs': contexts, 'installed_map_sha256': sha(installed_map),
              'frozen_resolver': {'path': str(resolver_path), 'sha256': sha(resolver_path),
                                  'saved_evidence': str(saved_path), 'saved_evidence_sha256': sha(saved_path)},
              'memory_proofs': memory, 'pointer_proofs': pointers, 'mig': mig,
              'additional_stub_resolutions': additional, 'named_vm_snippets': snippets,
              'direct_window_predicate_crossrefs': callers,
              'observations': [
                  'Existing private-entitlement-gated receiver changed from constant 0x3e8 on the entitled path to applying the payload byte and returning0.',
                  'Private entitlement is com.apple.private.SkyLight.accessibility.ui; ordinary TCC/AX permission is not established as equivalent.',
                  'Both serializers write version10. New code appends capability and rect; no version-number increase is claimed.',
                  'Server support-method byte is decoded into client display-record+0x1c2 through CFDataGetBytes(length1), then copied to cached display state.',
                  'Five confirmed direct callers pass the window+0x970 flags word to the optimized predicate.',
                  'Known SLCADisplay vtable resolves safe-aperture and capability virtuals; capability rejects rotation then reads cached CASupportsFeature(0x15).'],
              'limits': ['No current display/feature/entitlement result or touch effect was queried.',
                         'SLCADisplay metadata does not establish every dynamic class at every virtual call.',
                         'Old external branch-island bytes remain unavailable; only retained old code was compared.',
                         'PAC metadata was decoded, without runtime authentication or signing.',
                         'Direct-reference scan covers BL/B in retained text; indirect callers remain unenumerated.'],
              'recipe_sha256': sha(Path(__file__))}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + '\n')
    print('Saved', args.output, 'with', len(snippets), 'bounded snippets,', len(callers), 'direct callers,', len(additional), 'additional import resolutions')


if __name__ == '__main__':
    main()
