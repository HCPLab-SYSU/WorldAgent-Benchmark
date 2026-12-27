"""Godot-space sculpt helpers. Coordinates in metres. X right, Y up, Z to the room."""
from math import sin, cos, pi, tau, sqrt, atan2
from collections import defaultdict
from pathlib import Path
import bpy
import bmesh
import numpy as np
from mathutils import Vector

import os
TEMP = Path(os.environ["EBONY_STUDIO"])/'hearth'
OUT = Path(os.environ.get("EBONY_DEST",TEMP.parent/"salon-output"))
TEMP.mkdir(parents=True,exist_ok=True)
OUT.mkdir(parents=True,exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)

def rgb(s):
    c = np.array(list(bytes.fromhex(s)))/255.
    return tuple(np.where(c<=.04045,c/12.92,((c+.055)/1.055)**2.4))+(1.,)

def alabaster():
    """Fractal, disrupted veinlets written directly to texture pixels."""
    side=1024
    u,v=np.meshgrid(np.arange(side)/side,np.arange(side)/side)
    rng=np.random.default_rng(47299)
    def field(cells,x,y):
        grid=rng.standard_normal((cells,cells)).astype('f')
        X=x*cells; Y=y*cells
        x0=np.floor(X).astype(int)%cells
        y0=np.floor(Y).astype(int)%cells
        x1=(x0+1)%cells;y1=(y0+1)%cells
        a=X%1;b=Y%1
        a=a*a*(3-2*a);b=b*b*(3-2*b)
        return (grid[x0,y0]*(1-a)+grid[x1,y0]*a)*(1-b)+(grid[x0,y1]*(1-a)+grid[x1,y1]*a)*b
    def fb(x,y,n=5):
        return sum(field(5*2**j,x,y)*(.52**j)for j in range(n))
    n=fb(u,v,7)
    a=fb(u+.32,v+.22,7)
    val=fb(u+.014*n,v+.019*a,6)
    dark=np.exp(-(val/.074)**2)+.65*np.exp(-(val/.29)**2)
    stain=field(4,u,v)
    gold=fb(u-.027*a,v-.03*n,5)
    streaks=np.exp(-(gold/.049)**2)
    g=.015*rng.normal(size=val.shape)
    arr=np.ones((side,side,4),dtype='f')
    for i,col in enumerate([.822,.715,.547]):
        arr[:,:,i]=col*(1-.114*dark+.046*n+.055*stain+g+.115*streaks)
    img=bpy.data.images.new('Venato d’Avorio',width=side,height=side,alpha=False)
    img.pixels.foreach_set(np.clip(arr,0,1).ravel())
    img.filepath_raw=str(TEMP/'venato.png')
    img.file_format='PNG'
    img.save()
    return bpy.data.images.load(img.filepath_raw)

mats={}
def mat(key,tone,rough=.43,metal=0,emit=0,texture=None):
    m=bpy.data.materials.new('Mantel · '+key);m.use_nodes=True
    tree=m.node_tree
    p=tree.nodes.get('Principled BSDF')
    p.inputs['Base Color'].default_value=rgb(tone)
    p.inputs['Roughness'].default_value=rough
    p.inputs['Metallic'].default_value=metal
    if emit:
        p.inputs['Emission Color'].default_value=rgb(tone)
        p.inputs['Emission Strength'].default_value=emit
    if texture:
        n=tree.nodes.new('ShaderNodeTexImage');n.image=texture
        tree.links.new(n.outputs['Color'],p.inputs['Base Color'])
    mats[key]=m

mat('marble','efdfc6',.37,texture=alabaster())
mat('cornice','ecdabf',.32)
mat('honey','c4a07d',.42)
mat('onyx','223132',.28,.16)
mat('agate','152324',.29,.18)
mat('coal','1b1617',.88)
mat('carbon','2e2420',.96)
mat('cinders','7e4333',.9)
mat('smoulder','992709',.8,0,.43)
mat('metal','292324',.47,.57)
mat('black','0b080a',.92)
mat('bronze','ab652a',.37,.64)
mat('gold','e7ae5b',.285,.73)
mat('ash','645347',.92)
mat('oak','472620',.89)
mat('coals','cb3008',.86,0,.82)
mat('crack','ff6b09',.62,0,2.5)
mat('wax','ffefc8',.63)
mat('flame','ffb85a',.37,0,4.5)
mat('ivory','f9edce',.39)
mat('carmine','6b1d1d',.43)
mat('darkred','361819',.7)

batches=defaultdict(lambda:([],[]))
def submit(m,vs,fs,bevel=0):
    points,faces=batches[(m,bevel)]
    n=len(points)
    points.extend((float(x),float(-z),float(y)) for x,y,z in vs)
    faces.extend([j+n for j in face] for face in fs)

def poly(m,path,z,depth,bevel=0):
    n=len(path)
    pos=[(x,y,z+d) for d in [-depth/2,depth/2] for x,y in path]
    faces=[list(range(n)),list(range(n,n*2))[::-1]]
    faces.extend((i,(i+1)%n,(i+1)%n+n,i+n) for i in range(n))
    submit(m,pos,faces,bevel)

def box(m,x,y,z,w,h,d,b=0,angle=0):
    path=[(x+u*cos(angle)-v*sin(angle),y+v*cos(angle)+u*sin(angle))for u,v in[(-w/2,-h/2),(w/2,-h/2),(w/2,h/2),(-w/2,h/2)]]
    poly(m,path,z,d,b)

