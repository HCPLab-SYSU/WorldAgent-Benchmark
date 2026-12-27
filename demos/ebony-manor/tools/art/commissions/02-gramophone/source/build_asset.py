"""Original Ebony Manor floor gramophone. Blender Python 4.5.3."""
import bpy, numpy as np, math, sys, struct, zlib, json
from mathutils import Vector
from math import sin, cos, pi, tau, sqrt
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]; OUT=ROOT/'delivery'; PRE=ROOT/'preview'; TEMP=ROOT/'scratch'
for dpath in (OUT,PRE,TEMP): dpath.mkdir(parents=True,exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
def png(name,linear):
    x=np.maximum(0,np.minimum(1,linear))
    x=np.where(x<.0031308,12.92*x,1.055*x**(1/2.4)-.055)
    a=np.round(x*255).astype('uint8')
    def chunk(kind,d): return struct.pack('!I',len(d))+kind+d+struct.pack('!I',zlib.crc32(kind+d))
    p=TEMP/(name+'.png'); h,w,_=a.shape
    p.write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('!IIBBBBB',w,h,8,2,0,0,0))+
                  chunk(b'IDAT',zlib.compress(b''.join(b'\x00'+row.tobytes() for row in a),7))+chunk(b'IEND',b''))
    im=bpy.data.images.load(str(p)); im.name=name; im.pack(); return im
def mt(name,c,rough=.35,metal=0,img=None):
    m=bpy.data.materials.new(name); m.diffuse_color=(*c,1); m.use_nodes=True
    n=m.node_tree.nodes; b=n.get('Principled BSDF'); b.inputs['Base Color'].default_value=(*c,1)
    b.inputs['Roughness'].default_value=rough; b.inputs['Metallic'].default_value=metal
    if img is not None:
        t=n.new('ShaderNodeTexImage'); t.image=img; m.node_tree.links.new(t.outputs['Color'],b.inputs['Base Color'])
    return m
N=1024
u,v=np.meshgrid(np.arange(N)/N,np.arange(N)/N)
bend=.01*np.sin(2*pi*(v*2+.1))+ .018*np.sin(2*pi*(v+.4))+.004*np.sin(2*pi*v*4+6*u)
grain=u+bend
growth=(.5+.5*np.sin(tau*(grain*28+.21*np.sin(tau*grain*7)+.35*np.sin(tau*grain*2))))**4
fine=(.5+.5*np.sin(tau*(grain*131+.15*np.sin(tau*v*8))))**5
fleck=np.sin(tau*(u*244+v*28))*np.sin(tau*v*79)
broad=(.5+.5*np.sin(tau*(u*5+.08*np.sin(tau*v*2))))**2
knots=np.zeros_like(u)
for x,y,rad in [(.21,.49,.14),(.73,.19,.08),(.86,.77,.06)]:
    du=u-x; dv=(v-y)*.32; d=np.sqrt(du*du+dv*dv)
    knots+=np.exp(-d*d/(rad*.58)**2)*(.5+.5*np.sin(tau*(d*54-du*14)))**4
g=np.clip(.64+.42*broad-.23*growth-.18*fine-.04*fleck-.24*knots,.18,1.13)
wood_img=png('Hand drawn walnut grain',g[:,:,None]*[.145,.060,.027])
black_img=png('Ebonized walnut grain',g[:,:,None]*[.039,.020,.011])
WOOD=mt('French polished walnut',(.13,.055,.023),.32,0,wood_img)
EBON=mt('Ebonized walnut moulding',(.038,.021,.012),.30,0,black_img)
BRASS=mt('Burnished golden brass',(.63,.36,.125),.30,.85)
BEAD=mt('Polished turned brass edges',(.79,.52,.224),.25,.88)
DARK=mt('Brown brass in engraved recess',(.22,.102,.034),.42,.78)
IRON=mt('Blued spring steel',(.036,.036,.042),.33,.74)
RUB=mt('Black record shellac',(.022,.019,.018),.27)
GROOVE=mt('Cut shellac groove',(.012,.010,.009),.33)
PAPER=mt('Oxblood paper centre label',(.19,.042,.037),.57)
LETTER=mt('Faded gilt ink',(.65,.43,.21),.48,.20)
CLOTH=mt('Deep maroon turntable felt',(.042,.010,.014),.89)
HORN=[]
brush=(.55+.45*sin(0.8)) + .15*np.sin(tau*(v*118+.04*np.sin(tau*u*37))) + .10*np.sin(tau*(v*9+u*3))+.08*np.sin(tau*(v*62-u*19))
pat=np.exp(-((v-.29)/.22)**2) * (.5+.5*np.sin(tau*(u*8+.22*np.sin(tau*v*5))))**3
for k,(color,rough) in enumerate([([.66,.39,.16],.33),([.52,.268,.09],.38),([.62,.32,.11],.31),([.43,.22,.065],.38)]):
    im=png('Horn hammer and turning '+str(k),np.clip(brush-.22*pat,.45,1.03)[:,:,None]*color)
    HORN.append(mt('Hammered horn %02d'%k,color,rough,.8,im))
