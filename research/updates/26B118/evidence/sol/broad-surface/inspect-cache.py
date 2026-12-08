import pathlib
import re
import struct
import subprocess

archive = pathlib.Path('/Users/barut/Desktop/macOS-API-Research')
root = pathlib.Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld')
mappings = []
for path in root.glob('dyld_shared_cache_arm64e*'):
    try:
        with path.open('rb') as handle:
            header = handle.read(32)
            if not header.startswith(b'dyld_'):
                continue
            offset, count = struct.unpack_from('<II', header, 16)
            handle.seek(offset)
            for _ in range(count):
                address, size, file_offset, _, _ = struct.unpack('<QQQII', handle.read(32))
                mappings.append((address, size, file_offset, path))
    except (OSError, struct.error):
        pass

def read(address, count):
    for vm, size, offset, path in mappings:
        if vm <= address < address + count <= vm + size:
            with path.open('rb') as handle:
                handle.seek(offset + address - vm)
                return handle.read(count)
    raise ValueError(hex(address))

ranges = []
image = None
for line in (archive / 'snapshots/27.2-26B118-arm64e/Cache/dyld_shared_cache_arm64e.map').read_text().splitlines():
    if line.startswith('/'):
        image = line
    match = re.search(r'__TEXT 0x([A-Fa-f0-9]+) -> 0x([A-Fa-f0-9]+)', line)
    if match:
        ranges.append((int(match[1], 16), int(match[2], 16), image))

for pc in [0x1d811e8d0, 0x1d811e050, 0x1d811e250, 0x1d811e330]:
    words = struct.unpack('<4I', read(pc, 16))
    instruction = words[0]
    assert instruction & 0x9f000000 == 0x90000000
    immediate = (((instruction >> 5) & 0x7ffff) << 2) | ((instruction >> 29) & 3)
    if immediate & (1 << 20):
        immediate -= 1 << 21
    page = (pc & ~0xfff) + (immediate << 12)
    assert words[1] & 0xffc00000 == 0x91000000
    slot = page + ((words[1] >> 10) & 0xfff)
    raw = struct.unpack('<Q', read(slot, 8))[0]
    target = 0x180000000 + (raw & ((1 << 34) - 1))
    start, path = next((a, p) for a, b, p in ranges if a <= target < b)
    offset = target - start
    exports = subprocess.run(['xcrun', 'dyld_info', '-exports', path], capture_output=True, text=True, check=True).stdout
    symbol = next(line.strip() for line in exports.splitlines() if re.match(r'\s*0x%08X\s' % offset, line))
    print(f'{pc:#x}: words={words}; slot={slot:#x}; raw={raw:#x}; target={target:#x}; {path}; {symbol}')

path = archive / 'snapshots/27.2-26B118-arm64e/Binaries/WindowManager'
contents = path.read_bytes()
count = struct.unpack_from('<I', contents, 16)[0]
offset = 32
for _ in range(count):
    command, size = struct.unpack_from('<II', contents, offset)
    if command == 0x19:
        name, vm, _, file_offset, file_size = struct.unpack_from('<16s4Q', contents, offset + 8)
        for address in [0x1d2ba53f0, 0x1d2b8eff0]:
            if vm <= address < vm + file_size:
                value = struct.unpack_from('<d', contents, file_offset + address - vm)[0]
                print(f'WindowManager {address:#x}: {value}')
    offset += size
