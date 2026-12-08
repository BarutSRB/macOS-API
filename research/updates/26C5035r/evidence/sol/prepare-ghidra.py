import hashlib
import importlib.util
import json
import shutil
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
lane = Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/ghidra')
tool = root / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py'
spec = importlib.util.spec_from_file_location('recorded_fndiff_v2', tool)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
selected = {
    'SkyLight': {
        '_SLSTransactionSetWindowAlpha': 'alpha-control',
        '_SLSDisplaySupportsNonCompositingGainMapMode': 'display-gainmap-support',
        '_SLSSetAccessibilityTouchEnabled': 'accessibility-touch',
        '_SLSTransactionSetWindowGainMapFullyOccludesContent': 'gainmap-occludes',
        '_SLSTransactionSetWindowSupportsNonCompositingGainMapMode': 'gainmap-noncompositing',
        '_$s8Gestures12GestureTraitV8SkyLightE20edgeSwipeSuppressionACvgZ': 'edge-swipe-suppression',
        '__ZNK9CGXWindow40resolves_to_noncompositing_gain_map_modeEi': 'window-gainmap-mode',
    },
    'QuartzCore': {
        '_CAContentIntersectorCreate': 'intersector-create',
        '_CAContentIntersectorGetTopLevelRect': 'intersector-rect',
        '-[CAGainMapExclusionLayer setExclusionMode:]': 'exclusion-mode',
    },
}
for name in ('inputs', 'scripts', 'projects', 'logs', 'out', 'home'):
    (lane / name).mkdir(parents=True, exist_ok=True)
source_scripts = root / 'research/updates/26B123/evidence/sol/ghidra'
for name in ('ApplyNamesFast.java', 'ControlDecompile.java'):
    shutil.copy2(source_scripts / name, lane / 'scripts' / name)
identities = []
ledger = []
for sid in ('27.2-26B123-arm64e', '27.3-26C5035r-arm64e'):
    snapshot = root / 'snapshots' / sid
    manifest = json.loads((snapshot / 'manifest.json').read_text())
    inventory = {r['path']: r for r in json.loads((snapshot / manifest['inventory_path']).read_text())}
    build = manifest['build']
    for image_name, choices in selected.items():
        source = snapshot / 'Binaries' / image_name
        folder = lane / 'inputs' / build
        folder.mkdir(parents=True, exist_ok=True)
        target = folder / image_name
        digest = hashlib.sha256(source.read_bytes()).hexdigest()
        if digest != inventory['Binaries/' + image_name]['sha256']:
            raise RuntimeError('Source hash differs from manifest: ' + str(source))
        shutil.copy2(source, target)
        copy_digest = hashlib.sha256(target.read_bytes()).hexdigest()
        if digest != copy_digest:
            raise RuntimeError('Input copy hash mismatch')
        image = module.Image(target)
        low, high = image.text[2], image.text[2] + image.text[3]
        exports = module.export_names(snapshot, image.text_base)
        names = {a: n for a, n in exports.items() if low <= a < high and a not in image.text_names}
        (folder / (image_name + '.names.tsv')).write_text(''.join(f'0x{a:x}\t{n}\n' for a, n in sorted(names.items())))
        all_names = {**exports, **image.text_names}
        by_name = {n: a for a, n in all_names.items() if low <= a < high}
        rows = []
        for symbol, tag in choices.items():
            address = by_name.get(symbol)
            ledger.append({'build': build, 'image': image_name, 'symbol': symbol, 'tag': tag,
                           'address': hex(address) if address is not None else None,
                           'status': 'selected' if address is not None else 'not observed by symbol in this image',
                           'lc_function_start': address in image.starts if address is not None else None})
            if address is not None:
                if address not in image.starts:
                    raise RuntimeError('Selected symbol does not match a function start: ' + symbol)
                rows.append(f'0x{address:x}\t{tag}\t{symbol}\n')
        (folder / (image_name + '.selected.tsv')).write_text(''.join(rows))
        identities.append({'build': build, 'image': image_name, 'source': str(source.relative_to(root)),
                           'source_sha256': digest, 'manifest_sha256': inventory['Binaries/' + image_name]['sha256'],
                           'copy': str(target), 'copy_sha256': copy_digest, 'selected': len(rows)})
(lane / 'input-identities.json').write_text(json.dumps(identities, indent=2) + '\n')
(lane / 'selection-ledger.json').write_text(json.dumps(ledger, indent=2) + '\n')
print(json.dumps(identities, indent=2))
