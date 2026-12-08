import hashlib
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).parent
spec=importlib.util.spec_from_file_location('own',HERE/'independent.py')
m=importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
ims=[m.Image(b) for b in m.BUILDS]
rows=[]
for name in [('__TEXT','__const'),('__TEXT','__dlopen_cstrs'),('__TEXT','__oslogstring'),('__DATA','__objc_ivar')]:
    entries=[]
    payloads=[]
    for im in ims:
        section=next(s for s in im.sections if s[3:]==name)
        payload=im.read(section[0],section[1]-section[0])
        payloads.append(payload)
        entries.append({'build':im.build,'start':hex(section[0]),'size':len(payload),'sha256':hashlib.sha256(payload).hexdigest()})
    rows.append({'section':name,'builds':entries,'identical':payloads[0]==payloads[1]})
(HERE/'section-comparison.json').write_text(json.dumps(rows,indent=2)+'\n')
