"""Collect build-time license declarations and texts without guessing licenses."""
from pathlib import Path
import json
import os
import shutil
import subprocess

root = Path('rustdesk')
output = root / 'license-evidence'
output.mkdir(exist_ok=True)
metadata = json.loads(subprocess.check_output([
    'cargo', 'metadata', '--locked', '--format-version', '1',
    '--filter-platform', 'x86_64-pc-windows-msvc', '--features', 'flutter,hwcodec'
]).decode('utf-8-sig'))
rows = []
for package in metadata['packages']:
    parent = Path(package['manifest_path']).parent
    label = f"{package['name']}-{package['version']}"
    candidates = {p for p in parent.iterdir() if p.is_file() and
                  p.name.lower().startswith(('license', 'licence', 'copying', 'notice'))}
    if package.get('license_file'):
        candidates.add(parent / package['license_file'])
    texts = []
    for source in sorted(candidates):
        if source.is_file():
            target = output / 'cargo' / label / source.name
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
            texts.append(target.relative_to(root).as_posix())
    rows.append({'package': label, 'declared_license': package.get('license'),
        'repository': package.get('repository'), 'source': package.get('source'),
        'license_texts': texts, 'review_status': 'not-an-automated-license-approval'})

vcpkg = Path(os.environ['VCPKG_ROOT']) / 'installed/x64-windows-static/share'
for source in sorted(vcpkg.glob('*/copyright')):
    target = output / 'vcpkg' / source.parent.name / 'copyright'
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source, target)

(output / 'cargo-declarations.json').write_text(json.dumps(rows, indent=2), encoding='utf-8')
print(f'Collected {len(rows)} Cargo declarations and native dependency copyright files')

for source in Path('.github/nextdesk/third-party').glob('*.txt'):
    shutil.copyfile(source, output / source.name)