def mesh(name,verts,faces,mat,smooth=False,uv=None):
    m=bpy.data.meshes.new(name); m.from_pydata(verts,[],faces); m.update()
    ob=bpy.data.objects.new(name,m); scene.collection.objects.link(ob); ob.data.materials.append(mat)
    for p in m.polygons: p.use_smooth=smooth
    if uv is not None:
        a=m.uv_layers.new()
        for l in m.loops: a.data[l.index].uv=uv[l.vertex_index]
    return ob
def faceuv(ob,axis='z',ofs=0):
    a=ob.data.uv_layers.active or ob.data.uv_layers.new()
    axis={'x':0,'y':1,'z':2}[axis]
    for p in ob.data.polygons:
        na=max(range(3),key=lambda i:abs(p.normal[i]))
        c=axis if axis!=na else (na+1)%3; d=3-na-c
        for j in p.loop_indices:
            v=ob.data.vertices[ob.data.loops[j].vertex_index].co
            a.data[j].uv=(v[d]*1.4+ofs,v[c]*1.25+.5)
def bevel(ob,width,seg=3):
    b=ob.modifiers.new('Eased joinery radius','BEVEL'); b.width=width; b.segments=seg
    b=ob.modifiers.new('Weighted face normals','WEIGHTED_NORMAL')
def box(name,loc,dim,mat,rad=.003,axis='z',ofs=.2):
    bpy.ops.mesh.primitive_cube_add(size=1,location=loc); ob=bpy.context.object; ob.name=name; ob.dimensions=dim
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True); ob.data.materials.append(mat)
    if mat in (WOOD,EBON): faceuv(ob,axis,ofs)
    if rad: bevel(ob,rad)
    return ob
def lathe(name,profile,origin,axis,mat,n=40,mat2=None):
    A=Vector(axis).normalized(); U=(Vector((0,1,0)) if abs(A.y)<.8 else Vector((1,0,0))).cross(A).normalized()
    V=A.cross(U); O=Vector(origin); vert=[]; faces=[]; uv=[]
    for z,r in profile:
        for i in range(n+1):
            a=tau*i/n; vert.append(O+z*A+r*(U*cos(a)+V*sin(a))); uv.append((i/n,z*1.25+.17))
    for j in range(len(profile)-1):
        for i in range(n):
            q=j*(n+1)+i
            if profile[j][1]==0: faces.append((q,q+n+2,q+n+1))
            elif profile[j+1][1]==0: faces.append((q,q+1,q+n+2))
            else: faces.append((q,q+1,q+n+2,q+n+1))
    return mesh(name,vert,faces,mat,True,uv)
def cyl(name,loc,axis,r,depth,mat,n=36,be=.001):
    return lathe(name,[(-depth/2,0),(-depth/2,r-be),(-depth/2+be,r),(depth/2-be,r),(depth/2,r-be),(depth/2,0)],loc,axis,mat,n)
def path(name,coords,r,mat,cyclic=False,res=2):
    c=bpy.data.curves.new(name,'CURVE'); c.dimensions='3D'; c.bevel_depth=r; c.bevel_resolution=min(1,res) if r<.0041 else min(4,res); c.resolution_u=12
    s=c.splines.new('POLY'); s.points.add(len(coords)-1)
    for o,p in zip(s.points,coords): o.co=(*p,1)
    s.use_cyclic_u=cyclic; c.use_fill_caps=True
    ob=bpy.data.objects.new(name,c); scene.collection.objects.link(ob); c.materials.append(mat); return ob
