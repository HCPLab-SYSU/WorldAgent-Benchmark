# coding: utf-8
"""Offline CPU product photographs, rendered from re-imported delivery, never exported."""
from pathlib import Path
import bpy, sys
from mathutils import Vector
p=Path(__file__).resolve().parent.parent
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(p/'delivery'/'asset.glb'))
s=bpy.context.scene
s.render.threads_mode='FIXED'; s.render.threads=2
s.render.engine='CYCLES'; s.cycles.device='CPU'
s.cycles.samples=14; s.cycles.use_denoising=True
s.cycles.max_bounces=5; s.cycles.diffuse_bounces=2; s.cycles.glossy_bounces=3
s.cycles.adaptive_threshold=.063
s.render.resolution_x=1260; s.render.resolution_y=920; s.render.resolution_percentage=100
s.render.image_settings.file_format='PNG'; s.render.image_settings.color_mode='RGB'; s.render.image_settings.compression=21
s.view_settings.view_transform='AgX'; s.view_settings.look='AgX - Medium High Contrast'
s.view_settings.exposure=.4
w=bpy.data.worlds.new('Charcoal atelier'); s.world=w
w.use_nodes=True; b=w.node_tree.nodes.get('Background')
b.inputs['Color'].default_value=(.23,.28,.36,1); b.inputs['Strength'].default_value=.28
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,-.007))
o=bpy.context.object; m=bpy.data.materials.new('Atelier studio floor only'); m.use_nodes=True
f=m.node_tree.nodes.get('Principled BSDF')
f.inputs['Base Color'].default_value=(.081,.065,.055,1); f.inputs['Roughness'].default_value=.88
o.data.materials.append(m)
def aim(o,center):
    o.rotation_euler=(Vector(center)-o.location).to_track_quat('-Z','Y').to_euler()
def lamp(name,loc,color,energy,sz,target=(0,0,.72),y=None):
    d=bpy.data.lights.new(name,'AREA'); d.color=color; d.energy=energy
    if y:
        d.shape='RECTANGLE'; d.size=sz; d.size_y=y
    else:
        d.shape='DISK'; d.size=sz
    ob=bpy.data.objects.new(name,d); s.collection.objects.link(ob); ob.location=loc; aim(ob,target)
lamp('Warm window frontal key',(-2.5,-2.95,3.8),(1,.79,.60),460,2.35,y=1.85)
lamp('Cool reflected light',(3.4,-2.3,2.0),(.63,.76,1),235,2.03,y=1.44)
lamp('High silver rim',(1.4,2.1,3.54),(.92,.96,1),630,2.6,y=1.7)
lamp('Kicking side bounce',(-3.1,.84,1.63),(1,.82,.66),155,1.6,y=.61)
d=bpy.data.cameras.new('Unit photos'); d.type='ORTHO'
ob=bpy.data.objects.new('Unit photos',d); s.collection.objects.link(ob); s.camera=ob
cams={
 '01-front':((.44,-5.4,1.86),(0,-.05,.77),2.94),
 '02-oblique':((3.65,-4.68,3.68),(0,0,.737),3.19),
 '03-back':((-3.16,4.89,2.52),(0,0,.74),3.18),
}
for name,(xyz,target,scale) in cams.items():
    if len(sys.argv)>1 and name not in sys.argv[1:]: continue
    d.ortho_scale=scale; ob.location=xyz; aim(ob,target)
    print('Rendering',name,flush=True)
    s.render.filepath=str(p/'preview'/f'{name}.png')
    bpy.ops.render.render(write_still=True)
