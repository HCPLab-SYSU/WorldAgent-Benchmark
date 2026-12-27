"""Reapply the Godot-captured bone matrices to the actual skin weights.

Reads the JSON produced by gallery.gd and its matching GLBs. This intentionally
doesn't reuse the bind generator or IK solver; the goal is to catch mismatched
joint order, broken seams, hovering or underground soles after a changed fit.
"""
from pathlib import Path
import argparse
import json
import struct
import numpy as np


def measurement(path: Path, samples: dict):
    raw = path.read_bytes()
    length, = struct.unpack_from("<I", raw, 12)
    doc = json.loads(raw[20:20+length])
    names = [doc["nodes"][n]["name"] for n in doc["skins"][0]["joints"]]
    assert len(names) == 19

    def read(index):
        d = doc['accessors'][index]
        bv = doc['bufferViews'][d['bufferView']]
        start = 28 + length + bv.get('byteOffset',0) + d.get('byteOffset',0)
        width = {'SCALAR':1, 'VEC3':3, 'VEC4':4}[d['type']]
        dt = np.dtype({5121:'u1',5123:'<u2',5125:'<u4',5126:'<f4'}[d['componentType']])
        return np.ndarray((d['count'],width),dt,raw,start,
                          (bv.get('byteStride',width*dt.itemsize),dt.itemsize))

    pos, idx, weights, edges = [], [], [], []
    offset = 0
    for mesh in doc['meshes']:
        for part in mesh['primitives']:
            attributes = part['attributes']
            v = read(attributes['POSITION'])
            index = read(attributes['JOINTS_0'])
            w = read(attributes['WEIGHTS_0'])
            assert np.allclose(w.sum(axis=1),1.,rtol=2.e-5) and np.min(w)>=0.
            assert np.max(index)<len(names)
            if 'indices' in part:
                ids = read(part['indices']).ravel().astype(int).reshape(-1,3)+offset
                edges.append(np.vstack((ids[:,[0,1]],ids[:,[1,2]],ids[:,[2,0]])))
            pos.append(v)
            idx.append(index)
            weights.append(w)
            offset += len(v)
    pos, idx, weights = [np.vstack(x) for x in (pos, idx, weights)]
    edges = np.vstack(edges)
    assert np.isfinite(pos).all()
    # Ignore the many head, cap and earring triangles for edge strain.
    edges = edges[pos[edges[:,0],1] < pos[:,1].max()*.85]
    lengths = np.linalg.norm(pos[edges[:,0]]-pos[edges[:,1]],axis=1)
    xyz = np.hstack((pos,np.ones((len(pos),1),dtype=np.float32)))
    low = []
    movable = path.stem not in ("old_lady_rig", "host_rig")
    shoes = {
        side: (idx[:,0] == names.index("Shoe"+side)) & (weights[:,0] > .99)
        for side in ("L","R")
    } if movable else {}
    clearance = {side: [] for side in shoes}
    tray = []
    longest = 0.
    fallen = None
    for label, rows in samples.items():
        matrices = {r[0]:np.asarray(r[1:],np.float32).reshape(3,4) for r in rows}
        bones = np.stack([matrices[name] for name in names])
        matrices = np.einsum("ij,ijkl->ikl",weights,bones[idx])
        posed = np.einsum("ijk,ik->ij",matrices,xyz)
        assert np.isfinite(posed).all()
        if label=="fallen":
            heights = posed[:,1]
            fallen = [round(float(q),3) for q in [heights.min(),heights.max()]]
            continue
        low.append(float(posed[:,1].min()))
        if label.startswith("walk"):
            for side, shoe in shoes.items():
                clearance[side].append(float(posed[shoe,1].min()))
            if path.stem == "butler_rig":
                up = bones[names.index("Chest"),:,1]
                tray.append(float(np.degrees(np.arccos(
                    np.clip(up[1]/np.linalg.norm(up), -1., 1.)))))
        after = np.linalg.norm(posed[edges[:,0]]-posed[edges[:,1]],axis=1)
        longest = max(longest,float((after-lengths).max()))
    print(path.stem, '%d points'%len(pos), 'floor %.3f .. %.3f m'%(min(low),max(low)),
          'largest edge extension %.3f m'%longest,'prone bounds',fallen)
    for side, heights in clearance.items():
        if not (len(heights)==24 and abs(min(heights))<.005 and .018<max(heights)<.12):
            print("Unexpected foot clearance", path.stem, side, heights)
            return False
    if tray:
        print("  peak tray tilt", round(max(tray), 2), "degrees")
        if max(tray) > 1.5:
            return False
    if max(abs(min(low)),abs(max(low))) > .005:
        return False
    if fallen and not (-.005<=fallen[0]<=.005 and fallen[1]<.55):
        return False
    return True


if __name__=='__main__':
    cli=argparse.ArgumentParser()
    cli.add_argument("assets",type=Path)
    cli.add_argument("samples",type=Path,nargs="+")
    args=cli.parse_args()
    ok=True
    for s in args.samples:
        people=json.loads(s.read_text(encoding='utf8'))
        for role,samples in people.items():
            ok = measurement(args.assets/(role+'_rig.glb'),samples) and ok
    if not ok:raise SystemExit("Inspect sole or fallen heights")

