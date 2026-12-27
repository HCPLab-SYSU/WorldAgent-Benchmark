"""Off-screen CPU proof from the final glTF exports, no live editor."""
from bench import *
from mathutils import Vector
import sys

name=sys.argv[1]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(EXPORT/(name+'.glb')))
sc=bpy.context.scene
sc.render.engine='CYCLES'
sc.cycles.device='CPU'
sc.render.threads_mode='FIXED'
sc.render.threads=4
sc.cycles.samples=5
sc.cycles.max_bounces=3
sc.cycles.use_denoising=True
sc.render.resolution_x=1100
sc.render.resolution_y=755
sc.render.resolution_percentage=100
sc.world=bpy.data.worlds.new("Studio")
sc.world.use_nodes=True
sc.world.node_tree.nodes.get("Background").inputs[0].default_value=(.24,.25,.32,1)
sc.view_settings.view_transform='AgX'
sc.view_settings.look='AgX - Medium High Contrast'
bpy.ops.mesh.primitive_plane_add(size=100,location=(0,0,-.001))
base=bpy.data.materials.new("Floor")
base.diffuse_color=(.164,.147,.126,1.)
bpy.context.object.data.materials.append(base)
def lookat(ob,p):
    ob.rotation_euler=(Vector(p)-ob.location).to_track_quat('-Z','Y').to_euler()
def spot(p,tint,power,size):
    bpy.ops.object.light_add(type='AREA',location=p)
    light=bpy.context.object
    light.data.shape='DISK'
    light.data.size=size;light.data.energy=power;light.data.color=tint
    lookat(light,(0,0,.41))
spot((-2,-3,3.21),(1,.76,.48),430,3.)
spot((.7,1.7,2.11),(.75,.83,1.),310,1.7)
spot((1.7,-1,1.07),(1,.83,.74),58,1.2)
bpy.ops.object.camera_add(location=(1.749,-3.44,2.135))
cam=bpy.context.object
sc.camera=cam
cam.data.type='ORTHO'
cam.data.ortho_scale=2.89 if name=='sofa' else 2.06
lookat(cam,(0,0,.399))
sc.render.filepath=str(WORK/(name+'.png'))
bpy.ops.render.render(write_still=True)
if 'back' in sys.argv:
    cam.location=(2.649,2.26,2.335)
    lookat(cam,(0,0,.399))
    sc.render.filepath=str(WORK/(name+'-back.png'))
    bpy.ops.render.render(write_still=True)

