"""Nocturne * Cerise furniture atelier. Original generated geometry / Y up in metres."""
from pathlib import Path
from math import pi, cos, sin, sqrt, exp, floor, hypot, tau
import json
import struct
import numpy as np
import bpy

import os
WORK = Path(os.environ["EBONY_STUDIO"]) / "leather"
EXPORT = Path(os.environ.get("EBONY_DEST", WORK.parent/"salon-output"))
WORK.mkdir(exist_ok=True, parents=True)
EXPORT.mkdir(exist_ok=True, parents=True)


def normal_texture():
    # The tile represents 25cm of leather. A synthetic network of grain creases is
    # broadened over a secondary, finer pitch. No albedo photographs or image inputs.
    path = WORK / "crushed-hide-normal.png"
    if not path.exists():
        s = 512
        n = np.random.default_rng(419)
        v,u = np.mgrid[:s,:s].astype(np.float32)/s

        def noise(fr):
            lattice = n.normal(size=(fr,fr)).astype(np.float32)
            x,y = u*fr, v*fr
            i,j = x.astype(int),y.astype(int)
            x,y=x-i,y-j
            x,y = x*x*(3-2*x),y*y*(3-2*y)
            return ((1-y)*((1-x)*lattice[j,i]+x*lattice[j,(i+1)%fr]) +
                    y*((1-x)*lattice[(j+1)%fr,i]+x*lattice[(j+1)%fr,(i+1)%fr]))

        def grain(f):
            du,dv=n.random((2,f,f))
            # domain warp before computing distance from crease
            x=u*f+noise(19)*.15+noise(93)*.06
            y=v*f+noise(24)*.19+noise(99)*.06
            i,j=np.floor(x).astype(int),np.floor(y).astype(int)
            a=np.ones_like(u)*25
            b=a
            for dy in (-1,0,1):
                for dx in (-1,0,1):
                    I,J=(i+dx)%f,(j+dy)%f
                    d=((x-(i+dx+du[J,I]))**2+(y-(j+dy+dv[J,I]))**2)
                    b=np.minimum(np.maximum(a,d),b)
                    a=np.minimum(a,d)
            return np.sqrt(np.maximum(0,np.sqrt(b)-np.sqrt(a)))

        h=grain(66)*.51+grain(125)*.26+noise(137)*.063+noise(22)*.064+noise(7)*.148
        dx,dy=(np.roll(h,1,i)-np.roll(h,-1,i) for i in [1,0])
        normal=np.stack((dx,dy,np.ones_like(dx)),axis=2)
        normal/=np.linalg.norm(normal,axis=2,keepdims=True)
        normal=normal*.5+.5
        rgba=np.concatenate((normal,np.ones_like(h)[...,None]),axis=-1)
        im=bpy.data.images.new("Scumbled leather",width=s,height=s,alpha=False,is_data=True)
        im.colorspace_settings.name='Non-Color'
        im.pixels.foreach_set(np.float32(rgba.ravel()))
        im.filepath_raw=str(path)
        im.file_format='PNG'
        im.save()
        bpy.data.images.remove(im)
    image=bpy.data.images.load(str(path))
    image.colorspace_settings.name='Non-Color'
    return image


def mat(name, roughness, metal=0., texture=None):
    material=bpy.data.materials.new(name)
    material.use_nodes=True
    material.use_backface_culling=True
    ns=material.node_tree.nodes
    lk=material.node_tree.links
    bs=ns.get("Principled BSDF")
    bs.inputs["Roughness"].default_value=roughness
    bs.inputs["Metallic"].default_value=metal
    bs.inputs['IOR'].default_value=1.46
    col=ns.new('ShaderNodeVertexColor')
    col.layer_name='Patina'
    lk.new(col.outputs['Color'],bs.inputs['Base Color'])
    if texture:
        t=ns.new("ShaderNodeTexImage")
        t.image=texture
        nm=ns.new('ShaderNodeNormalMap')
        nm.inputs['Strength'].default_value=.54
        lk.new(t.outputs['Color'],nm.inputs['Color'])
        lk.new(nm.outputs['Normal'],bs.inputs['Normal'])
    return material


def pigment(hexadecimal, exposure=1):
    return tuple((((i/255+.055)/1.055)**2.4 if i>10 else i/3294.6)*exposure for i in bytes.fromhex(hexadecimal))


def shade(x,c):
    return tuple(i*x for i in c)


def init_materials():
    grain=normal_texture()
    return [
        mat('Oxblood hide', .49, texture=grain),
        mat('Cordovan piping', .386),
        mat('Burnished brass', .28, .68),
        mat('Polished walnut feet', .32),
        mat('Waxed linen',.64),
    ]