def rounded(w,h,r):
    a=[]
    for k,(x,y) in enumerate([(w/2-r,h/2-r),(-w/2+r,h/2-r),(-w/2+r,-h/2+r),(w/2-r,-h/2+r)]):
        for i in range(9):
            ang=k*pi/2+i*pi/16; a.append((x+r*cos(ang),y+r*sin(ang)))
    return a
def rounded_face(name,x,z,w,h,r,y,thickness,mat,ofs=.44):
    ring=rounded(w,h,r); n=len(ring)
    vert=[(a+x,y+b,c+z) for b in (-thickness/2,thickness/2) for a,c in ring]
    f=[tuple(range(n)),tuple(reversed(range(n,2*n)))]+[(i,i+n,(i+1)%n+n,(i+1)%n) for i in range(n)]
    ob=mesh(name,vert,f,mat); faceuv(ob,'z',ofs); bevel(ob,.002)
def stud(name,p,axis=(0,-1,0),radius=.004):
    cyl(name,p,axis,radius,.004,BEAD,20,.0007)
def diskline(name,center,radius,mat,thick,n=128):
    x,y,z=center; path(name,[(x+radius*cos(tau*i/n),y+radius*sin(tau*i/n),z) for i in range(n)],thick,mat,True,0)


# Jacobean Revival cabinet: matched front veneers, applied mouldings, bevels and inlay.
box('Cabinet carcase', (0,0,.656),(.558,.427,.500),WOOD,.012,'z',.22)
for z,w,d,h in [(.386,.564,.433,.033),(.412,.583,.445,.025),(.435,.568,.433,.019),(.860,.572,.442,.016),(.881,.598,.462,.029),(.909,.615,.478,.025),(.929,.604,.466,.018)]:
    box('Stepped cabinet cornice', (0,0,z),(w,d,h),EBON if z in (.435,.860) else WOOD,.006,'x',.34+z)
for y in [-.170,.170]:
    for x in [-.230,.230]:
        prof=[(0,0),(0,.037),(.007,.039),(.028,.038),(.045,.032),(.065,.029),(.081,.034),(.094,.034),(.101,.028),
              (.126,.019),(.155,.019),(.183,.024),(.207,.031),(.235,.033),(.258,.026),(.271,.028),(.279,.039),
              (.291,.040),(.299,.033),(.317,.032),(.335,.030),(.370,.037),(.392,.038),(.395,0)]
        lathe('Hand-turned walnut baluster',prof,(x,y,0),(0,0,1),WOOD,48)
        cyl('Brass sabot shoe',(x,y,.017),(0,0,1),.040,.027,BRASS,48,.003)
        cyl('Sabot bead',(x,y,.033),(0,0,1),.036,.007,BEAD,48)
        cyl('Turned neck moulding',(x,y,.291),(0,0,1),.041,.009,EBON)
for x in [-.23,.23]:
    box('Side stretcher', (x,0,.166),(.031,.340,.032),WOOD,.005,'y',.51)
box('Central cross stretcher',(0,0,.166),(.455,.032,.036),EBON,.005,'x')
for y in [-.172,.172]:
    box('Lower curved apron rail',(0,y,.352),(.420,.040,.065),WOOD,.008,'x')
    path('Apron half-round line',[(x/200-.195,y-.022,.330+.025*(1-cos(pi*(x/39-.5)))) for x in range(79)],.003,EBON)
