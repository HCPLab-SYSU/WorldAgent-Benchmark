from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from workshop import build,TEMP,OUT
import json
import struct
import shutil
from carve import sculpt
from firebox import coals,grille
from mantel import clock,sticks
if __name__=='__main__':
    sculpt()
    coals()
    grille()
    clock()
    sticks()
    build()
    # Check glTF axes and bounds before installing the game asset.
    package=TEMP/'hearth.glb'
    raw=package.read_bytes()
    magic,version,size,length=struct.unpack_from('<4sIII',raw)
    assert magic==b'glTF' and version==2 and size==len(raw)
    data=json.loads(raw[20:20+length])
    attrs=[data['accessors'][p['attributes']['POSITION']] for p in data['meshes'][0]['primitives']]
    low=[min(p['min'][i] for p in attrs)for i in range(3)]
    high=[max(p['max'][i]for p in attrs)for i in range(3)]
    assert all(abs(v-t)<.0002 for v,t in zip(low+high,[-1.325,0,0,1.325,1.983,.52])),(low,high)
    print('Bounds:',low,high)
    assert all('bufferView' in i for i in data['images'])
    assert sum(data['accessors'][p['indices']]['count']//3 for p in data['meshes'][0]['primitives']) < 200000
    if '--install' in sys.argv:
        shutil.copyfile(package,OUT/'hearth.glb')

