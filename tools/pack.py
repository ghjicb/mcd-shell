#!/usr/bin/env python3
"""打包 mcd 共创版 APK：替换 classes.dex / 资产，v2 签名。
用法: python3 pack.py <dex> <输出apk> [额外资产 key=路径 ...]"""
import zipfile, json, sys, os
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from apksign import build_zip, sign_v2

SRC = os.environ.get('MCD_BASE', os.path.join(HERE, '..', 'base', 'base.apk'))
KEYPATH = os.environ.get('MCD_KEY', os.path.join(HERE, '..', 'keys', 'key.json'))
KEY = json.load(open(KEYPATH))
K = {'n': int(KEY['n']), 'e': int(KEY['e']), 'd': int(KEY['d'])}
CRT = bytes.fromhex(KEY['cert'])

dex_path, out_path = sys.argv[1], sys.argv[2]
extra = {}
for a in sys.argv[3:]:
    k, v = a.split('=', 1)
    extra[k] = open(v, 'rb').read()

dex = open(dex_path, 'rb').read()
layout = open(os.path.join(HERE, '..', 'assets', 'pad_layout.txt'), 'rb').read()

z = zipfile.ZipFile(SRC)
entries = []
seen = set()
for inf in z.infolist():
    if inf.filename.startswith('META-INF/'):
        continue
    if inf.filename == 'classes.dex':
        data = dex
    elif inf.filename == 'assets/pad_layout.txt':
        data = layout
    else:
        data = z.read(inf.filename)
    seen.add(inf.filename)
    align = 16384 if inf.filename.endswith('.so') else (4 if inf.filename in ('resources.arsc', 'AndroidManifest.xml') else 1)
    entries.append((inf.filename, data, align, inf.compress_type))
z.close()

for k, v in extra.items():
    if k not in seen:
        entries.append((k, v, 1, zipfile.ZIP_STORED))

zb, cd, eocd = build_zip(entries)
open(out_path, 'wb').write(sign_v2(zb, cd, eocd, K, CRT))
print('OK', out_path)