for x in [-.146,.146]:
    rounded_face('Recessed front door frame',x,.607,.258,.329,.020,-.223,.024,EBON)
    rounded_face('Raised bookmatched walnut door',x,.608,.227,.299,.016,-.237,.011,WOOD,.28 if x<0 else .70)
    for w,h in [(.208,.280),(.197,.269)]:
        path('Walnut door double stringing',[(a+x,-.243,b+.607) for a,b in rounded(w,h,.013)],.0013,BEAD,True,2)
    # Art-nouveau husk inlay echoing the horn's petals; hand drawn curves, no text.
    for k in range(3):
        q=.031+k*.013
        for d in [-1,1]:
            pts=[(x + d*q*sin(pi*i/30)**1.16,-.244,.526+.099*i/30+k*.018) for i in range(31)]
            path('Engraved fine husk line',pts,.0009,BEAD)
    for z in [.493,.718]:
        hx=x+(-.121 if x<0 else .121)
        box('Brass leaf hinge',(hx,-.250,z),(.024,.009,.034),BRASS,.003)
        cyl('Hinge pin',(hx+(-.009 if x<0 else .009),-.256,z),(0,0,1),.0035,.045,BEAD,24)
        for zz in [-.009,.009]: stud('Hinge peened screw',(hx,-.255,z+zz),radius=.0025)
    px=x+(.065 if x<0 else -.065)
    cyl('Door rosette escutcheon',(px,-.245,.685),(0,-1,0),.013,.005,BRASS,40)
    cyl('Round cabinet button',(px,-.258,.685),(0,-1,0),.008,.022,BEAD,40,.003)
    box('Recessed lock slit',(px,-.248,.662),(.0038,.002,.011),DARK,.001)
box('Upper trim drawer', (0,-.226,.811),(.526,.025,.065),WOOD,.008,'x')
path('Drawer line',[(a,-.241,b+.811) for a,b in rounded(.503,.046,.012)],.0011,BEAD,True)
for x in [-.067,.067]:
    stud('Drawer pull roses',(x,-.249,.809),radius=.008)
path('Bail drawer pull',[(x,-.251-.013*sin(pi*i/28),.809-.018*sin(pi*i/28)) for i,x in enumerate(np.linspace(-.067,.067,29))],.0035,BRASS)
for x in [-.282,.282]:
    side=box('Side quartered veneer',(x,0,.632),(.013,.379,.396),WOOD,.004,'z',.56)
    path('Side panel bead',[(x*1.023,y,z+.632) for y,z in rounded(.351,.364,.018)],.003,EBON,True)
for z in [.51,.62,.74]:
    box('Rear cabinet joinery rail',(0,.216,z),(.523,.013,.020),EBON,.002,'x')
for x in [-.244,.244]:
    for z in [.50,.77]: stud('Rear rail screw',(x,.226,z),(0,1,0),.004)
# Platter, felt, record, top assembly.
VZ=(0,0,1); H=(0,-1,0)
box('Mechanism motorboard',(0,-.018,.944),(.550,.404,.016),EBON,.004,'x')
for x in [-.255,.255]:
    for y in [-.197,.173]: stud('Motorboard captive screw',(x,y,.953),VZ,.005)
cx,cy=-.043,-.040
cyl('Spindle thrust housing',(cx,cy,.952),VZ,.137,.016,DARK,90,.002)
lathe('Turntable decorated brass rim',[(.957,.145),(.959,.151),(.963,.151),(.966,.147),(.973,.148),(.976,.145),(.976,0)],(cx,cy,0),VZ,BRASS,128)
for z in [.959,.972]:
    diskline('Turntable machined ring',(cx,cy,z),.149,BEAD,.00135)
cyl('Maroon felt mat',(cx,cy,.977),VZ,.144,.004,CLOTH,128,.001)
cyl('Bevelled ten inch shellac disc',(cx,cy,.981),VZ,.1365,.004,RUB,128,.001)
for j in range(12):
    if j not in (4,10): diskline('Pressing spiral bands',(cx,cy,.98325),.053+j*.00625,GROOVE,.00032,96)
cyl('Printed centre paper',(cx,cy,.9832),VZ,.048,.0007,PAPER,96,.00015)
for rr in [.039,.044,.012,.016]:
    diskline('Gilt label hairlines',(cx,cy,.98365),rr,LETTER,.00037,96)
for j in range(20):
    angle=tau*j/20; x=cx+.033*cos(angle); y=cy+.033*sin(angle)
    path('Label miniature printer star',[(x-.0014,y,.98375),(x+.0014,y,.98375)],.00025,LETTER)
    path('Label miniature printer star',[(x,y-.0014,.98375),(x,y+.0014,.98375)],.00025,LETTER)
