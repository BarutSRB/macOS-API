import hashlib
import json
import pathlib
import struct

ARCHIVE = pathlib.Path('/Users/barut/Desktop/macOS-API-Research/snapshots')
BUILDS = ['27.2-26B5112a-arm64e', '27.2-26B118-arm64e']
IMAGES = ['AppKit', 'QuartzCore', 'SkyLight', 'WindowManagement', 'WindowManager']


def inspect(path):
    data = path.read_bytes()
    magic, cpu, subtype, filetype, count, command_bytes, flags, reserved = struct.unpack_from('<8I', data)
    assert magic == 0xfeedfacf
    sections = []
    segments = []
    commands = []
    offset = 32
    for _ in range(count):
        command, size = struct.unpack_from('<II', data, offset)
        commands.append(command)
        if command == 0x19:
            _, _, name, vmaddr, vmsize, fileoff, filesize, maxprot, initprot, nsects, segflags = struct.unpack_from('<II16sQQQQiiII', data, offset)
            name = name.rstrip(b'\0').decode()
            segments.append({'name': name, 'vmaddr': hex(vmaddr), 'vmsize': vmsize, 'fileoff': fileoff, 'filesize': filesize})
            for index in range(nsects):
                position = offset + 72 + index * 80
                sect, seg, addr, length, file_offset, align, relocoff, nreloc, sectflags, r1, r2, r3 = struct.unpack_from('<16s16sQQ8I', data, position)
                sect = sect.rstrip(b'\0').decode()
                if sect in ['__text', '__stubs', '__auth_stubs', '__objc_stubs', '__const', '__cstring', '__auth_got', '__got']:
                    sections.append({'segment': name, 'section': sect, 'address': hex(addr), 'size': length, 'file_offset': file_offset, 'stub_size': r2, 'sha256': hashlib.sha256(data[file_offset:file_offset + length]).hexdigest()})
        elif command == 0x2:
            _, _, symoff, nsyms, stroff, strsize = struct.unpack_from('<6I', data, offset)
            symtab = {'count': nsyms, 'string_bytes': strsize}
        elif command == 0x80000033:
            _, _, export_offset, export_size = struct.unpack_from('<4I', data, offset)
            export_trie = {'file_offset': export_offset, 'bytes': export_size}
        elif command == 0x26:
            _, _, payload_offset, payload_size = struct.unpack_from('<4I', data, offset)
            cursor = payload_offset
            cumulative = 0
            function_offsets = []
            while cursor < payload_offset + payload_size:
                value = 0
                shift = 0
                while True:
                    byte = data[cursor]
                    cursor += 1
                    value |= (byte & 127) << shift
                    if byte < 128:
                        break
                    shift += 7
                if value == 0:
                    break
                cumulative += value
                function_offsets.append(cumulative)
            starts = {'count': len(function_offsets), 'first_relative_offset': hex(function_offsets[0]), 'last_relative_offset': hex(function_offsets[-1])}
        offset += size
    return {'path': str(path), 'file_bytes': len(data), 'file_sha256': hashlib.sha256(data).hexdigest(), 'cpu_type': hex(cpu), 'cpu_subtype': hex(subtype), 'load_command_count': count, 'symbol_table': locals().get('symtab'), 'function_starts': locals().get('starts'), 'export_trie': locals().get('export_trie'), 'segments': segments, 'selected_sections': sections, 'has_chained_fixups_command': 0x80000034 in commands, 'has_export_trie_command': 0x80000033 in commands}


print(json.dumps({build: {image: inspect(ARCHIVE / build / 'Binaries' / image) for image in IMAGES} for build in BUILDS}, indent=2))
