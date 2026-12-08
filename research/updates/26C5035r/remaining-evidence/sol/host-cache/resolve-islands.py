#!/usr/bin/env python3
"""Resolve selected arm64e shared-cache islands without extracting or executing code.

Reads installed cache headers and selected VM ranges, the retained new-build map,
and retained raw export text. Writes only the caller-selected JSON output.
"""
import argparse
from collections import Counter
import datetime
import gzip
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import uuid

MAGIC = b'dyld_v1  arm64e\0'
STUBS = (0x188076b70, 0x188078e60, 0x188080980, 0x1880809a0,
         0x188080be0, 0x18806e460, 0x19011a840)
REFERENCES = [
    {'url': 'https://raw.githubusercontent.com/apple-oss-distributions/dyld/fd8d0c4d52320ebf64db34f3cb280310d905c5ae/include/mach-o/dyld_cache_format.h',
     'sha256': 'dd6f7d9ffc5cb318988c16dbecf958d04b0c65cd9ee1892a838e374f76fd182c',
     'use': 'cache header/mapping records and slide-info v5; source lines 28-143 and 470-525'},
    {'url': 'https://raw.githubusercontent.com/apple-oss-distributions/dyld/fd8d0c4d52320ebf64db34f3cb280310d905c5ae/include/mach-o/fixup-chains.h',
     'sha256': '90bd2b316ada7fc5fe47c2872ea679f0c6cc6d249ed5965dbbdc5bea5afdd21a',
     'use': 'shared-cache authenticated rebase fields, source lines 250-267'},
    {'url': 'https://github.com/apple-oss-distributions/dyld/blob/fd8d0c4d52320ebf64db34f3cb280310d905c5ae/common/DyldSharedCache.cpp#L2775-L2805',
     'use': 'Apple v5 implementation confirms initial chain start is byte-based, next stride is eight bytes, and unslid target is value_add plus runtimeOffset'},
    {'url': 'https://github.com/apple-oss-distributions/ld64/blob/main/src/ld/passes/objc_stubs.cpp',
     'use': 'Apple source identifies opcode templates ADRP X17, ADD X17/X17, LDR X16/[X17], BRAA X16/X17'}
]


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as f:
        for b in iter(lambda: f.read(1024 * 1024), b''):
            h.update(b)
    return h.hexdigest()


def sx(value, bits):
    return value - (1 << bits) if value & (1 << (bits - 1)) else value


def uleb(data, offset):
    result = shift = 0
    while True:
        value = data[offset]
        offset += 1
        result |= (value & 127) << shift
        if value < 128:
            return result, offset
        shift += 7
        if shift > 63:
            raise ValueError('Invalid ULEB128')


class Reader:
    def __init__(self, directory):
        self.maps = []
        self.files = {}
        for p in sorted(directory.glob('dyld_shared_cache_arm64e*')):
            if not re.fullmatch(r'dyld_shared_cache_arm64e(?:\.\d{2}(?:\.dyld\w+)?)?', p.name):
                continue
            with p.open('rb') as f:
                header = f.read(0x238)
                if header[:16] != MAGIC:
                    raise ValueError('Unexpected cache magic: ' + str(p))
                mapping_offset, count = struct.unpack_from('<II', header, 16)
                if mapping_offset < 0x140:
                    raise ValueError('Header too old for mappingWithSlide fields')
                slide_mapping_offset, slide_count = struct.unpack_from('<II', header, 0x138)
                f.seek(mapping_offset)
                legacy = f.read(count * 32)
                f.seek(slide_mapping_offset)
                mappings = f.read(slide_count * 56)
            info = {'path': str(p), 'cache_uuid': str(uuid.UUID(bytes=header[0x58:0x68])),
                    'header_sha256': hashlib.sha256(header).hexdigest(),
                    'file_size': p.stat().st_size, 'mapping_offset': mapping_offset,
                    'mapping_count': count, 'mapping_with_slide_offset': slide_mapping_offset,
                    'mapping_with_slide_count': slide_count}
            self.files[p.name] = info
            for k in range(slide_count):
                a, size, off, so, ss, flags, mp, ip = struct.unpack_from('<QQQQQQII', mappings, k * 56)
                if not any((a, size, off) == struct.unpack_from('<QQQII', legacy, j * 32)[:3]
                           for j in range(count)):
                    raise ValueError('Legacy/slide VM mapping disagreement')
                self.maps.append({'address': a, 'size': size, 'file_offset': off,
                                  'slide_info_file_offset': so, 'slide_info_file_size': ss,
                                  'flags': flags, 'max_protection': mp, 'initial_protection': ip,
                                  'index': k, 'file': info})

    def read(self, address, count):
        matches = [m for m in self.maps if m['address'] <= address and
                   address + count <= m['address'] + m['size']]
        if len(matches) != 1:
            raise ValueError('VM address does not select one mapping: ' + hex(address))
        m = matches[0]
        off = m['file_offset'] + address - m['address']
        with open(m['file']['path'], 'rb') as f:
            f.seek(off)
            data = f.read(count)
        if len(data) != count:
            raise ValueError('Short source read')
        location = {'source_file': m['file'], 'mapping': {k: v for k, v in m.items() if k != 'file'},
                    'vm_address': address, 'file_offset': off, 'size': count}
        return data, location, m


