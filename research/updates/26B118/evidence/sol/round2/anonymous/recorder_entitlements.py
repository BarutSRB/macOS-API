from pathlib import Path
exec(Path(__file__).with_name('cache_read.py').read_text().split('for arg in sys.argv[1:]:')[0])
for i in range(17):
 cell=0x1e0805f38+i*8; cf=ptr(cell);s=ptr(cf+16);n=int.from_bytes(read(cf+24,8),'little');label=read(s,n).decode(errors='replace')
 print(f'bit{i}: table {hex(cell)} -> CFString {hex(cf)} -> bytes {hex(s)} len {n}: {label}')
