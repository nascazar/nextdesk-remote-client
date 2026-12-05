"""Prepare candidate metadata and fail closed if excluded binaries are present."""
from pathlib import Path
import hashlib
import json
import sys


def inventory(root: Path):
    excluded = ('usbmmidd', 'printer_driver', 'rustdeskprinterdriver', 'sciter', 'flutter_gpu_texture_renderer')
    rows = []
    for path in sorted(root.rglob('*')):
        if not path.is_file():
            continue
        relative = path.relative_to(root).as_posix()
        # License declarations may mention an excluded product or its OSS binding.
        # Reject executable/driver payloads, not the evidence documenting them.
        executable = path.suffix.lower() in ('.dll', '.exe', '.sys', '.inf', '.cat', '.zip', '.bat')
        if executable and any(name in relative.lower() for name in excluded):
            raise SystemExit(f'Excluded component in candidate: {relative}')
        rows.append({'path': relative, 'sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
                     'bytes': path.stat().st_size})
    if not rows:
        raise SystemExit('Empty package')
    return rows


if __name__ == '__main__':
    root = Path(sys.argv[1]).resolve()
    # Source, privacy and licensing information travel with the portable payload.
    for source in [Path('LICENCE'), *Path('docs').glob('*.md')]:
        (root / source.name).write_bytes(source.read_bytes())
    rows = inventory(root)
    (root / 'PACKAGE-SHA256.json').write_text(
        json.dumps(rows, indent=2), encoding='utf-8')
    print(f'Candidate inventory: {len(rows)} files; excluded drivers absent')
