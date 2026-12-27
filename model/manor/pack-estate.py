"""Build the static exterior mesh with Python 3 + NumPy. No runtime dependencies.

At the repository root run python model/manor/pack-estate.py
Optional arguments: native game/art/estate directory, output file.
"""
import json, gzip, struct, sys
from pathlib import Path

import numpy as np


root = Path(__file__).resolve().parents[2]
base = Path(sys.argv[1]) if len(sys.argv) > 1 else root / 'demos/ebony-manor/game/art/estate'
out = Path(sys.argv[2]) if len(sys.argv) > 2 else root / 'cases/ebony-manor/snowbound.mesh'
out.parent.mkdir(exist_ok=True, parents=True)
data = json.loads((base / 'manor.json').read_text(encoding='utf8'))
groups = [[], [], []]
for asset in data['assets']:
    name = asset['id']
    if name not in ('estates','pine','garden','hall','salon','shed','glass','vestibule'):
        continue
    stream = gzip.decompress((base / (name + '.bin')).read_bytes())
    offset = 0
    for part in asset['parts']:
        n, count = part['vertices'], part['indexCount']
        start, offset = offset, offset + 36*n + count*4
        if name not in ('estates','pine','garden') and part['kind'] not in ('roof','shell','wall','door','high'):
            continue
        xyz = np.frombuffer(stream,'<f4',n*3,start).reshape(n,3)
        normal = np.frombuffer(stream,'<f4',n*3,start+n*12).reshape(n,3)
        color = np.frombuffer(stream,'u1',n*4,start+n*24).reshape(n,4)
        indices = np.frombuffer(stream,'<u4',count,start+n*36).reshape(-1,3)[:,::-1]
        if name == 'garden':
            selection = np.all(np.abs(xyz[:,[0,2]] - [2.5,12.5])<34.0, axis=1)
            indices = indices[selection[indices].any(axis=1) | (np.ptp(xyz[indices],axis=1).max(axis=1)>10)]
        # Keep a single copy of each referenced vertex.
        used, inv = np.unique(indices.flatten(), return_inverse=True)
        groups[{'garden':1, 'pine':2}.get(name,0)].append((xyz[used],normal[used],color[used],inv))
trees = data['trees'] + [
    [-24,37,1.4,0],[-21,38,1.1,2],[-25,33,.9,2],[-16,36,1.5,1],[-19,34,1.2,.5],
    [6,39,.8,.2],[12,39,.9,.4],[22,39,.95,.2],[28,39,1.1,1],[30,37,1.3,.7],
    [-25,11,1.5,0],[-24,14,1.1,0],[-24,23,1.3,0],[-19,28,1.4,0],[-10,38,.7,0]
]
trees.extend([[-24+2.5*i,-13+np.sin(i*5)*2,1.27+np.cos(i*61)*.48,float(i)] for i in range(22)])
trees = np.asarray([t for t in trees if abs(t[0]-2.5)<28.5 and abs(t[1]-12.5)<29], '<f4')
blob = bytearray(struct.pack('<II', 1, len(trees))) + trees.tobytes()
for pieces in groups:
    pos = np.concatenate([v for v,n,c,f in pieces])
    normal = np.concatenate([n for v,n,c,f in pieces])
    color = np.concatenate([c for v,n,c,f in pieces])
    offsets = np.cumsum([0] + [len(v) for v,n,c,f in pieces])[:-1]
    faces = np.concatenate([f + off for (v,n,c,f),off in zip(pieces,offsets)])
    print(len(pos),len(faces)//3,np.max(np.abs(pos)))
    # Quantize to 1/512 of a world unit, then delta-encode per axis for gzip.
    assert np.max(np.abs(pos)) < 64
    points = np.rint(pos*512).astype('<i2')
    blob += struct.pack('<II',len(pos),len(faces))
    blob += np.diff(points.T,axis=1,prepend=np.zeros((3,1),'<i2')).astype('<i2').tobytes()
    blob += np.round(normal.T.clip(-1,1)*127).astype('i1').tobytes()
    blob += color.T.tobytes()
    blob += bytes(-len(blob)%4)
    blob += np.diff(faces,prepend=0).astype('<i4').tobytes()
out.write_bytes(gzip.compress(bytes(blob),6,mtime=0))
print(out, out.stat().st_size)