class Sculpture:
    def __init__(self):
        self.P=[]
        self.uv=[]
        self.color=[]
        self.index=[]
        self.faces=[]

    def pt(self, p, col, u=0, v=0):
        i=len(self.P)
        # Godot +Z maps to Blender -Y
        self.P.append((p[0],-p[2],p[1]))
        self.uv.append((u*4.17,v*4.17))
        self.color.append((*col,1.))
        return i

    def face(self,mat,indices,flip=False):
        self.index.append(mat)
        self.faces.append(tuple(reversed(indices)) if flip else indices)

    def stitch(self,first,second,mat=0,close=False,flip=False):
        # Nominal winding d_column cross d_row
        count=len(first)
        for i in range(count if close else count-1):
            j=(i+1)%count
            self.face(mat,(first[i],first[j],second[j],second[i]),flip)

    def make(self,name,materials):
        mesh=bpy.data.meshes.new(name)
        mesh.from_pydata(self.P,[],self.faces)
        mesh.update()
        for m in materials:
            mesh.materials.append(m)
        mesh.polygons.foreach_set("use_smooth",np.ones(len(self.faces),dtype=bool))
        mesh.polygons.foreach_set("material_index",np.array(self.index,dtype=np.int32))
        uv=mesh.uv_layers.new(name='Leather')
        loopv=np.empty(len(mesh.loops),np.int32)
        mesh.loops.foreach_get('vertex_index',loopv)
        uvs=np.array(self.uv,dtype=np.float32)
        uv.data.foreach_set('uv',uvs[loopv].ravel())
        layer=mesh.color_attributes.new(name='Patina',type='BYTE_COLOR',domain='POINT')
        layer.data.foreach_set('color',np.float32(self.color).ravel())
        mesh.color_attributes.active_color=layer
        obj=bpy.data.objects.new(name,mesh)
        bpy.context.collection.objects.link(obj)
        return obj

    def rail(self, points, r, col, mat=1, close=False, n=7):
        points=np.asarray(points,dtype=float)
        up=np.array((0.,1.,0.))
        last=None
        count=len(points)
        for i,p in enumerate(points):
            back=points[(i-1)%count] if close or i>0 else points[0]
            front=points[(i+1)%count] if close or i<count-1 else points[-1]
            d=front-back
            d/=np.linalg.norm(d)
            if abs(d@up)>.96:up=np.array((0.,0.,1.))
            a=np.cross(up,d)
            a/=np.linalg.norm(a)
            up=np.cross(d,a)
            current=[self.pt(p+(cos(j*tau/n)*a+sin(j*tau/n)*up)*r,col) for j in range(n)]
            if last is None:
                first=current
            else:
                self.stitch(last,current,mat,True)
            last=current
        if close:self.stitch(last,first,mat,True)

    def stud(self,p,n,rad,col,mat=2,count=8,deep=.68):
        x,y,z=p
        X,Y,Z=n
        # Basis e0,e1 satisfy cross(e0,e1)=n
        if abs(Y)<.85:
            d=hypot(X,Z)
            e0=(Z/d,0,-X/d);e1=(-X*Y/d,d,-Z*Y/d)
        else:
            d=hypot(Y,Z)
            e0=(0,Z/d,-Y/d);e1=(-d,X*Y/d,X*Z/d)
        def point(i,r,h):
            ca=rad*r*cos(i*tau/count);sa=rad*r*sin(i*tau/count)
            return (x+ca*e0[0]+sa*e1[0]+h*X*rad,
                    y+ca*e0[1]+sa*e1[1]+h*Y*rad,
                    z+ca*e0[2]+sa*e1[2]+h*Z*rad)
        prev=None
        for R,H,T in [(1.,-.22,.37),(1.,.21,.85),(.8,deep*.89,1.)]:
            current=[self.pt(point(i,R,H),shade(T,col)) for i in range(count)]
            if prev:self.stitch(prev,current,mat,True)
            prev=current
        center=self.pt(point(0,0,deep),col)
        for i in range(count):
            self.face(mat,(prev[i],prev[(i+1)%count],center))


def export(name,builder):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s=Sculpture()
    builder(s)
    obj=s.make(name,init_materials())
    # Put the origin at the centre of the measured footprint, resting on carpet.
    p=np.array(s.P)
    o=(p.min(axis=0)+p.max(axis=0))/2
    o[2]=p[:,2].min()
    target=2.25 if name=='sofa' else 1.11
    p[:,0]=o[0]+(p[:,0]-o[0])*target/(p[:,0].max()-p[:,0].min())
    print(name,len(s.P),len(s.faces),'extent',p.max(axis=0)-p.min(axis=0))
    obj.data.vertices.foreach_set('co',np.float32(p-o).ravel())
    obj.data.update()
    bpy.ops.wm.save_as_mainfile(filepath=str(WORK/(name+'.blend')),compress=True)
    out=WORK/(name+'.glb')
    bpy.ops.export_scene.gltf(filepath=str(out),export_format="GLB",export_vertex_color='ACTIVE',
                               export_texcoords=True,export_normals=True,export_animations=False,
                               export_image_format='AUTO',export_extras=False)
    raw=out.read_bytes()
    doc=json.loads(raw[20:20+struct.unpack_from("<I",raw,12)[0]])
    tris=sum(doc['accessors'][pr['indices']]['count'] for pr in doc['meshes'][0]['primitives'])//3
    assert all('COLOR_0' in pr['attributes'] for pr in doc['meshes'][0]['primitives'])
    print(name,tris,'triangles',len(raw),'bytes')
    temp=EXPORT/(name+'.part')
    temp.write_bytes(raw)
    temp.replace(EXPORT/(name+'.glb'))
    return obj

