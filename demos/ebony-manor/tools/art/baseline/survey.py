import bpy, numpy as np, sys, os
from pathlib import Path
from paths import CACHE as root
for arg in sys.argv[1:]:
 bpy.ops.wm.read_factory_settings(use_empty=True)
 if (root/'rocket'/arg).exists():
    bpy.ops.import_scene.fbx(filepath=str(next((root/'rocket'/arg).glob('*.fbx'))),use_image_search=False)
 else: bpy.ops.import_scene.gltf(filepath=str(root/'candidates'/(arg+'.glb')))
 print(arg)
 for ob in bpy.context.scene.objects:
    if ob.type!='MESH':continue
    v=np.array([tuple(ob.matrix_world@pt.co) for pt in ob.data.vertices])
    print(ob.name,len(v),v.min(axis=0).round(3),v.max(axis=0).round(3),[m.name for m in ob.data.materials])
    if (root/'rocket'/arg).exists():
        for mat in ob.data.materials:
            ids=np.unique([idx for p in ob.data.polygons if p.material_index==ob.data.materials.find(mat.name) for idx in p.vertices])
            if len(ids):print(mat.name,len(ids),v[ids].min(axis=0).round(4),v[ids].max(axis=0).round(4))
        if ob.name.find('ead')>=0:print([k.name for k in ob.data.shape_keys.key_blocks][:10] if ob.data.shape_keys else 'no shapes')
    else:
        v-=np.array([0,0,v[:,2].min()])
        for z in np.arange(1.51,1.91,.025):
            p=v[(abs(v[:,2]-z)<.016)&(abs(v[:,0])<.24)]
            if len(p):print('%.3f'%z,p.min(0)[:2].round(3),p.max(0)[:2].round(3))

