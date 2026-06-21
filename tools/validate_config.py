#!/usr/bin/env python3
'''Validate prompt.yml with only the Python standard library.'''
from pathlib import Path
import sys

ALLOWED = {'time_format', 'dir_style', 'show_exit'}


def parse_config(text):
    data = {}
    for raw in text.splitlines():
        line = raw.strip()
        if not line or line.startswith('#'):
            continue
        if ':' not in line:
            raise ValueError('missing colon: ' + raw)
        key, value = line.split(':', 1)
        key = key.strip()
        value = value.strip().strip('"')
        if key in data:
            raise ValueError('duplicate key: ' + key)
        data[key] = value
    return data


def main(argv):
    path = Path(argv[1] if len(argv) > 1 else 'prompt.yml')
    data = parse_config(path.read_text(encoding='utf-8'))
    missing = ALLOWED - data.keys()
    extra = data.keys() - ALLOWED
    if missing:
        print('missing keys: ' + ', '.join(sorted(missing)), file=sys.stderr)
        return 1
    if extra:
        print('unknown keys: ' + ', '.join(sorted(extra)), file=sys.stderr)
        return 1
    if data['dir_style'] not in {'basename', 'full'}:
        print('dir_style must be basename or full', file=sys.stderr)
        return 1
    if data['show_exit'] not in {'true', 'false'}:
        print('show_exit must be true or false', file=sys.stderr)
        return 1
    print('prompt.yml looks valid')
    return 0


if __name__ == '__main__':
    raise SystemExit(main(sys.argv))
