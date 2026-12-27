"""Check glTF handedness, extents, finite attributes and primitive layout."""
import struct
from pathlib import Path
import json
import numpy as np


def validate(path,width):
    body=path.read_bytes()
    magic,version,size,l,t=struct.unpack_from('<4sIIII',body,0)
    assert magic==b'glTF' and size==len(body) and version==2
    doc=json.loads(body[20:20+l])
    blob=body[28+l:]
    def read(a):
        acc=doc['accessors'][a]
        view=doc['bufferViews'][acc['bufferView']]
        stride={'VEC3':3,'VEC4':4,'VEC2':2,'SCALAR':1}[acc['type']]
        dtype={5126:'<f4',5123:'<u2',5125:'<u4',5121:'u1'}[acc['componentType']]
        data=np.frombuffer(blob,dtype=dtype,count=acc['count']*stride,
                           offset=view.get('byteOffset',0)+acc.get('byteOffset',0))
        arr=data.reshape((-1,stride))
        assert np.isfinite(arr).all()
        return arr
    triangles=0
    verts=[]
    a=None
    assert any('normalTexture' in m for m in doc['materials'])
    for primitive in doc['meshes'][0]['primitives']:
        attrs=primitive['attributes']
        xyz=read(attrs['POSITION'])
        assert read(attrs['COLOR_0']).shape[0]==len(xyz)
        assert read(attrs['TEXCOORD_0']).shape[0]==len(xyz)
        normals=read(attrs['NORMAL'])
        norm=np.linalg.norm(normals,axis=1)
        assert .97<norm.min() and norm.max()<1.01
        tri=read(primitive['indices']).reshape((-1,3))
        assert tri.max()<len(xyz)
        triangles+=len(tri)
        verts.append(xyz)
        if primitive['material']==2:
            # Studs on the front edge face the sitter, Godot +Z.
            front=(xyz[:,2]>.463)
            print('Brass',front.sum(),normals[front,2].mean())
            assert front.sum()>50 and normals[front,2].mean()>.15
    merged=np.concatenate(verts)
    lo=merged.min(axis=0)
    hi=merged.max(axis=0)
    print(path.name,'extent',hi-lo,'min',lo,'max',hi,'tri',triangles)
    assert np.isclose((hi-lo)[0],width,atol=.0001) and triangles<150000
    assert np.allclose(lo[[0,2]],-hi[[0,2]],atol=.0001)
    assert abs(lo[1])<.0001 and .798<hi[1]<.822

if __name__=='__main__':
    import os
    assets=Path(os.environ.get("EBONY_DEST",Path(__file__).resolve().parents[4]/"game/art/salon"))
    for name,width in [('sofa',2.25),('armchair',1.11)]:
        validate(assets/(name+'.glb'),width)

