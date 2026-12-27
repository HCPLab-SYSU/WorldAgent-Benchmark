"""Costume fittings for optical review. Body, collar and separate head are joined in Blender.
These are still maquettes, not the game's animation rigs. Measurements are against adult
shoulders, not the (different) AABBs of coats and hand-held accessories.
"""
import os,sys,math
from pathlib import Path
from accessories import props
from fitting import alter
import bpy,bmesh, numpy as np
from mathutils import Matrix,Vector
from paths import CACHE as TMP
FITTING=TMP/"fitting"
FITTING.mkdir(parents=True,exist_ok=True)
# cut height, median x, y of tip of nose, height of nose, scale
COATS={
 'man-in-trench-coat': (1.632,0,-.151,1.753,1.066),
 'butler-character': (1.612,.132,.043,1.751,1.069),
 'woman-in-evening-gown': (1.618,-.003,-.141,1.722,1.07),
 'old-man-in-suit': (1.612,-.002,-.145,1.72,1.1),
 'man-in-waistcoat':(1.627,0,-.153,1.739,1.083)
}
MUSE=[
 ('man-in-trench-coat','Business_Male_01'),('man-in-trench-coat','Business_Male_02'),
 ('woman-in-evening-gown','Female_Adult_07'),('woman-in-evening-gown','Female_Adult_11'),
 ('old-man-in-suit','Male_Adult_03'),('butler-character','Male_Adult_03'),
 ('woman-in-evening-gown','Business_Female_01'),('man-in-trench-coat','Male_Adult_05'),
 ('old-man-in-suit','Male_Adult_07'),('butler-character','Male_Adult_07')]
def unique_material(name):
    m=bpy.data.materials.new(name)
    m.use_nodes=True
    m.use_backface_culling=True
    return m

def painted(mat,filename,alpha):
    mat.use_nodes=True
    mat.use_backface_culling=not alpha
    t=mat.node_tree
    node=next(x for x in t.nodes if x.type=='BSDF_PRINCIPLED')
    for l in list(t.links):
        if l.to_node==node:t.links.remove(l)
    node.inputs["Metallic"].default_value=0.
    node.inputs["Specular IOR Level"].default_value=.32
    node.inputs["Roughness"].default_value=.60 if not alpha else .82
    tex=t.nodes.new('ShaderNodeTexImage')
    img=bpy.data.images.load(str(filename))
    print("Image Load",*img.size)
    img.file_format='PNG' if alpha else 'JPEG'
    img.filepath_raw=str(FITTING.parent/(filename.stem+('.png' if alpha else '.jpg')))
    img.save()
    img.reload()
    tex.image=img
    t.links.new(tex.outputs['Color'],node.inputs['Base Color'])
    if alpha:
        t.links.new(tex.outputs['Alpha'],node.inputs['Alpha'])
        mat.surface_render_method='DITHERED'

def detach(o):
    m=o.matrix_world.copy()
    o.parent=None
    o.modifiers.clear()
    if o.data.shape_keys:
        # Bake restrained expressions into the review poses, retaining the source UV
        # layout, eyelid contours, direction of gaze and original sculpted mouth.
        keys=o.data.shape_keys.key_blocks
        blend={
            'm005': {1:.38,2:.26,4:.26,8:.25,7:.2,11:.155,12:.155,15:.19,14:.19,19:.25,20:.28,44:.105,45:.065},
            'f007': {3:.18,5:.30,4:.12,7:.07,14:.28,15:.28,17:.15,18:.15,25:.07,19:.15,20:.12,44:.064},
            'm004': {1:.18,2:.16,11:.22,12:.2,19:.21,20:.23,44:.17,45:.19},
        }.get(o.name[:4],{})
        for k in keys:
            if k.name.startswith('AK_'):k.value=blend.get(int(k.name.split('_')[1]),0.)
        chosen=o.shape_key_add(name='Study expression',from_mix=True)
        edited=[p.co.copy() for p in chosen.data]
        o.shape_key_clear()
        for vertex,position in zip(o.data.vertices,edited):vertex.co=position
    else:
        o.shape_key_clear()
    o.matrix_world=Matrix.Identity(4)
    o.data.transform(m)
    o.vertex_groups.clear()
    o.animation_data_clear()
    return o

