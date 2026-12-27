"""Metric, bevelled architectural joinery built offline with Blender. Y-up design space."""
from pathlib import Path
import bpy, bmesh, math, random
from math import sin,cos,pi
from mathutils import Vector,Matrix
from collections import defaultdict
from paths import CACHE as TMP, OUTPUT as DEST
section='FIXED'
def batch(name):
    global section
    section=name
R=random.Random(5348)
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.context.scene.render.image_settings.quality=97
class Finish:
    def __init__(self,name,rgb,rough=.64,metal=0,ref=None,texscale=1.0,emit=0,normal=1):
        self.scale=texscale
        self.color=rgb
        self.mat=m=bpy.data.materials.new(name)
        m.use_nodes=True
        nt=m.node_tree
        p=nt.nodes.get('Principled BSDF')
        base=tuple(((int(rgb[i:i+2],16)/255+.055)/1.055)**2.4 for i in [0,2,4])+(1,)
        p.inputs['Base Color'].default_value=base
        p.inputs['Metallic'].default_value=metal
        p.inputs['Roughness'].default_value=rough
        if emit:
            p.inputs['Emission Color'].default_value=base
            p.inputs['Emission Strength'].default_value=emit
        if ref:
            def load(suffix):
                path=TMP/'polyhaven'/(ref+'_'+suffix+'.jpg') if ref!='rug' else TMP/'carpet1.jpg'
                t=nt.nodes.new('ShaderNodeTexImage')
                t.image=bpy.data.images.load(str(path),check_existing=True)
                if suffix!='Diffuse':t.image.colorspace_settings.name='Non-Color'
                return t.outputs['Color']
            tex=load('Diffuse')
            if rgb!='ffffff':
                tint=nt.nodes.new("ShaderNodeMixRGB")
                tint.blend_type="MULTIPLY"
                tint.inputs[0].default_value=1.
                tint.inputs[2].default_value=base
                nt.links.new(tex,tint.inputs[1]);tex=tint.outputs[0]
            nt.links.new(tex,p.inputs['Base Color'])
            if ref!='rug':
                n=nt.nodes.new('ShaderNodeNormalMap')
                n.inputs['Strength'].default_value=normal
                nt.links.new(load('nor_gl'),n.inputs['Color'])
                nt.links.new(n.outputs[0],p.inputs['Normal'])
class Part:
    def __init__(self):
        self.vertices=[]; self.uv=[];self.polys=[]; self.smooth=[]
    def add(self,v,faces,uv,soft):
        n=len(self.vertices)
        self.vertices.extend(v);self.polys.extend([[i+n for i in f]for f in faces]);self.smooth.extend([soft]*len(faces));self.uv.extend(uv)
parts=defaultdict(Part)
axes=[Matrix.Identity(4)]
def world(v):return axes[-1]@Vector(v)
from contextlib import contextmanager
@contextmanager
def at(x=0,y=0,z=0,yaw=0,pitch=0,roll=0):
    axes.append(axes[-1]@Matrix.Translation((x,y,z))@Matrix.Rotation(yaw,4,'Y')@Matrix.Rotation(pitch,4,'X')@Matrix.Rotation(roll,4,'Z'))
    try:yield
    finally:axes.pop()
def write(v,faces,mat,bevel=0,smooth=False,uv=None):
    if uv is None:
        uv=[]
        for f in faces:
            normal=(Vector(v[f[1]])-Vector(v[f[0]])).cross(Vector(v[f[2]])-Vector(v[f[0]]))
            axis=max((0,1,2),key=lambda x:abs(normal[x]))
            i,j=[(2,1),(0,2),(0,1)][axis]
            for k in f:uv.append((v[k][i]/mat.scale,v[k][j]/mat.scale))
    coords=[]
    for q in v:
        x,y,z=world(q);coords.append((x,-z,y))
    parts[section,mat,bevel].add(coords,faces,uv,smooth)
def piece(x,y,z,w,h,d,c,bevel=.003):
    if min(w,h,d)<.00005:return
    pts=[(x+w*i/2,y+h*j/2,z+d*k/2)for i in [-1,1]for j in [-1,1]for k in [-1,1]]
    inds=[[0,1,3,2],[4,6,7,5],[0,4,5,1],[2,3,7,6],[0,2,6,4],[1,5,7,3]]
    write(pts,inds,c,bevel if min(w,h,d)>.006 else 0)
def lathe(x,y,z,profile,c,n=28):
    pts=[];faces=[]
    for k,(h,r) in enumerate(profile):
        for i in range(n):
            a=i*math.tau/n
            pts.append((x+r*sin(a),y+h,z+r*cos(a)))
            if k:
                j=k*n+i;q=k*n+(i+1)%n
                faces.append([j-n,q-n,q,j])
    write(pts,faces,c,0,True)
def bead(x,y,z,r,mat,dy=1):
    lathe(x,y,z,[(dy*r*sin(pi*(i/10-.5)),r*cos(pi*(i/10-.5))) for i in range(11)],mat,16)
def tube(points,r,mat,n=8,closed=False):
    pts=list(map(Vector,points))
    v=[];faces=[]
    for i,p in enumerate(pts):
        d=(pts[(i+1)%len(pts) if closed else min(len(pts)-1,i+1)]-pts[i-1 if closed else max(0,i-1)]).normalized()
        u=d.orthogonal().normalized() if i==0 else v2.cross(d).normalized()
        v2=d.cross(u).normalized()
        for j in range(n):
            a=j*math.tau/n
            v.append(tuple(p+r*(u*cos(a)+v2*sin(a))))
            if i>0 or closed:
                k=i*n+j;q=i*n+(j+1)%n
                faces.append([(k-n)%(len(pts)*n),(q-n)%(len(pts)*n),q,k])
    write(v,faces,mat,0,True)
def loop(x,y,z,w,h,r,c):
    tube([(x+w*cos(a*math.tau/40),y+h*sin(a*math.tau/40),z) for a in range(40)],r,c,8,True)
def output(name):
    for (tag,mat,bevel),spec in parts.items():
        me=bpy.data.meshes.new(mat.mat.name)
        me.from_pydata(spec.vertices,[],spec.polys)
        me.update()
        me.materials.append(mat.mat)
        uv=me.uv_layers.new(name='UVMap')
        uv.data.foreach_set('uv',[a for pair in spec.uv for a in pair])
        for p,f in zip(me.polygons,spec.smooth):p.use_smooth=f
        ob=bpy.data.objects.new(tag+'_'+mat.mat.name,me)
        bpy.context.collection.objects.link(ob)
        if bevel:
            b=ob.modifiers.new('Moulding','BEVEL')
            b.width=bevel;b.segments=2 if bevel>.004 else 1;b.harden_normals=True
            b.limit_method='ANGLE';b.use_clamp_overlap=False
            ob.modifiers.new('Weighted','WEIGHTED_NORMAL')
    print('drawing',name,len(parts),'batches')
    bpy.ops.export_scene.gltf(filepath=str(DEST/(name+'.glb')),export_format='GLB',export_apply=True,
        export_image_format='AUTO',export_animations=False,export_skins=False,export_yup=True,export_tangents=True)

