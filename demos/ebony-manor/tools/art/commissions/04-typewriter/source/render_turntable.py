"""Render the shipped GLB in local neutral product-lighting, using 2 CPU threads."""
import bpy,math,sys
from mathutils import Vector
from pathlib import Path
P=Path(__file__).resolve().parents[1]
bpy.ops.wm.read_factory_settings(use_empty=True)
S=bpy.context.scene
bpy.ops.import_scene.gltf(filepath=str(P/'delivery'/'asset.glb'))
S.render.engine='CYCLES'
S.cycles.device='CPU'; S.cycles.samples=20
S.cycles.use_denoising=True
S.render.threads_mode='FIXED'; S.render.threads=2
S.render.resolution_x=1000; S.render.resolution_y=800; S.render.resolution_percentage=100
S.render.image_settings.file_format='PNG'
S.world=bpy.data.worlds.new('Warm neutral studio');S.world.use_nodes=True
S.world.node_tree.nodes['Background'].inputs[0].default_value=(.33,.33,.33,1)
S.world.node_tree.nodes['Background'].inputs[1].default_value=.39
S.view_settings.view_transform='AgX'
def aim(o,t):o.rotation_euler=(Vector(t)-o.location).to_track_quat('-Z','Y').to_euler()
def panel(n,at,power,s,col,target):
    a=bpy.data.lights.new(n,'AREA');a.energy=power;a.shape='DISK';a.size=s;a.color=col
    l=bpy.data.objects.new(n,a);S.collection.objects.link(l);l.location=at;aim(l,target)
panel('Large north window',(-.59,-.51,.89),33,.72,(.83,.91,1),(0,0,.12))
panel('Warm close bounce',(.70,-.06,.56),26,.58,(1,.81,.63),(0,0,.13))
panel('Back separator',(.23,.47,.74),38,.57,(1,.9,.74),(0,0,.15))
panel('Broad quiet ambient',(-.43,.48,.14),9,.54,(.69,.81,1),(0,0,.10))
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,-.0005))
floor=bpy.context.object
m=bpy.data.materials.new('Matte olive umber studio ground (not exported)');m.use_nodes=True
bs=m.node_tree.nodes.get('Principled BSDF')
bs.inputs['Base Color'].default_value=(.081,.065,.051,1)
bs.inputs['Roughness'].default_value=.84
floor.data.materials.append(m)
ca=bpy.data.cameras.new('Turntable');o=bpy.data.objects.new('Turntable',ca);S.collection.objects.link(o);S.camera=o
ca.type='ORTHO'
for name,pos,look,sc in [
    ('01-front',(0,-1.03,.55),(0,0,.158),.742),
    ('02-three-quarter',(.70,-.80,.76),(0,0,.151),.795),
    ('03-rear',(-.67,.89,.57),(0,0,.166),.758),
    ('04-keywork-detail',(-.23,-.60,.77),(0,.009,.186),.482)]:
    if len(sys.argv)>1 and name not in sys.argv[1:]: continue
    ca.ortho_scale=sc;o.location=pos;aim(o,look)
    S.render.filepath=str(P/'preview'/(name+'.png'))
    bpy.ops.render.render(write_still=True)