cyl('Bright steel spindle',(cx,cy,.987),VZ,.0048,.013,IRON,36,.001)
# Painted spring crank and suspended acoustic elbow.
cyl('Winding port side escutcheon',(.293,-.090,.735),(1,0,0),.024,.012,BRASS,48,.002)
for yy in [-.107,-.073]: stud('Side escutcheon fastening',(.301,yy,.735),(1,0,0),.003)
path('Z-bend winding shaft',[(.297,-.09,.735),(.329,-.09,.735),(.355,-.10,.749),(.358,-.156,.783),(.365,-.178,.796),(.407,-.178,.796)],.0072,IRON,False,5)
lathe('Winding turned ebonite handgrip',[(0,0),(0,.014),(.006,.016),(.015,.013),(.026,.014),(.045,.016),(.052,.013),(.053,0)],(.371,-.178,.796),(1,0,0),EBON,46)
cyl('Crank grip cap',(.426,-.178,.796),(1,0,0),.009,.005,BEAD,32)
def cubic(a,b,c,d,n):
    A,B,C,D=map(Vector,(a,b,c,d))
    return [A*(1-t)**3+3*B*t*(1-t)**2+3*C*t*t*(1-t)+D*t**3 for t in np.linspace(0,1,n)]
cyl('Tonearm base flange',(.176,.092,.955),VZ,.039,.020,BRASS,64,.003)
for k in range(3): stud('Tonearm bearing screw',(.176+.031*cos(k*tau/3),.092+.031*sin(k*tau/3),.967),VZ,.0033)
cyl('Tonearm pivot bearing',(.176,.092,.982),VZ,.025,.052,DARK,60,.002)
path('Return curve reproducer arm',cubic((.176,.092,.994),(.202,.084,1.102),(.140,-.108,1.139),(.056,-.092,1.024),49),.0155,BRASS,False,6)
cyl('Reproducer ring',(.058,-.092,1.023),(.16,-1,.16),.029,.019,BEAD,64,.002)
cyl('Mica diaphragm',(.060,-.103,1.024),(.16,-1,.16),.024,.007,DARK,64,.001)
cyl('Pressed diaphragm boss',(.060,-.108,1.025),(.16,-1,.16),.011,.007,BRASS,46,.002)
path('Needle assembly',[(.060,-.110,1.023),(.053,-.119,1.003),(.042,-.125,.984)],.0022,IRON,False,3)
# Horn's riser is carried by two bolted mounting feet behind the motorboard.
for x in [-.122,-.049]:
    box('Acoustic riser saddle foot',(x,.169,.955),(.057,.075,.018),DARK,.006)
    for y in [.142,.194]: stud('Horn saddle bolt',(x,y,.967),VZ,.006)
path('Cast support bow',cubic((-.122,.169,.971),(-.132,.173,1.102),(-.022,.207,1.151),(-.041,.223,1.290),45),.011,DARK,False,4)
path('Cast support bow',cubic((-.049,.169,.971),(-.035,.220,1.070),(-.074,.219,1.151),(-.069,.223,1.290),45),.011,DARK,False,4)
O=Vector((-.063,.219,1.260))
A=Vector((.13,-.88,.465)).normalized(); U=Vector((0,0,1)).cross(A).normalized(); V=A.cross(U)
arm=cubic((-.057,.142,.982),(-.027,.143,1.115),(-.110,.352,1.168),O,55)
path('S-curved flared acoustic riser',arm,.0245,BRASS,False,6)
for dz,r in [(.004,.035),(.017,.032),(.069,.028)]:
    cyl('Turned riser union',(-.057,.142,.980+dz),VZ,r,.012,BEAD,64,.002)
def hornPoint(t,theta,delta=0):
    s=.495*t
    rad=.026+.046*t+.164*t**2.95
    petal=(.0011*t+.008*t**2.1)*cos(12*theta)
    axisbend=V*(.016*sin(pi*t)*t)
    rimdepth=.012*t**7*(.55+.45*cos(12*theta))
    return O+A*(s+rimdepth)+axisbend+(U*cos(theta)+V*sin(theta))*float(rad+petal+delta)