def text_images(path):
    result, current = [], None
    for number, line in enumerate(path.read_text().splitlines(), 1):
        if line.startswith('/'):
            current = (line, number)
        elif current and line.strip().startswith('__TEXT '):
            parts = line.split()
            result.append({'path': current[0], 'path_line': current[1], 'text_line': number,
                           'base': int(parts[1], 16), 'end': int(parts[3], 16)})
            current = None
    return result


def image_exports(reader, image):
    base = image['base']
    raw, hloc, _ = reader.read(base, 32)
    magic, _, _, _, ncmds, commands_size, _, _ = struct.unpack('<IiiIIIII', raw)
    if magic != 0xfeedfacf:
        raise ValueError('Expected Mach-O image at mapped base')
    commands, _, _ = reader.read(base + 32, commands_size)
    pos, linkedit, exports, mach_uuid = 0, None, None, None
    for _ in range(ncmds):
        command, size = struct.unpack_from('<II', commands, pos)
        if command == 0x1b:
            mach_uuid = str(uuid.UUID(bytes=commands[pos + 8:pos + 24]))
        elif command == 0x19 and commands[pos + 8:pos + 24].rstrip(b'\0') == b'__LINKEDIT':
            vm, _, fileoff, _ = struct.unpack_from('<QQQQ', commands, pos + 24)
            linkedit = (vm, fileoff)
        elif command == 0x80000033:
            exports = struct.unpack_from('<II', commands, pos + 8)
        elif command == 0x80000022 and exports is None:
            exports = struct.unpack_from('<II', commands, pos + 40)
        pos += size
    if None in (linkedit, exports, mach_uuid):
        raise ValueError('Missing cached-image export identity')
    address = linkedit[0] + exports[0] - linkedit[1]
    data, location, _ = reader.read(address, exports[1])
    stack, seen, names = [(0, '')], set(), []
    while stack:
        offset, prefix = stack.pop()
        if (offset, prefix) in seen:
            raise ValueError('Repeated export trie node')
        seen.add((offset, prefix))
        terminal_size, q = uleb(data, offset)
        end = q + terminal_size
        if terminal_size:
            flags, z = uleb(data, q)
            if not flags & 8:
                value, z = uleb(data, z)
                target = value if flags & 3 == 2 else base + value
                names.append({'name': prefix, 'flags': flags, 'offset': value, 'target': target,
                              'terminal_offset_in_trie': offset})
        children = data[end]
        q = end + 1
        for _ in range(children):
            string_end = data.index(0, q)
            suffix = data[q:string_end].decode('utf-8', 'surrogateescape')
            child, q = uleb(data, string_end + 1)
            stack.append((child, prefix + suffix))
    return {'image': image, 'mach_o_uuid': mach_uuid, 'header_source': hloc,
            'export_trie_source': location, 'export_trie_sha256': hashlib.sha256(data).hexdigest(),
            'export_command_file_offset': exports[0], 'export_command_size': exports[1]}, names


