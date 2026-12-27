"""Assemble specific CC0 Poly Haven props without changing geometry or retouching textures."""
from concurrent.futures import ThreadPoolExecutor
import time, hashlib,sys, urllib.request, urllib.parse, struct, json
from pathlib import Path
from paths import CACHE as INPUTS
CACHE=INPUTS/'polyhaven'
CACHE.mkdir(exist_ok=True)
CACHE.mkdir(parents=True,exist_ok=True)
def get(u,ck=None):
    assert urllib.parse.urlsplit(u).netloc in ('api.polyhaven.com','dl.polyhaven.org')
    path=CACHE/(hashlib.sha256(u.encode()).hexdigest()[:13]+'-'+u.split('/')[-1])
    for n in range(4):
        try:
            if path.exists():d=path.read_bytes()
            else:
                req=urllib.request.Request(u,headers={'User-Agent':'EbonyManor Art study / local scene staging'})
                with urllib.request.urlopen(req,timeout=45) as r:d=r.read()
            if ck and hashlib.md5(d).hexdigest()!=ck: raise ValueError(u)
            if not path.exists():path.write_bytes(d)
            return d
        except Exception as e:
            if n==3:raise
            time.sleep(1+n*1.8)

def model(name,k='1k'):
    meta=json.loads(get('https://api.polyhaven.com/files/'+name))
    root=meta['gltf'][k]['gltf']
    scene=json.loads(get(root['url'],root['md5']))
    def read(u):
        m=root['include'][u]
        return get(m['url'],m['md5'])
    assert len(scene['buffers'])==1
    blob=bytearray(read(scene['buffers'][0].pop('uri')))
    for img in scene.get('images',[]):
        if 'uri' not in img:continue
        uri=img.pop('uri')
        im=read(uri)
        blob.extend(bytes((-len(blob))%4))
        img.update(bufferView=len(scene['bufferViews']),mimeType='image/png' if uri.endswith('.png') else 'image/jpeg')
        scene['bufferViews'].append(dict(buffer=0,byteOffset=len(blob),byteLength=len(im)))
        blob.extend(im)
    scene['buffers'][0]['byteLength']=len(blob)
    blob.extend(bytes((-len(blob))%4))
    header=json.dumps(scene,separators=(',',':')).encode()
    header+=b' '*(-len(header)%4)
    glb=struct.pack('<4s4I',b'glTF',2,28+len(header)+len(blob),len(header),0x4e4f534a)+header+struct.pack('<I4s',len(blob),b'BIN\0')+blob
    (CACHE/(name+'.glb')).write_bytes(glb)
    return str(len(glb)//1024)+' KiB'
def texture(name,k='1k'):
    meta=json.loads(get('https://api.polyhaven.com/files/'+name))
    for key in ('Diffuse','nor_gl','arm'):
        data=meta[key][k]['jpg']
        (CACHE/(name+'_'+key+'.jpg')).write_bytes(get(data['url'],data['md5']))
    return k
def job(line):
    try:
        name=line.strip(':')
        val=texture(name,'2k' if name=='herringbone_parquet' else '1k') if ':' in line else model(name)
        print(name,val,flush=True)
    except Exception as e:print('Failed',line,repr(e),flush=True)

if __name__=='__main__':
    with ThreadPoolExecutor(max_workers=4) as pool:list(pool.map(job,sys.argv[1:]))

