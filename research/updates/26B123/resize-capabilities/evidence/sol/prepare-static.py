import hashlib
import importlib.util
import json
import shutil
import subprocess
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
lane = Path('/private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize')
spec = importlib.util.spec_from_file_location('fndiff', root / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py')
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
selected = ['_SLSSetWindowShape', '_shape_window_internal', '_SLSTransactionSetWindowShape',
            '_SLSTransactionSetWindowLockedBoundsAtPlace', '_SLSWindowListSetLockedBounds',
            '__CGXWindowListSetLockedBounds', '_window_list_set_locked_bounds',
            '__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj', '_connection_holds_rights_on_window']
for name in ('inputs', 'ghidra/scripts', 'ghidra/projects', 'ghidra/logs', 'ghidra/out', 'ghidra/home', 'static'):
    (lane / name).mkdir(parents=True, exist_ok=True)
source = root / 'snapshots/27.2-26B123-arm64e/Binaries/SkyLight'
shutil.copy2(source, lane / 'inputs/SkyLight')
image = module.Image(source)
functions = {key: (a, e) for key, a, e in image.functions()}
rows = []
for key in selected:
    if key not in functions:
        raise RuntimeError('Missing exact selected function: ' + key)
    start, end = functions[key]
    slug = key.strip('_')
    rows.append((start, slug, key))
    command = ['xcrun', 'llvm-objdump', '--disassemble', '--start-address=' + hex(start), '--stop-address=' + hex(end), str(source)]
    (lane / 'static' / (slug + '.asm')).write_text(subprocess.check_output(command, text=True))
(lane / 'inputs/selected.tsv').write_text(''.join(hex(a) + '\t' + slug + '\t' + key + '\n' for a, slug, key in rows))
shutil.copy2(root / 'research/updates/26B123/evidence/sol/ghidra/ApplyNamesFast.java', lane / 'ghidra/scripts/ApplyNamesFast.java')
control = (root / 'research/updates/26B123/evidence/sol/ghidra/ControlDecompile.java').read_text()
control = control.replace('class ControlDecompile', 'class SelectedDecompile')
control = control.replace('if (function == null) {\n                    throw', '''if (function == null) {
                    disassemble(address);
                    function = createFunction(address, fields[2]);
                    println("Created selected function from validated nm and LC_FUNCTION_STARTS: " + address);
                }
                if (function == null) {
                    throw''')
(lane / 'ghidra/scripts/SelectedDecompile.java').write_text(control)
(lane / 'inputs/identity.json').write_text(json.dumps({'source': str(source), 'sha256': hashlib.sha256(source.read_bytes()).hexdigest(), 'functions': selected}, indent=2) + '\n')
print('Prepared9 exact functions and one copied SkyLight input')