def resolve(reader, address):
    raw, location, _ = reader.read(address, 16)
    w0, w1, w2, w3 = struct.unpack('<4I', raw)
    if w0 & 0x9f00001f != 0x90000011 or w1 & 0xff8003ff != 0x91000231 or \
            w2 != 0xf9400230 or w3 != 0xd71f0a11:
        raise ValueError('Unrecognized selected stub pattern')
    immediate = sx(((w0 >> 29) & 3) | (((w0 >> 5) & 0x7ffff) << 2), 21)
    page = (address & ~0xfff) + (immediate << 12)
    slot = page + (((w1 >> 10) & 0xfff) << (12 if w1 & (1 << 22) else 0))
    slot_bytes, slot_location, m = reader.read(slot, 8)
    value = struct.unpack('<Q', slot_bytes)[0]
    with open(m['file']['path'], 'rb') as f:
        f.seek(m['slide_info_file_offset'])
        version, page_size, count, _, value_add = struct.unpack('<4IQ', f.read(24))
        if version != 5:
            raise ValueError('Expected slide-info v5')
        page_index = (slot - m['address']) // page_size
        if page_index >= count:
            raise ValueError('Slot page absent from slide-info')
        start_offset = m['slide_info_file_offset'] + 24 + page_index * 2
        f.seek(start_offset)
        first = struct.unpack('<H', f.read(2))[0]
        if first == 0xffff:
            raise ValueError('Slot page has no chain')
        page_file_offset = m['file_offset'] + page_index * page_size
        f.seek(page_file_offset)
        data = f.read(page_size)
    locations, current = [], first
    while current < page_size:
        if current in locations or current + 8 > page_size:
            raise ValueError('Invalid slide chain')
        locations.append(current)
        chain_value = struct.unpack_from('<Q', data, current)[0]
        delta = (chain_value >> 52) & 2047
        if delta == 0:
            break
        current += delta * 8
    slot_page_offset = (slot - m['address']) % page_size
    if slot_page_offset not in locations:
        raise ValueError('Selected slot is not on its slide chain')
    auth = {'runtime_offset_34': value & ((1 << 34) - 1), 'diversity': (value >> 34) & 65535,
            'address_diversity': (value >> 50) & 1, 'key_is_data': (value >> 51) & 1,
            'next_stride_8': (value >> 52) & 2047, 'authenticated': value >> 63}
    if auth['authenticated'] != 1:
        raise ValueError('Selected slot is not authenticated rebase format')
    return {'stub_address': address, 'stub_source': location, 'stub_bytes_hex': raw.hex(),
            'instructions': ['ADRP X17, slot@PAGE', 'ADD X17, X17, slot@PAGEOFF',
                             'LDR X16, [X17]', 'BRAA X16, X17'],
            'slot_address': slot, 'slot_source': slot_location, 'slot_bytes_hex': slot_bytes.hex(),
            'slot_raw_u64': value, 'slide': {'version': version, 'page_size': page_size,
                'page_starts_count': count, 'value_add': value_add,
                'slide_info_file_offset': m['slide_info_file_offset'], 'page_index': page_index,
                'page_start_entry_file_offset': start_offset, 'page_start': first,
                'page_file_offset': page_file_offset, 'slot_page_offset': slot_page_offset,
                'chain_node_count': len(locations), 'slot_is_chain_member': True},
            'auth_metadata': auth, 'unslid_target': value_add + auth['runtime_offset_34'],
            'runtime_pac_authenticated': False}


