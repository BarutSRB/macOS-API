import hashlib
import importlib.util
import json
import shutil
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
lane = Path('/private/tmp/peer/20261028-macos-26b123-api-scan/sol/ghidra')
tool = root / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py'
spec = importlib.util.spec_from_file_location('recorded_fndiff_v2', tool)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
controls = {
    '-[_WMCornerRadii initWithMinXMinY:maxXMinY:minXMaxY:maxXMaxY:]': 'corner-init',
    '-[_WMWindowConstraints initWithMinSize:maxSize:preferredSize:]': 'constraints-init',
    '-[_WMWindowConstraints minSize]': 'constraints-min',
}
identity = {}
for build in ('26B118', '26B123'):
    snapshot = root / 'snapshots' / ('27.2-' + build + '-arm64e')
    folder = lane / 'inputs' / build
    folder.mkdir(parents=True, exist_ok=True)
    source = snapshot / 'Binaries/WindowManagement'
    target = folder / 'WindowManagement'
    shutil.copy2(source, target)
    image = module.Image(target)
    low, high = image.text[2], image.text[2] + image.text[3]
    names = {a: n for a, n in module.export_names(snapshot, image.text_base).items() if low <= a < high and a not in image.text_names}
    (folder / 'WindowManagement.names.tsv').write_text(''.join(f'0x{a:x}\t{n}\n' for a, n in sorted(names.items())))
    found = {name: address for address, name in image.text_names.items() if name in controls}
    if set(found) != set(controls):
        raise RuntimeError('Controls do not match source symbol metadata: ' + build)
    (folder / 'controls.tsv').write_text(''.join(f'0x{found[name]:x}\t{tag}\t{name}\n' for name, tag in controls.items()))
    identity[build] = {'source': str(source), 'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
                       'input_sha256': hashlib.sha256(target.read_bytes()).hexdigest(), 'controls': found, 'supplemental_names': len(names)}
(lane / 'input-identities.json').write_text(json.dumps(identity, indent=2) + '\n')
print(json.dumps(identity, indent=2))
