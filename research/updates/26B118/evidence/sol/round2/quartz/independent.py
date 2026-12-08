import bisect
import collections
import gzip
import hashlib
import json
from pathlib import Path
import re
import struct

ROOT = Path('/Users/barut/Desktop/macOS-API-Research/snapshots')
OUT = Path('/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/quartz')
BUILDS = ['27.2-26B5112a-arm64e', '27.2-26B118-arm64e']

def sx(x, width):
    return x - (1 << width) if x >> (width - 1) else x

class Image:
    def __init__(self, build):
        self.build = build
        self.path = ROOT / build / 'Binaries/QuartzCore'
        self.data = self.path.read_bytes()
        self.sections = []
        self.segments = []
        self.symbols = collections.defaultdict(list)
        off = 32
        for _ in range(struct.unpack_from('<I', self.data, 16)[0]):
            cmd, size = struct.unpack_from('<II', self.data, off)
            if cmd == 0x19:
                name = self.data[off+8:off+24].split(b'\0')[0].decode()
                va, vs, fo, fs = struct.unpack_from('<QQQQ', self.data, off+24)
                self.segments.append((va, va+vs, fo, fs, name))
                count = struct.unpack_from('<I', self.data, off+64)[0]
                so = off+72
                for _ in range(count):
                    sn = self.data[so:so+16].split(b'\0')[0].decode()
                    sg = self.data[so+16:so+32].split(b'\0')[0].decode()
                    a, n, f = struct.unpack_from('<QQI', self.data, so+32)
                    self.sections.append((a, a+n, f, sg, sn))
                    so += 80
            elif cmd == 2:
                symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', self.data, off+8)
            elif cmd == 0x26:
                startoff, startsize = struct.unpack_from('<II', self.data, off+8)
            off += size
        for i in range(nsyms):
            si, typ, sect, desc, value = struct.unpack_from('<IBBHQ', self.data, symoff+16*i)
            if value and si and typ & 0xe == 0xe:
                end = self.data.find(b'\0', stroff+si)
                name = self.data[stroff+si:end].decode(errors='replace')
                self.symbols[value].append(name)
        self.symkeys = sorted(self.symbols)
        self.text = next(s for s in self.sections if s[3:] == ('__TEXT', '__text'))
        base = next(s[0] for s in self.segments if s[4] == '__TEXT')
        at = base
        cur = 0
        self.starts = []
        for b in self.data[startoff:startoff+startsize]:
            cur |= (b & 127) << getattr(self, '_shift', 0)
            self._shift = getattr(self, '_shift', 0) + 7
            if b & 128:
                continue
            if cur == 0:
                break
            at += cur
            self.starts.append(at)
            cur = 0
            self._shift = 0
        self.funcs = []
        counts = collections.Counter()
        for i, a in enumerate(self.starts):
            end = self.starts[i+1] if i+1 < len(self.starts) else self.text[1]
            aliases = self.symbols.get(a, [])
            name = min(aliases, key=lambda n:(n.startswith('ltmp'), n)) if aliases else '__anonymous_%d' % i
            counts[name] += 1
            key = name if counts[name] == 1 else name+'#'+str(counts[name])
            self.funcs.append({'key':key, 'name':name, 'aliases':aliases, 'start':a, 'end':end})
        self.bykey = {f['key']:f for f in self.funcs}
        self.targets = set()
        self.exports = {}
        self.extern = []
        self.externstarts = []
        path = None
        for line in (ROOT/build/'Cache/dyld_shared_cache_arm64e.map').read_text().splitlines():
            if line.startswith('/'):
                path = line
            m = re.search(r'(__\w+) (0x[0-9A-Fa-f]+) -> (0x[0-9A-Fa-f]+)', line)
            if m and path:
                self.extern.append((int(m[2],16),int(m[3],16),path,m[1]))
        self.extern.sort()
        self.externstarts = [r[0] for r in self.extern]

    def read(self, address, size):
        for start,end,fo,fs,_ in self.segments:
            if start <= address and address+size <= min(end, start+fs):
                return self.data[fo+address-start:fo+address-start+size]

    def words(self, f):
        d=self.read(f['start'],f['end']-f['start'])
        return list(struct.unpack('<'+'I'*(len(d)//4), d))

    def external_owner(self, a):
        i=bisect.bisect_right(self.externstarts,a)-1
        if i >= 0 and self.extern[i][0] <= a < self.extern[i][1]:
            return self.extern[i]

    def identity(self, a):
        if a in self.exports:
            return ('external-export', tuple(sorted(self.exports[a])))
        for start,end,fo,seg,sect in self.sections:
            if start <= a < end:
                if sect == '__text':
                    i=bisect.bisect_right(self.starts,a)-1
                    if i >= 0:
                        f=self.funcs[i]
                        return ('function',f['key'],a-f['start'])
                if sect in ('__cstring','__objc_methname','__objc_classname'):
                    data=self.read(a,min(2048,end-a))
                    return ('string',sect,data.split(b'\0')[0].hex())
                i=bisect.bisect_right(self.symkeys,a)-1
                if i >= 0 and start <= self.symkeys[i] <= a:
                    sa=self.symkeys[i]
                    return ('own-data',tuple(sorted(self.symbols[sa])),a-sa)
                return ('own-section',seg,sect,a-start)
        owner=self.external_owner(a)
        if owner:
            return ('unresolved-external',owner[2],owner[3],a-owner[0])
        return ('unresolved',hex(a))

    def load_exports(self):
        owners={r[2]:r[0] for r in self.extern if r[3]=='__TEXT'}
        wanted=self.targets
        lib=None
        with gzip.open(ROOT/self.build/'.capture/raw-cache-exports.txt.gz','rt',errors='replace') as file:
            for line in file:
                if line.startswith('/') and line.rstrip().endswith('[arm64e]:'):
                    lib=line.rsplit(' [arm64e]:',1)[0]
                elif lib in owners:
                    m=re.match(r'\s+(0x[0-9A-Fa-f]+)\s+(\S+)',line)
                    if m:
                        a=owners[lib]+int(m[1],16)
                        if a in wanted:
                            self.exports.setdefault(a,[]).append(lib+':'+m[2])

    def tokens(self, f, resolve=True):
        state={}
        tokens=[]
        refs=[]
        words=self.words(f)
        for i,w in enumerate(words):
            pc=f['start']+4*i
            rd=w&31
            rn=(w>>5)&31
            op=('raw',f'{w:08x}')
            dest=None
            target=None
            if w&0x9f000000 == 0x90000000:
                imm=sx(((w>>29)&3)|(((w>>5)&0x7ffff)<<2),21)<<12
                state[rd]=((pc&~4095)+imm,'page',i)
                op=('page',rd)
                dest=rd
            elif w&0x9f000000 == 0x10000000:
                target=pc+sx(((w>>29)&3)|(((w>>5)&0x7ffff)<<2),21)
                op=('adr',rd)
                dest=rd
                state[rd]=(target,'address',i)
            elif w&0x7c000000 == 0x14000000:
                target=pc+(sx(w&0x3ffffff,26)<<2)
                op=('branch', w>>26)
                if w&0x80000000:
                    for reg in list(state):
                        if reg<=18 or reg==30:state.pop(reg,None)
                else:state.clear()
            elif w&0xff000010 == 0x54000000:
                target=pc+(sx((w>>5)&0x7ffff,19)<<2)
                op=('conditional',w&0xff00001f)
                state.clear()
            elif w&0x7e000000 == 0x34000000:
                target=pc+(sx((w>>5)&0x7ffff,19)<<2)
                op=('cb',w&~0xffffe0)
                state.clear()
            elif w&0x7e000000 == 0x36000000:
                target=pc+(sx((w>>5)&0x3fff,14)<<2)
                op=('tb',w&~0x7ffe0)
                state.clear()
            elif w&0x3b000000 == 0x18000000:
                target=pc+(sx((w>>5)&0x7ffff,19)<<2)
                op=('literal',w&~0xffffe0)
                if not w&(1<<26):dest=rd
            elif w&0x7f000000 == 0x11000000 and not w&(1<<30):
                dest=rd
                if rn in state:
                    imm=((w>>10)&4095)<<(12 if w&(1<<22) else 0)
                    target=state[rn][0]+imm
                    state[rd]=(target,'address',i)
                    op=('address-add',w&~0x003ffc00)
            elif w&0x3b000000 == 0x39000000:
                if rn in state:
                    scale=(w>>30)&3
                    if w&0x04800000 == 0x04800000:scale=4
                    target=state[rn][0]+(((w>>10)&4095)<<scale)
                    op=('address-memory',w&~0x003ffc00)
                if w&(1<<22) and not w&(1<<26):dest=rd
            elif w&0xffe0ffe0 == 0xaa0003e0:
                dest=rd
                rm=(w>>16)&31
                if rm in state:state[rd]=state[rm]
            elif w&0x1f000000 in (0x11000000,0x12000000,0x13000000,0x0a000000,0x0b000000,0x1a000000,0x1b000000):
                dest=rd
            if target is not None:
                self.targets.add(target)
                refs.append((i,target))
                op += (self.identity(target) if resolve else target,)
            tokens.append(op)
            if dest is not None and not (op[0] in ('page','adr','address-add') or (w&0xffe0ffe0==0xaa0003e0 and ((w>>16)&31) in state)):
                state.pop(dest,None)
        return tokens,refs

def main():
    images=[Image(b) for b in BUILDS]
    old,new=images
    for im in images:
        for f in im.funcs:im.tokens(f,False)
        im.load_exports()
    report={'method':'independent Mach-O LC_FUNCTION_STARTS/nlist parser; independently decoded A64 address and control-flow operands, conservative basic-block state, every remaining word raw; own/external target identities retained', 'images':[], 'changed':[], 'removed':[], 'added':[]}
    for im in images:
        report['images'].append({'build':im.build,'sha256':hashlib.sha256(im.data).hexdigest(),'functions':len(im.funcs),'anonymous':sum(f['name'].startswith('__anonymous_') for f in im.funcs),'sections':im.sections,'referenced_addresses':len(im.targets),'resolved_export_addresses':len(im.exports)})
    for key in sorted(old.bykey.keys() | new.bykey.keys()):
        if key not in old.bykey:
            report['added'].append(new.bykey[key]);continue
        if key not in new.bykey:
            report['removed'].append(old.bykey[key]);continue
        a,b=old.bykey[key],new.bykey[key]
        ta,ra=old.tokens(a)
        tb,rb=new.tokens(b)
        if ta != tb:
            rawold=old.words(a);rawnew=new.words(b)
            report['changed'].append({'key':key,'old_start':hex(a['start']),'new_start':hex(b['start']),'old_size':a['end']-a['start'],'new_size':b['end']-b['start'],'raw_changed_words':sum(x!=y for x,y in zip(rawold,rawnew))+abs(len(rawold)-len(rawnew)),'token_delta':[(i,x,y) for i,(x,y) in enumerate(zip(ta,tb)) if x!=y], 'token_count_delta':len(tb)-len(ta)})
    (OUT/'independent-all.json').write_text(json.dumps(report,indent=2))
    print(json.dumps({**{k:v for k,v in report.items() if k not in ('changed','added','removed')},'changed_count':len(report['changed']),'added_count':len(report['added']),'removed_count':len(report['removed'])},indent=2))

if __name__=='__main__':main()
