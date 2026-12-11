# msbt.py <file>: prints label = text for a Message Studio file (labels from LBL1, texts from TXT2)
import struct, sys
d = open(sys.argv[1], 'rb').read()
bom = '<' if d[8:10] == b'\xff\xfe' else '>'
sections, at = {}, 0x20
while at + 16 <= len(d):
    kind, size = d[at:at+4], struct.unpack_from(bom + 'I', d, at + 4)[0]
    sections[kind] = d[at+16:at+16+size]
    at += 16 + size
    at = (at + 15) & ~15
lbl, txt = sections[b'LBL1'], sections[b'TXT2']
labels = {}
groups = struct.unpack_from(bom + 'I', lbl, 0)[0]
for g in range(groups):
    count, off = struct.unpack_from(bom + 'II', lbl, 4 + g * 8)
    for _ in range(count):
        n = lbl[off]; name = lbl[off+1:off+1+n].decode(); idx = struct.unpack_from(bom + 'I', lbl, off+1+n)[0]
        labels[idx] = name; off += 1 + n + 4
count = struct.unpack_from(bom + 'I', txt, 0)[0]
offs = [struct.unpack_from(bom + 'I', txt, 4 + i * 4)[0] for i in range(count)] + [len(txt)]
for i in range(count):
    raw = txt[offs[i]:offs[i+1]].decode('utf-16-le' if bom == '<' else 'utf-16-be', 'replace')
    clean = ''.join(c if c.isprintable() else ' ' for c in raw).strip()
    print(f"{labels.get(i, i)} = {clean}")