def bisect(o,z,cap=True):
    bm=bmesh.new()
    bm.from_mesh(o.data)
    r=bmesh.ops.bisect_plane(bm,geom=bm.verts[:]+bm.edges[:]+bm.faces[:],dist=.000002,
                plane_co=(0,0,z),plane_no=(0,0,1),clear_outer=cap,clear_inner=not cap)
    if cap:
        edges=[g for g in r['geom_cut'] if isinstance(g,bmesh.types.BMEdge) and g.is_valid and g.is_boundary]
        if edges:bmesh.ops.holes_fill(bm,edges=edges,sides=0)
    bm.normal_update()
    bm.to_mesh(o.data)
    bm.free()
    o.data.update()

def head_mesh(avatar,coat,yaw,tilt,scale):
    path=TMP/'rocket'/avatar
    bpy.ops.import_scene.fbx(filepath=str(next(path.glob('*.fbx'))),use_image_search=False)
    orig=next(o for o in bpy.context.selected_objects if o.type=='MESH')
    head=detach(orig)
    head.name='Portrait'
    for m in head.data.materials:
        if m.name.endswith('_head'):painted(m,next(path.glob('*_head_color.tga')),False)
        if m.name.endswith('_opacity'):painted(m,next(path.glob('*_opacity_color.tga')),True)
    bm=bmesh.new()
    bm.from_mesh(head.data)
    bmesh.ops.delete(bm,geom=[p for p in bm.faces if head.data.materials[p.material_index].name.endswith('_body')],context='FACES')
    bm.normal_update();bm.to_mesh(head.data);bm.free()
    cut,x,tip,h,ss=COATS[coat]
    nose=min([v.co for v in head.data.vertices if v.co.z>1.50 and abs(v.co.x)<.019],key=lambda v:v.y).copy()
    print('nose',coat,avatar,nose)
    angle=Matrix.Rotation(math.radians(yaw),4,'Z') @ Matrix.Rotation(math.radians(tilt),4,'X')
    pivot=Vector((0,nose.y+.112,nose.z-.071))
    dest=Vector((x,tip,h))+(pivot-nose)*ss*scale
    head.data.transform(Matrix.Translation(dest) @ angle @ Matrix.Scale(ss*scale,4) @ Matrix.Translation(-pivot))
    # Trim the bottom ring just beneath the existing collar.
    bisect(head,cut-.043,False)
    for vert in head.data.vertices:
        p=vert.co
        a=max(0,min(1,(cut+.03-p.z)/.068))
        p.x+=(x-p.x)*.18*a
        p.y+=(tip+.124-p.y)*.16*a
    for poly in head.data.polygons:poly.use_smooth=True
    # Smooth the cheek and nose silhouettes without losing the original UV islands.
    sub=head.modifiers.new("Fine contour",'SUBSURF')
    sub.levels=1
    bpy.context.view_layer.objects.active=head
    bpy.ops.object.modifier_apply(modifier=sub.name)
    return head

def make(index,out,yaw=-7,tilt=0,scale=1.):
    coat,avatar=MUSE[index]
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=str(TMP/'candidates'/(coat+'.glb')))
    body=detach(next(o for o in bpy.context.selected_objects if o.type=='MESH'))
    body.name='Tailoring'
    bottom=min(v.co.z for v in body.data.vertices)
    body.data.transform(Matrix.Translation((0,0,-bottom)))
    bisect(body,COATS[coat][0])
    face=head_mesh(avatar,coat,yaw,tilt,scale)
    bpy.ops.object.select_all(action='DESELECT')
    props(body,index)
    alter(body,face,index)
    for m in bpy.context.scene.objects:
        if m.type=='MESH':m.select_set(True)
    bpy.context.view_layer.objects.active=body
    bpy.ops.export_scene.gltf(filepath=str(out),export_format='GLB',use_selection=True,export_animations=False,export_skins=False,export_yup=True,export_image_format='AUTO',export_extras=False)
if __name__=='__main__':
    for i in map(int,sys.argv[1:] or range(len(MUSE))):
        make(i,FITTING/('%02d.glb'%i),{0:8,7:-9,2:-5,5:12}.get(i,0),{0:2,2:2,5:5,7:2}.get(i,0))