def sweep(m,rows,closed=True,caps=True,bevel=0):
    n=len(rows[0])
    k=len(rows)
    a=[]
    for j in range(k-1):
        for i in range(n if closed else n-1):
            ii=(i+1)%n;off=j*n
            a.append((off+i,off+ii,off+ii+n,off+i+n))
    if caps and closed:
        a.extend([list(reversed(range(n))),list(range(n*(k-1),n*k))])
    submit(m,[p for row in rows for p in row],a,bevel)

def turn(m,p,profile,n=20,axis='y',flute=0):
    x,y,z=p;rows=[]
    for elev,r in profile:
        pts=[]
        for i in range(n):
            t=i*tau/n
            radius=r*(1+flute*cos(t*12))
            a,b=cos(t)*radius,sin(t)*radius
            if axis=='y':pts.append((x+a,y+elev,z+b))
            elif axis=='z':pts.append((x+a,y+b,z+elev))
            else:pts.append((x+elev,y+a,z+b))
        rows.append(pts)
    sweep(m,rows)

def oval(m,p,rx,ry,rz,n=12,h=7):
    x,y,z=p
    sweep(m,[[(x+rx*cos(a)*cos(i*tau/n),y+ry*sin(a),z+rz*cos(a)*sin(i*tau/n))for i in range(n)] for a in np.linspace(-1.565,1.565,h)])

def tube(m,path,r=.006,n=7):
    pts=[Vector(p) for p in path]
    rows=[];normal=Vector((0,0,1))
    for i,p in enumerate(pts):
        t=(pts[min(len(pts)-1,i+1)]-pts[max(0,i-1)]).normalized()
        if abs(t.dot(normal))>.98:normal=Vector((0,1,0)) if abs(t.y)<.9 else Vector((1,0,0))
        u=t.cross(normal).normalized();normal=u.cross(t)
        width=r[i] if isinstance(r,(list,tuple,np.ndarray))else r
        rows.append([p+width*(u*sin(j*tau/n)+normal*cos(j*tau/n))for j in range(n)])
    sweep(m,rows)

def bez(m,ps,r=.006,samples=18,n=7):
    ps=[np.array(p)for p in ps]
    def at(t):
        q=ps[:]
        while len(q)>1:
            q=[a*(1.-t)+b*t for a,b in zip(q,q[1:])]
        return q[0]
    tube(m,[at(t) for t in np.linspace(0,1,samples)],r,n)

def ring(m,p,r,width=.005,n=32,axis='z'):
    x,y,z=p
    points=[(x+r*cos(a),y+r*sin(a),z) if axis=='z' else (x+r*cos(a),y,z+r*sin(a)) for a in np.linspace(0,tau,n+1)]
    tube(m,points,width,7)

def build():
    perMaterial=defaultdict(list)
    for (key,amount),(ps,fs) in batches.items():
        if not fs:continue
        raw=bpy.data.meshes.new('raw')
        raw.from_pydata(ps,[],fs)
        bm=bmesh.new()
        bm.from_mesh(raw);bpy.data.meshes.remove(raw)
        bmesh.ops.recalc_face_normals(bm,faces=list(bm.faces))
        if amount>0:
            bmesh.ops.bevel(bm,geom=list(bm.edges),offset=amount,segments=2,affect='EDGES',clamp_overlap=True)
        bm.normal_update()
        bm.verts.index_update();bm.faces.index_update()
        # UVs follow each stone slab, correcting for world scale.
        for f in bm.faces:f.smooth=True
        for e in bm.edges:e.smooth=e.calc_face_angle(0.)<.79
        me=bpy.data.meshes.new(key)
        bm.to_mesh(me);bm.free();me.update()
        mat=mats[key];me.materials.append(mat)
        if key=='marble':
            uv=me.uv_layers.new(name='Veins')
            for f in me.polygons:
                axis=max(range(3),key=lambda i:abs(f.normal[i]))
                for i in f.loop_indices:
                    v=me.vertices[me.loops[i].vertex_index].co
                    if axis==0:x,y=-v.y,v.z
                    elif axis==1:x,y=v.x,v.z
                    else:x,y=v.x,v.y
                    uv.data[i].uv=(.65*x+.24*y,.76*y-.16*x)
        obj=bpy.data.objects.new(key,me)
        bpy.context.collection.objects.link(obj)
        perMaterial[key].append(obj)
    for key,objects in perMaterial.items():
        bpy.ops.object.select_all(action='DESELECT')
        for o in objects:o.select_set(True)
        o=objects[0];bpy.context.view_layer.objects.active=o
        if len(objects)>1:bpy.ops.object.join()
        o.name='Hearth · '+key
    bpy.ops.object.select_all(action='SELECT')
    active=bpy.context.view_layer.objects.active
    bpy.ops.object.join()
    active.name='Winter Library | Ivory and onyx chimneypiece'
    bpy.context.view_layer.update()
    print('Blender dims',tuple(active.dimensions))
    print('triangles',sum(len(f.vertices)-2 for f in active.data.polygons))
    bpy.ops.export_scene.gltf(filepath=str(TEMP/'hearth.glb'),export_format='GLB',use_selection=True,
        export_cameras=False,export_lights=False,export_yup=True,export_image_format='AUTO',export_texcoords=True)

