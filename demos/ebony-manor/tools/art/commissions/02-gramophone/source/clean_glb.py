"""Remove zero-area indexed faces created by roundoff at small bevels.
No vertex, UV, normal, or material is modified; rendering is unchanged.
"""
import json, struct
from pathlib import Path
import numpy as np


def clean_glb(path):
    path = Path(path)
    raw = path.read_bytes()
    n, kind = struct.unpack_from('<II', raw, 12)
    g = json.loads(raw[20:20+n])
    bin_n, bin_kind = struct.unpack_from('<II', raw, 20+n)
    blob = bytearray(raw[28+n:])
    assert bin_n == len(blob) and bin_kind == 0x004e4942

    def view(idx):
        a = g['accessors'][idx]
        b = g['bufferViews'][a['bufferView']]
        size = {'SCALAR': 1, 'VEC3': 3}[a['type']]
        dtype = {5126: '<f4', 5125: '<u4', 5123: '<u2', 5121: 'u1'}[a['componentType']]
        assert 'byteStride' not in b
        return a, np.frombuffer(blob, dtype=dtype, count=a['count']*size,
                                offset=b.get('byteOffset', 0)+a.get('byteOffset', 0)).reshape(-1, size)

    removed = 0
    for m in g['meshes']:
        for p in m['primitives']:
            _, pos = view(p['attributes']['POSITION'])
            a, ix = view(p['indices'])
            inds = ix.reshape(-1, 3)
            v = pos[inds]
            area2 = np.linalg.norm(np.cross(v[:, 1]-v[:, 0], v[:, 2]-v[:, 0]), axis=1)
            keep = inds[area2 > 1e-14].ravel()
            gone = len(inds)-len(keep)//3
            if gone:
                squeezed = ix.ravel()
                squeezed[:keep.size] = keep
                squeezed[keep.size:] = 0
                a['count'] = int(keep.size)
                if 'min' in a: a['min'] = [int(keep.min())]
                if 'max' in a: a['max'] = [int(keep.max())]
                removed += gone
    if removed:
        j = json.dumps(g, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
        j += b' ' * ((-len(j)) % 4)
        path.write_bytes(struct.pack('<4sII', b'glTF', 2, 28+len(j)+len(blob)) +
                         struct.pack('<II', len(j), kind)+j+struct.pack('<II', len(blob), bin_kind)+blob)
    return removed