nsec=12; ns=8; nt=48
for k in range(nsec):
    for inner in (False,True):
        vt=[]; uv=[]; faces=[]
        for j in range(nt+1):
            for i in range(ns+1):
                t=j/nt; ang=tau/nsec*(k-.5+i/ns)
                vt.append(hornPoint(t,ang,-.00165 if inner else 0))
                uv.append((i/ns,1-t))
        for j in range(nt):
            for i in range(ns):
                q=j*(ns+1)+i; qf=(q,q+1,q+ns+2,q+ns+1); faces.append(tuple(reversed(qf)) if inner else qf)
        mesh(('Inner ' if inner else 'Outer ')+'hammer formed petal %02d'%k,vt,faces,HORN[(1 if inner else 0)+(k%2)*2],True,uv)
    ang=tau/nsec*(k+.5)
    path('Folded radial seam %02d'%k,[hornPoint(t,ang,.0008) for t in np.linspace(.05,1,58)],.00145,BEAD)
    path('Inner chased ridge %02d'%k,[hornPoint(t,ang,-.00218) for t in np.linspace(.14,1,46)],.00085,DARK)
    for a in [-1,1]:
        for t in [.773,.835,.931]:
            p=hornPoint(t,ang+a*.015,.0011); normal=(U*cos(ang)+V*sin(ang)); stud('Petal rolled brass rivet',p,normal,.0021)
for t,r,m,d in [(1,.0038,BEAD,-.0008),(.979,.0023,DARK,-.00025),(.145,.0030,BRASS,.0002),(.066,.0022,BEAD,.0012)]:
    path('Rim rolled beading',[hornPoint(t,tau*i/240,d) for i in range(240)],r,m,True,4)
lathe('Cast screw horn coupler',[(-.021,0),(-.021,.034),(-.014,.034),(-.01,.030),(.012,.030),(.016,.033),(.024,.031),(.028,.028)],O,A,BEAD,72)
cyl('Horn dark interior throat',O-A*.003,A,.024,.008,DARK,72,.001)


# Weld the model into material groups for economical draw calls.
bpy.ops.object.select_all(action='SELECT')
bpy.context.view_layer.objects.active=next(o for o in scene.objects if o.type=='MESH')
bpy.ops.object.convert(target='MESH')
groups={}
for ob in tuple(scene.objects):
    if ob.type=='MESH': groups.setdefault(ob.material_slots[0].material.name,[]).append(ob)
for name,obs in groups.items():
    bpy.ops.object.select_all(action='DESELECT')
    for ob in obs: ob.select_set(True)
    bpy.context.view_layer.objects.active=obs[0]
    if len(obs)>1:bpy.ops.object.join()
    obs[0].name=name
bpy.ops.object.select_all(action='SELECT'); bpy.ops.object.transform_apply(location=True,rotation=True,scale=True)
root=bpy.data.objects.new('Gramophone_02',None);scene.collection.objects.link(root)
for ob in tuple(scene.objects):
    if ob.type=='MESH':ob.parent=root
bpy.ops.export_scene.gltf(filepath=str(OUT/'asset.glb'),export_format='GLB',export_yup=True,export_cameras=False,
                         export_lights=False,export_animations=False,export_draco_mesh_compression_enable=False)
