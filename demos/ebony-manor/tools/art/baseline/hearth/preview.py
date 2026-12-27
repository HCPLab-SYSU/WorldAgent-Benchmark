"""CPU-only review render of the actual exported result."""
from pathlib import Path
import bpy
from mathutils import Vector
import os
TEMP=Path(os.environ["EBONY_STUDIO"])/'hearth'
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(TEMP/'hearth.glb'))
sc=bpy.context.scene
sc.render.engine='CYCLES'
sc.cycles.device='CPU'
sc.cycles.samples=8
sc.cycles.use_denoising=True
sc.cycles.max_bounces=3
sc.render.resolution_x=1180
sc.render.resolution_y=835
sc.render.resolution_percentage=100
sc.render.threads_mode='FIXED'
sc.render.threads=8
sc.view_settings.view_transform='AgX'
sc.world=bpy.data.worlds.new('winter')
sc.world.use_nodes=True
bg=sc.world.node_tree.nodes.get('Background')
bg.inputs[0].default_value=(.3,.36,.5,1.)
bg.inputs[1].default_value=.42

def at(target):
    return Vector((target[0],-target[2],target[1]))
def light(p,w,col,r,area=False):
    ld=bpy.data.lights.new('light','AREA' if area else 'POINT')
    ld.energy=w;ld.color=col
    lo=bpy.data.objects.new('light',ld);sc.collection.objects.link(lo)
    lo.location=at(p)
    if area:
        lo.rotation_euler=(at((0.,.8,0.))-lo.location).to_track_quat('-Z','Y').to_euler()
        ld.size=r
    else:ld.shadow_soft_size=r
light((-2.3,3.9,2.9),380,(1.,.83,.65),1.9,True)
light((2.2,1.9,.8),85,(.61,.73,1.),1.4,True)
for x in [-.92,.92]:light((x,1.94,.25),4.5,(1.,.58,.17),.082)
light((0,.411,.293),21,(1.,.22,.026),.193)
def back(loc,size,col):
    bpy.ops.mesh.primitive_cube_add(location=at(loc))
    ob=bpy.context.object
    ob.scale=(size[0],size[2],size[1])
    m=bpy.data.materials.new('preview');m.diffuse_color=(*col,1.);ob.data.materials.append(m)
back((0,-.01,0),(7,.01,5),(.062,.026,.018))
back((0,1.,-.011),(7,6,.01),(.038,.067,.059))
def shot(tag,eye,target,fov):
    d=bpy.data.cameras.new('inspection')
    cam=bpy.data.objects.new('lens',d);sc.collection.objects.link(cam)
    cam.location=at(eye)
    cam.rotation_euler=(at(target)-cam.location).to_track_quat('-Z','Y').to_euler()
    d.type='ORTHO';d.ortho_scale=fov
    sc.camera=cam;sc.render.filepath=str(TEMP/(tag+'.png'))
    bpy.ops.render.render(write_still=True)
shot('hero',(1.74,3.1,5.),(0,.97,.222),3.31)
shot('front',(0,1.62,5.),(0,.99,.225),3.10)
shot('coals',(1.5,2.27,3.55),(0,.317,.292),1.54)
shot('room',(4.7,4.7,5.),(0,.975,.234),3.81)

