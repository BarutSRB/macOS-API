import hashlib
import importlib.util
import json
import pathlib
import struct
import sys

TASK = pathlib.Path('/Users/barut/SharedMemory/tasks/20261019-macos-26b118-api-scan')
ARCHIVE = pathlib.Path('/Users/barut/Desktop/macOS-API-Research')
LEAD = TASK / 'evidence/claude/fndiff/fndiff.py'
OUT = pathlib.Path(__file__).resolve().parent
sys.dont_write_bytecode = True
spec = importlib.util.spec_from_file_location('frozen_lead_for_method_inspection', LEAD)
lead = importlib.util.module_from_spec(spec)
spec.loader.exec_module(lead)

def actual_pair_width(word):
    opc = word >> 30 & 3
    if word >> 26 & 1:
        return 2 * (4 << opc)
    return 2 * (8 if opc == 2 else 4)

def read_va(side, address, size):
    section = side.img.section_for(address)
    if section is None or not section[4]:
        return None
    offset = section[4] + address - section[2]
    return side.img.data[offset:offset + size].hex()

result = {'purpose': 'Static inspection of the frozen lead normalizer; this is distinct from the independent image comparisons.', 'lead_sha256': hashlib.sha256(LEAD.read_bytes()).hexdigest(), 'images': {}}
for image in ['SkyLight', 'QuartzCore']:
    sides = [lead.Side(ARCHIVE / 'snapshots' / build / 'Binaries' / image, ARCHIVE / 'snapshots' / build) for build in ['27.2-26B5112a-arm64e', '27.2-26B118-arm64e']]
    image_result = {'builds': {}, 'same_ordinal_literal_payload_differences': []}
    all_literals = []
    all_pairs = []
    for label, side in zip(['old', 'new'], sides):
        counts = {'tracked_text_pair_loads': 0, 'underread_pair_loads': 0, 'tracked_integer_clobbers_by_vector_loads': 0, 'text_literal_loads': 0, 'adr_propagation_misses': 0}
        examples = {'pair_loads': [], 'vector_clobbers': [], 'literal_loads': [], 'adr': []}
        literals = {}
        pair_loads = {}
        for function_index, (name, start, end) in enumerate(side.funcs):
            words = side.words(start, end)
            states = lead.value_states(words, start)
            values = {}
            for index, word in enumerate(words):
                if index in states:
                    values = dict(states[index])
                pc = start + index * 4
                if lead.is_adrp(word):
                    values[word & 31] = lead.adr_value(word, pc, True)
                    continue
                ref = lead.mem_ref(word, values)
                if ref and ref[0] == 'LOADP':
                    section = side.img.section_for(ref[2])
                    if section and section[0] == '__TEXT' and section[1] not in lead.STRING_SECTIONS and section[1] != '__text':
                        counts['tracked_text_pair_loads'] += 1
                        token = side.const_load(word, ref[0], ref[2])
                        if token:
                            width = actual_pair_width(word)
                            retained = len(bytes.fromhex(token[2]))
                            pair_loads[function_index, index] = {'function': name, 'pc': hex(pc), 'instruction': hex(word), 'source': hex(ref[2]), 'retained_bytes': retained, 'actual_bytes': width, 'retained_hex': token[2], 'actual_hex': read_va(side, ref[2], width)}
                            if retained != width:
                                counts['underread_pair_loads'] += 1
                                if len(examples['pair_loads']) < 12:
                                    examples['pair_loads'].append({'function': name, 'pc': hex(pc), 'instruction': hex(word), 'source': hex(ref[2]), 'retained_bytes': retained, 'actual_bytes': width, 'retained_hex': token[2], 'actual_hex': read_va(side, ref[2], width)})
                if lead.is_ldr_lit(word):
                    target = pc + lead.sx(word >> 5 & 0x7ffff, 19) * 4
                    section = side.img.section_for(target)
                    if section and section[0] == '__TEXT' and section[1] != '__text':
                        counts['text_literal_loads'] += 1
                        opc = word >> 30 & 3
                        vector = word >> 26 & 1
                        width = (4 << opc) if vector else (8 if opc == 1 else 4)
                        identity = side.data_identity(target)
                        record = {'function': name, 'pc': hex(pc), 'target': hex(target), 'width': width, 'identity': identity, 'payload': read_va(side, target, width)}
                        literals[function_index, index] = record
                        if len(examples['literal_loads']) < 12:
                            examples['literal_loads'].append(record)
                before = dict(values)
                lead.transfer(values, word)
                if word >> 26 & 1 and (word & 0x3a000000) in (0x28000000, 0x38000000, 0x18000000) and ((word >> 22) & 1):
                    if (word & 0x3b200400) != 0x38000400 and (word & 0x3a800000) != 0x28800000:
                        changed = {str(reg): hex(value) for reg, value in before.items() if value is not None and values.get(reg) is None}
                        if changed:
                            counts['tracked_integer_clobbers_by_vector_loads'] += 1
                            if len(examples['vector_clobbers']) < 12 or 'uneven_circle_sampler' in name:
                                examples['vector_clobbers'].append({'function': name, 'pc': hex(pc), 'instruction': hex(word), 'incorrectly_lost_integer_addresses': changed})
                if lead.is_adr(word) and values.get(word & 31) is None:
                    counts['adr_propagation_misses'] += 1
                    if len(examples['adr']) < 8:
                        examples['adr'].append({'function': name, 'pc': hex(pc), 'instruction': hex(word), 'register': word & 31, 'address': hex(lead.adr_value(word, pc, False))})
        image_result['builds'][label] = {'counts': counts, 'examples': examples}
        all_literals.append(literals)
        all_pairs.append(pair_loads)
    for key in all_literals[0].keys() & all_literals[1].keys():
        old, new = (d[key] for d in all_literals)
        if old['payload'] != new['payload']:
            image_result['same_ordinal_literal_payload_differences'].append({'old': old, 'new': new})
    image_result['same_ordinal_pair_payload_differences'] = []
    for key in all_pairs[0].keys() & all_pairs[1].keys():
        old, new = (d[key] for d in all_pairs)
        if old['actual_hex'] != new['actual_hex']:
            image_result['same_ordinal_pair_payload_differences'].append({'prefix_equal': old['retained_hex'] == new['retained_hex'], 'old': old, 'new': new})
    result['images'][image] = image_result
(OUT / 'inspection-results.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({image: {build: record['counts'] for build, record in value['builds'].items()} for image, value in result['images'].items()}, indent=2))