def raw_export_matches(path, records):
    wanted = {r['unslid_target']: r for r in records}
    occurrences, block_number = Counter(), 0
    current, block, hasher = None, None, None
    with gzip.open(path, 'rb') as f:
        for line_number, raw in enumerate(f, 1):
            if raw.startswith(b'/'):
                if block is not None:
                    block['sha256'] = hasher.hexdigest()
                current = raw.decode('utf-8', 'surrogateescape').split(' [', 1)[0]
                occurrences[current] += 1
                block_number += 1
                block = {'header': raw.decode('utf-8', 'surrogateescape').rstrip('\n'),
                         'header_line': line_number, 'global_block_number': block_number,
                         'occurrence_of_path': occurrences[current]}
                hasher = hashlib.sha256()
            if hasher:
                hasher.update(raw)
            fields = raw.split()
            if len(fields) < 2 or not fields[0].startswith(b'0x'):
                continue
            offset = int(fields[0], 16)
            for r in records:
                image = r['target_image']['image']
                if current != image['path'] or image['base'] + offset != r['unslid_target']:
                    continue
                name = fields[1].decode('utf-8', 'surrogateescape')
                item = {'line': line_number, 'raw_text': raw.decode('utf-8', 'surrogateescape').rstrip('\n'),
                        'block': block, 'name': name, 'offset': offset,
                        'matches_actual_cached_image_trie': name in {x['name'] for x in r['actual_exports']}}
                r.setdefault('retained_raw_export_candidates', []).append(item)
        if block is not None:
            block['sha256'] = hasher.hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archive', type=Path, default=Path('/Users/barut/macOS-API-Research'))
    parser.add_argument('--cache-dir', type=Path, default=Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld'))
    parser.add_argument('--output', type=Path, default=Path(__file__).with_name('resolved-islands.json'))
    args = parser.parse_args()
    snapshot = args.archive / 'snapshots/27.3-26C5035r-arm64e'
    manifest = json.loads((snapshot / 'manifest.json').read_text())
    inventory = {r['path']: r for r in json.loads((snapshot / manifest['inventory_path']).read_text())}
    version = subprocess.check_output(['/usr/bin/sw_vers', '-productVersion'], text=True).strip()
    build = subprocess.check_output(['/usr/bin/sw_vers', '-buildVersion'], text=True).strip()
    if (version, build, manifest['architecture']) != ('27.3', '26C5035r', 'arm64e'):
        raise ValueError('Host/capture context is not the selected new build')
    archive_map = snapshot / 'Cache/dyld_shared_cache_arm64e.map'
    installed_map = args.cache_dir / 'dyld_shared_cache_arm64e.map'
    map_digest, installed_map_digest = digest(archive_map), digest(installed_map)
    if map_digest != installed_map_digest or map_digest != inventory['Cache/dyld_shared_cache_arm64e.map']['sha256']:
        raise ValueError('Installed and preserved maps differ')
    reader = Reader(args.cache_dir)
    images = text_images(archive_map)
    captured_image_lines = []
    for number, line in enumerate((snapshot / 'Cache/images.tsv').read_text().splitlines(), 1):
        path, image_uuid = line.split('\t')
        captured_image_lines.append((path, image_uuid.lower(), number))
    records, parsed_images = [], {}
    for stub in STUBS:
        r = resolve(reader, stub)
        matches = [i for i in images if i['base'] <= r['unslid_target'] < i['end']]
        if len(matches) != 1:
            raise ValueError('Target not in one retained image TEXT range')
        image = matches[0]
        if image['base'] not in parsed_images:
            parsed_images[image['base']] = image_exports(reader, image)
        info, exports = parsed_images[image['base']]
        info['captured_image_uuid_lines'] = [number for path, image_uuid, number in captured_image_lines
                                              if path == image['path'] and image_uuid == info['mach_o_uuid']]
        if not info['captured_image_uuid_lines']:
            raise ValueError('Actual target image UUID was not observed in archived image list')
        r['target_image'] = info
        r['actual_exports'] = [e for e in exports if e['target'] == r['unslid_target']]
        if not r['actual_exports']:
            raise ValueError('No exact export at decoded target')
        records.append(r)
    raw_exports = snapshot / '.capture/raw-cache-exports.txt.gz'
    raw_export_matches(raw_exports, records)
    for r in records:
        if not any(e['matches_actual_cached_image_trie'] for e in r.get('retained_raw_export_candidates', [])):
            raise ValueError('Actual export has no matching retained raw record')
    result = {'schema_version': 1, 'observed_at_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
              'host': {'version': version, 'build': build, 'reported_machine': __import__('os').uname().machine},
              'captured_context': {k: manifest[k] for k in ('id', 'os_version', 'build', 'architecture')},
              'installed_map': str(installed_map), 'retained_map': str(archive_map),
              'map_sha256': map_digest, 'installed_map_sha256': installed_map_digest,
              'retained_map_sha256_matches_inventory': True,
              'raw_export_evidence': str(raw_exports), 'raw_exports_sha256': digest(raw_exports),
              'format_references': REFERENCES, 'resolutions': records,
              'limits': ['New build only; old branch-island bytes are unavailable.',
                         'Observed encoded unslid targets and actual cached export identities; no execution observed.',
                         'PAC metadata is decoded, but no runtime PAC signing/authentication was performed.',
                         'A same-path duplicate raw export block is disambiguated by actual cached Mach-O UUID and export trie.',
                         'No complete installed-cache hash or extraction was performed.'],
              'recipe_sha256': digest(Path(__file__))}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2, ensure_ascii=True) + '\n')
    print('Saved', args.output)
    for r in records:
        print(hex(r['stub_address']), '->', hex(r['unslid_target']), ', '.join(e['name'] for e in r['actual_exports']))


if __name__ == '__main__':
    main()