sys.dont_write_bytecode=True
from clean_glb import clean_glb
removed=clean_glb(OUT/'asset.glb')
print('Discarded zero-area triangles:',removed,flush=True)
raw=(OUT/'asset.glb').read_bytes(); size,kind=struct.unpack_from('<II',raw,12)
gltf=json.loads(raw[20:20+size]); assert raw[:4]==b'glTF'
access=gltf['accessors']; prims=[p for m in gltf['meshes'] for p in m['primitives']]
mins=np.min([access[p['attributes']['POSITION']]['min'] for p in prims],axis=0)
maxs=np.max([access[p['attributes']['POSITION']]['max'] for p in prims],axis=0)
tris=sum(access[p['indices']]['count']//3 for p in prims); dims=maxs-mins
assert len(gltf['scenes'][0]['nodes'])==1
assert not any(k in gltf['nodes'][gltf['scenes'][0]['nodes'][0]] for k in ('scale','rotation','translation','matrix'))
assert abs(float(mins[1]))<1e-6 and dims[0]<=1.0401 and dims[2]<=.8701 and 1.48<=dims[1]<=1.78,(mins,maxs)
assert not gltf.get('animations') and not gltf.get('cameras') and not gltf.get('extensionsRequired')
assert all('uri' not in im and 'bufferView' in im for im in gltf.get('images',[]))
assert all('NORMAL' in p['attributes'] for p in prims)
asset_json=dict(slug='02-gramophone',bounds_min=np.round(mins,6).tolist(),bounds_max=np.round(maxs,6).tolist(),
                triangles=tris,materials=len(gltf['materials']),lights=[],credits='Dot 02 / original, no external material',
                limitations=['Static prop: no audio or movable assemblies.', 'No in-engine room assembly or Forward+ acceptance claimed.'],
                validation=dict(format='glTF 2.0 GLB',units='metres',up='+Y',front='+Z',texture_count=len(gltf.get('images',[])),
                                roundtrip='Blender GLB reimport + offline CPU previews'))
(OUT/'asset.json').write_text(json.dumps(asset_json,indent=2)+'\n',encoding='utf8')
print('VALIDATED',asset_json,flush=True)
if '--no-preview' in sys.argv: sys.exit(0)
# Studio setup is preview-only, created after reimport from final binary.
bpy.ops.wm.read_factory_settings(use_empty=True); scene=bpy.context.scene
bpy.ops.import_scene.gltf(filepath=str(OUT/'asset.glb'))
floor=mt('Preview studio matte',(.051,.039,.032),.72)
box('Preview floor',(0,0,-.026),(300,300,.051),floor,0)
def look(o,at): o.rotation_euler=(Vector(at)-o.location).to_track_quat('-Z','Y').to_euler()
def light(name,pos,target,power,color,size):
    d=bpy.data.lights.new(name,'AREA'); d.energy=power; d.color=color; d.shape='DISK'; d.size=size
    o=bpy.data.objects.new(name,d); scene.collection.objects.link(o); o.location=pos; look(o,target)
light('Warm window',(-2.0,-2.8,3.1),(0,0,.84),270,(1,.83,.64),2.4)
light('Soft side fill',(2.4,-.8,2.0),(0,0,.88),160,(.77,.85,1),2.1)
light('Rear rim',(.2,2.7,2.8),(0,0,.98),330,(1,.83,.58),1.85)
light('Top bounce',(-.23,.1,3.5),(0,0,1),70,(1,.94,.87),1.3)
scene.world=bpy.data.worlds.new('Preview ambient'); scene.world.use_nodes=True
scene.world.node_tree.nodes.get('Background').inputs['Color'].default_value=(.34,.36,.42,1)
scene.world.node_tree.nodes.get('Background').inputs['Strength'].default_value=.30
d=bpy.data.cameras.new('Preview camera'); cam=bpy.data.objects.new(d.name,d); scene.collection.objects.link(cam); scene.camera=cam
d.type='ORTHO'; d.clip_end=500
scene.render.engine='CYCLES'; scene.cycles.device='CPU'; scene.cycles.samples=16; scene.cycles.use_denoising=True
scene.render.threads_mode='FIXED'; scene.render.threads=3
scene.cycles.max_bounces=6; scene.cycles.diffuse_bounces=3; scene.cycles.glossy_bounces=3
scene.view_settings.view_transform='AgX'
for name,pos,at,scale,res in [
    ('01-front',(0,-3.6,1.32),(0,0,.85),1.91,(920,1200)),
    ('02-three-quarter',(2.34,-3.4,2.62),(0,0,.85),2.02,(1050,1200)),
    ('03-rear',(-2.2,3.0,1.90),(0,0,.84),1.93,(920,1200)),
    ('04-mechanism',(1.73,-2.5,2.0),(0,-.035,1.19),1.12,(1200,1000))]:
    cam.location=pos; look(cam,at); d.ortho_scale=scale
    scene.render.resolution_x,scene.render.resolution_y=res; scene.render.resolution_percentage=100
    scene.render.image_settings.file_format='PNG'; scene.render.filepath=str(PRE/(name+'.png'))
    bpy.ops.render.render(write_still=True)

