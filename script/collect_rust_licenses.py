#!/usr/bin/env python3
"""Collect pinned Cargo package notices. Input is cargo metadata JSON; no network.

Generate metadata with cargo metadata --locked --no-default-features
--filter-platform aarch64-apple-darwin --format-version 1.
The complete resolved graph can include optional packages that are not linked.
"""
import argparse
import hashlib
import json
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('metadata', type=Path)
parser.add_argument('fallbacks', type=Path)
parser.add_argument('cargo_lock', type=Path)
parser.add_argument('output', type=Path)
args = parser.parse_args()
document = json.loads(args.metadata.read_text())
parts = ['XNG Cargo dependency notices\n',
         'Complete resolved graph; includes optional packages that may not be linked.\n',
         'Cargo.lock SHA256: ' + hashlib.sha256(args.cargo_lock.read_bytes()).hexdigest() + '\n']
count = 0
for package in sorted(document['packages'], key=lambda p: (p['name'], p['version'])):
    if not package['source']:
        continue
    root = Path(package['manifest_path']).parent
    files = [p for p in root.rglob('*') if p.is_file()
             and (p.name.upper().startswith(('LICENSE', 'LICENCE', 'COPYING', 'NOTICE', 'COPYRIGHT', 'UNLICENSE'))
                  or any(part.upper() in ('LICENSES', 'LICENCES') for part in p.relative_to(root).parts[:-1]))
             and p.suffix not in ('.rs', '.json', '.toml')]
    if package.get('license_file'):
        license_file = Path(package['license_file'])
        if not license_file.is_absolute():
            license_file = root / license_file
        if license_file.is_file():
            files.append(license_file)
    if not files:
        files = list(args.fallbacks.glob(package['name'] + '-' + package['version'] + '-*.txt'))
    if not files:
        raise SystemExit('Missing original notice: ' + package['name'] + ' ' + package['version'])
    parts.append('\n' + '=' * 72 + '\n' + package['name'] + ' ' + package['version'] + '\n')
    parts.append('SPDX: ' + (package['license'] or 'see original notice') + '\n')
    parts.append('Source: ' + (package['repository'] or package['source']) + '\n')
    parts.append('Authors: ' + ', '.join(package['authors']) + '\n')
    for file in sorted(set(files)):
        parts.append('\n--- ' + str(file.relative_to(root) if root in file.parents else file.name) + ' ---\n')
        parts.append(file.read_text(errors='replace') + '\n')
    count += 1
args.output.write_text(''.join(parts))
print(f'Collected original notices for {count} resolved packages')
