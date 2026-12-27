"""Fetch only approved body meshes and selected face maps from the Microsoft Rocketbox MIT set."""
from pathlib import Path
import json,hashlib,urllib.request,time,sys
from concurrent.futures import ThreadPoolExecutor
from paths import CACHE as ROOT
commit='0943055db6ec570bcef9f2c8b41c9e5467c808f9'
base='https://raw.githubusercontent.com/microsoft/Microsoft-Rocketbox/'+commit+'/'
def get(rec):
    name=rec['path'].split('/')[-1]
    target=ROOT/'rocket'/rec['path'].split('/')[3]/name
    target.parent.mkdir(parents=True,exist_ok=True)
    if target.is_file() and target.stat().st_size==rec['size']:return
    for n in range(3):
        try:
            with urllib.request.urlopen(base+rec['path'],timeout=48) as f:data=f.read()
            assert hashlib.sha1(('blob '+str(len(data))+'\0').encode()+data).hexdigest()==rec['sha']
            target.write_bytes(data); print(name,len(data),flush=True)
            return
        except Exception as e:
            if n==2:print("failed",name,repr(e),flush=True)
            time.sleep(2*n+1)
if __name__=='__main__':
    tree=ROOT/'tree.json'
    if not tree.exists():
        tree.write_text(json.dumps(json.load(urllib.request.urlopen("https://api.github.com/repos/microsoft/Microsoft-Rocketbox/git/trees/"+commit+"?recursive=1"))["tree"]))
    records=json.loads(tree.read_text(encoding='utf-8-sig'))
    ids=sys.argv[1:]
    picks=[r for r in records if r['path'].startswith('Assets/Avatars/') and r['path'].split('/')[3:4] and r['path'].split('/')[3] in ids and r['path'].endswith(('_facial.fbx','_head_color.tga','_opacity_color.tga'))]
    with ThreadPoolExecutor(max_workers=4) as pool:list(pool.map(get,picks))

