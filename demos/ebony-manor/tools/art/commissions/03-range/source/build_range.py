# coding: utf-8
"""Ebony Manor · Kitchen range · Original procedural workshop source (Blender bpy 4.5.x).
Blender space: metres, -Y front / +Z up. Export: GLTF +Z front / +Y up.
"""
from pathlib import Path
import bpy, math, random, numpy as np, struct, zlib, json, sys
from mathutils import Vector
from math import sin,cos,pi
ROOT=Path(__file__).resolve().parent.parent
for name in ('scratch','delivery','preview'): (ROOT/name).mkdir(exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
rng=random.Random(221219)
bpy.context.scene.render.threads_mode='FIXED'
bpy.context.scene.render.threads=2

def png(path,im):
    h,w,ch=im.shape
    def chunk(t,d):
        return struct.pack('>I',len(d))+t+d+struct.pack('>I',zlib.crc32(t+d)&0xffffffff)
    payload=b''.join(b'\x00'+r.tobytes() for r in im)
    path.write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>2I5B',w,h,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(payload,6))+chunk(b'IEND',b''))
N=1024
def noise_grid(res,seed):
    rng=np.random.default_rng(seed); arr=rng.random((res,res),dtype=np.float32)
    v=np.arange(N,dtype=np.float32)*res/N
    a=np.floor(v).astype(int); b=(a+1)%res; f=v-a; f=f*f*(3-2*f)
    j=(1-f)*arr[:,a]+f*arr[:,b]
    return (1-f[:,None])*j[a,:]+f[:,None]*j[b,:]-.5
noise=[noise_grid(k,k+917) for k in (5,13,35,91,179,432)]
B,C,D,E,F,G=noise
colmaps={
 'Midnight_Blue_Cast_Iron':((47,53,57),.68,.46,.69,1.0),
 'Cured_Cast_Iron_Hotplate':((45,44,41),.64,.58,.69,1.15),
 'Drawn_Copper_Rail':((170,100,67),.49,.94,.75,.58),
 'Hand_Planished_Copper':((185,114,75),.40,.92,1.0,.66),
 'Tinned_Pan_Interior':((151,146,130),.48,.88,.76,.61),
 'Oxidised_Copper_Mounts':((107,78,54),.55,.89,.9,.77),
 'Ebonised_Beech':((48,36,29),.59,.02,.54,.6),
 'Coal_Clinker':((46,37,32),.83,.05,1.52,1.7),
 'Biscuit_Enamel_Dial':((219,196,152),.45,.06,.58,.4),
}
def maps(name, vals):
    rgb,rough,metal,amp,dent=vals
    life=1+amp*(.18*B+.12*C+.21*D+.14*E+.10*F+.09*G)
    roughness=rough+.18*B+.14*D+.11*F+.09*G
    height=(.8*D+.6*E+.5*F+.9*G)*dent
    if 'Copper' in name:
        # Offset infrequent planishing marks; smoothly shaded shallow oval dents.
        j=np.arange(N,dtype=np.float32); u,v=np.meshgrid(j,j)
        hammer=np.zeros((N,N),np.float32)
        r=np.random.default_rng(355)
        for n in range(260):
            x,y=r.uniform(0,N,2); rad=r.uniform(6,20); sx=np.minimum(abs(u-x),N-abs(u-x))/rad; sy=np.minimum(abs(v-y),N-abs(v-y))/(1.5*rad)
            # Entire computation stays deterministic with periodic texture borders.
            q=np.maximum(1-sx*sx-sy*sy,0)
            hammer+=q*q*r.uniform(.04,.48)
        pat=np.clip((B+.5*C+.26*D-.19)*2,0,.8)
        life-=.15*pat + .018*hammer
        roughness+=.31*pat+.04*hammer
        height-=dent*hammer*2
    if name=='Ebonised_Beech':
        u=np.arange(N,dtype=np.float32)[:,None]
        grain=np.sin(u*2*pi*38/N+2*B+1.3*C)*.021+np.sin(u*2*pi*89/N+5*B+2*D)*.015
        life+=grain
        height+=grain
    col=np.clip(life[:,:,None]*np.array(rgb),0,255).astype(np.uint8)
    mr=np.stack((np.full((N,N),255.),np.clip(roughness,0,1)*255,np.full((N,N),metal*255)),axis=2).astype(np.uint8)
    dx=(np.roll(height,1,axis=1)-np.roll(height,-1,axis=1))*.26
    dy=(np.roll(height,-1,axis=0)-np.roll(height,1,axis=0))*.26
    n=np.stack((dx,dy,np.ones_like(dx)),axis=2)
    n=n/np.linalg.norm(n,axis=2,keepdims=True)
    nr=np.clip((n*.5+.5)*255,0,255).astype(np.uint8)
    for tag,data in [('Albedo',col),('MetalRough',mr),('Normal',nr)]:
        png(ROOT/'scratch'/f'{name}_{tag}.png',data)

def textured(name,vals):
    if '--reuse-maps' not in sys.argv or not all((ROOT/'scratch'/f'{name}_{x}.png').exists() for x in ('Albedo','MetalRough','Normal')):
        maps(name,vals)
    mat=bpy.data.materials.new(name); mat.use_nodes=True
    nd=mat.node_tree.nodes; ln=mat.node_tree.links
    p=nd.get('Principled BSDF')
    mat.diffuse_color=tuple(sRGB(v/255) for v in vals[0])+(1.0,)
    imgs={}
    for tag in ('Albedo','MetalRough','Normal'):
        tx=nd.new('ShaderNodeTexImage'); tx.label=tag; tx.image=bpy.data.images.load(str(ROOT/'scratch'/f'{name}_{tag}.png'))
        tx.image.colorspace_settings.name='sRGB' if tag=='Albedo' else 'Non-Color'
        imgs[tag]=tx
    ln.new(imgs['Albedo'].outputs['Color'],p.inputs['Base Color'])
    sep=nd.new('ShaderNodeSeparateColor')
    ln.new(imgs['MetalRough'].outputs['Color'],sep.inputs['Color'])
    ln.new(sep.outputs['Green'],p.inputs['Roughness'])
    ln.new(sep.outputs['Blue'],p.inputs['Metallic'])
    nm=nd.new('ShaderNodeNormalMap'); ln.new(imgs['Normal'].outputs['Color'],nm.inputs['Color']); ln.new(nm.outputs['Normal'],p.inputs['Normal'])
    return mat
def sRGB(v):
    return v/12.92 if v<=.04045 else ((v+.055)/1.055)**2.4
def plain(name,rgb,rough,metal,em=0):
    m=bpy.data.materials.new(name); m.use_nodes=True; rgb=tuple(sRGB(v/255) for v in rgb)+(1.,)
    p=m.node_tree.nodes.get('Principled BSDF')
    p.inputs['Base Color'].default_value=rgb
    p.inputs['Roughness'].default_value=rough
    p.inputs['Metallic'].default_value=metal
    if em:
        p.inputs['Emission Color'].default_value=rgb
        p.inputs['Emission Strength'].default_value=em
    m.diffuse_color=rgb
    return m
print('Building materials',flush=True)
CI,IR,COP,CP,TN,OX,WOOD,ASH,CREAM=[textured(k,v) for k,v in colmaps.items()]
BLACK=plain('Lightless_Seam',(16,15,14),.86,.18)
PAT=plain('Raised_Iron_Edge',(62,67,71),.56,.65)
POL=plain('Polished_Contact_Edge',(111,98,79),.36,.84)
JAP=plain('Black_Japanned_Detail',(23,24,25),.47,.45)
INK=plain('Dial_Charcoal_Ink',(31,29,24),.68,.0)
RUBY=plain('Oxide_Red_Needle',(145,53,34),.5,.38)
EMB=plain('Ash_Emissive_Alone',(232,59,13),.77,.08,1.)
WORN=plain('Copper_Tarnished_Rub',(87,54,37),.48,.88)
TALL=plain('Dial_Outer_Brass_Rub',(187,143,87),.43,.8)
MATS=list(bpy.data.materials)
parts=[]

def reg(ob,mat,name):
    ob.name=name
    if mat: ob.data.materials.append(mat)
    parts.append(ob)
    return ob

def bevel(ob,b=.01,segs=3):
    if b:
        md=ob.modifiers.new('Cast edge fillets','BEVEL')
        md.width=b; md.segments=max(2,segs-1); md.affect='EDGES'; md.limit_method='ANGLE'; md.harden_normals=True
        md=ob.modifiers.new('Weighted normals','WEIGHTED_NORMAL')
        md.keep_sharp=True; md.weight=40

def mesh(name,vs,fs,mat,smooth=False):
    dat=bpy.data.meshes.new(name); dat.from_pydata(vs,[],fs); dat.update()
    ob=bpy.data.objects.new(name,dat); bpy.context.scene.collection.objects.link(ob)
    if smooth:
        for p in dat.polygons: p.use_smooth=True
    return reg(ob,mat,name)

def block(name,loc,dims,mat,b=.009,segs=3):
    # Mesh dimensions directly authored in metres; bevel weights do not depend on object scale.
    a,d,c=(v/2 for v in dims)
    vs=[(sx*a,sy*d,sz*c) for sx,sy,sz in [(-1,-1,-1),(1,-1,-1),(1,1,-1),(-1,1,-1),(-1,-1,1),(1,-1,1),(1,1,1),(-1,1,1)]]
    ob=mesh(name,vs,[(3,2,1,0),(4,5,6,7),(0,1,5,4),(1,2,6,5),(2,3,7,6),(3,0,4,7)],mat)
    ob.location=loc; bevel(ob,b,segs); return ob

def tube(name,pts,r,mat,sides=10,caps=True):
    if sides>=8: sides=max(7,round(sides*.77))
    vs=[]; fs=[]
    for j in range(len(pts)):
        p=Vector(pts[j]); axis=Vector(pts[min(j+1,len(pts)-1)])-Vector(pts[max(j-1,0)])
        axis.normalize()
        ref=Vector((0,0,1)) if abs(axis.z)<.88 else Vector((0,1,0))
        a=axis.cross(ref).normalized(); b=axis.cross(a).normalized()
        rr=r[j] if isinstance(r,list) else r
        for i in range(sides):
            t=2*pi*i/sides
            vs.append(p+rr*(a*cos(t)+b*sin(t)))
    for j in range(len(pts)-1):
        row=j*sides
        for i in range(sides):
            j2=(i+1)%sides
            fs.append((row+i,row+j2,row+sides+j2,row+sides+i))
    if caps: fs.extend([tuple(range(sides-1,-1,-1)),tuple((len(pts)-1)*sides+i for i in range(sides))])
    return mesh(name,vs,fs,mat,True)

def lathe(name,pos,series,mat,n=88,assign=None,basis=None,wobble=0):
    # Closed meridian: walk from underside center up around wall and back through interior.
    if n>=32: n=max(28,round(n*(.70 if max(r for r,z in series)<.09 else .76)))
    vs=[]; faces=[]
    for j,(r,z) in enumerate(series):
        if r<=0:
            vs.append((0,0,z)); continue
        for i in range(n):
            t=2*pi*i/n; rr=r*(1+wobble*(.44*sin(4*t+.5*z)+.30*sin(7*t)+.26*cos(11*t+4*z)))
            vs.append((rr*cos(t),rr*sin(t),z))
    offset=0
    tags=[]
    for j,((ra,_),(rb,_)) in enumerate(zip(series,series[1:])):
        if ra<=0:
            for i in range(n): faces.append((offset,offset+1+(i+1)%n,offset+1+i));tags.append(j)
            offset+=1
        elif rb<=0:
            for i in range(n): faces.append((offset+i,offset+(i+1)%n,offset+n));tags.append(j)
            offset+=n
        else:
            for i in range(n): faces.append((offset+i,offset+(i+1)%n,offset+n+(i+1)%n,offset+n+i));tags.append(j)
            offset+=n
    if basis:
        az=Vector(basis).normalized(); ax=az.cross(Vector((1,0,0)) if abs(az.x)<.9 else Vector((0,1,0))).normalized(); ay=az.cross(ax)
        vs=[ax*x+ay*y+az*z for (x,y,z) in vs]
    ob=mesh(name,vs,faces,mat,True); ob.location=pos
    if assign:
        mats=[mat]
        for _,v in assign.items():
            if v not in mats: mats.append(v); ob.data.materials.append(v)
        for p,t in zip(ob.data.polygons,tags):
            if t in assign: p.material_index=mats.index(assign[t])
    # Flat cap sectors against real dished boundaries.
    for polygon,t in zip(ob.data.polygons,tags):
        if abs(series[t][1]-series[t+1][1])<1e-8: polygon.use_smooth=False
    return ob

def disk(name,pos,rad,depth,mat,axis=(0,0,1),n=64):
    b=min(depth*.22,rad*.23,.004)
    return lathe(name,pos,[(0,0),(rad-b,0),(rad,b*.6),(rad,depth-b*.6),(rad-b,depth),(0,depth)],mat,n,basis=axis)

def rect(name,x,z,w,h,y,r,stroke,mat):
    ps=[]
    for j,(xx,zz) in enumerate([(x+w/2-r,z+h/2-r),(x-w/2+r,z+h/2-r),(x-w/2+r,z-h/2+r),(x+w/2-r,z-h/2+r)]):
        for i in range(9):
            t=j*pi/2+i*pi/16
            ps.append((xx+r*cos(t),y,zz+r*sin(t)))
    ps+=ps[:1]
    return tube(name,ps,stroke,mat,8,False)

def circle(name,ctr,r,width,mat,front=False,n=84):
    if n>44: n=max(42,int(n*.72))
    x,y,z=ctr
    pts=[(x+r*cos(a*2*pi/n),y+(0 if front else r*sin(a*2*pi/n)),z+(r*sin(a*2*pi/n) if front else 0)) for a in range(n+1)]
    return tube(name,pts,width,mat,10,False)

def rivet(x,y,z,r=.007,front=True,mat=OX, cross=False):
    ax=(0,-1,0) if front else (0,0,1)
    disk('Peened rivet', (x,y,z),r,.0045,mat,ax,16)
    if cross:
        if front:
            bar=block('Slotted head', (x,y-.0049,z),(r*1.42,.0012,.0018),BLACK,.00032,2); bar.rotation_euler[1]=rng.uniform(-1.1,1.1)
        else:
            bar=block('Slotted head', (x,y,z+.0049),(r*1.42,.0018,.0012),BLACK,.00032,2); bar.rotation_euler[2]=rng.uniform(-1.1,1.1)

def front_boss(name,x,z,r,y,d,mat,n=64):
    return disk(name,(x,y,z),r,d,mat,(0,-1,0),n)

# Plinth and carcass. Overall top outline 2450 x 1120, with darkened bevels and seams.
print('Building range geometry',flush=True)
block('Riveted carcass', (0,.012,.524),(2.346,.982,.838),CI,.031,5)
block('Recessed toe frame', (0,.005,.093),(2.262,.962,.116),IR,.024,4)
block('Lower skirt', (0,.006,.159),(2.418,1.044,.080),CI,.018,4)
block('Lower oxidised skirting lip', (0,.006,.180),(2.40,1.053,.015),OX,.005)
block('Cast top skirt', (0,0,.959),(2.430,1.096,.079),CI,.019,4)
block('Thin rolled copper top rim',(0,0,.981),(2.445,1.104,.032),COP,.012,4)
block('Cooktop plate',(0,0,1.013),(2.45,1.12,.044),IR,.019,5)
block('Top plate spine', (0,.533,1.029),(2.20,.021,.009),PAT,.003)
for x in (-1.024,1.024):
    for y in (-.355,.355):
        foot=lathe('Cast lobed pedestal foot',(x,y,0),[(0,0),(.110,0),(.121,.012),(.119,.028),(.099,.042),(.091,.065),(.092,.091),(.112,.120),(.112,.135),(0,.135)],CI,56,wobble=.042)
        circle('Foot collar',(x,y,.048),.102,.009,IR,n=56)
for side in (-1,1):
    x=side*1.173
    for y in (-.37,.37):
        block('Cast rail mount',(side*1.17,y,.79),(.052,.091,.099),CI,.015)
        disk('Copper rail flange',(side*1.192,y,.79),.037,.009,OX,(side,0,0),44)
        tube('Short rail branch',[(side*1.180,y,.79),(side*1.205,y,.79),(side*1.211,y,.795)],.013,COP,14)
    tube('Continuous side towel rail',[(side*1.211,-.403,.797),(side*1.211,.403,.797)],.014,COP,20)
    for y in (-.404,.404):
        disk('Towel rail end cap',(side*1.211,y,.797),.013,.012,OX,(0,1 if y>0 else -1,0),32)
    for y in (-.25,0,.25):
        block('Side assembly ribs',(side*1.170,y,.48),(.022,.024,.51),PAT,.006)
    for z in (.33,.61,.86):
        block('Side casing strap',(side*1.173,.012,z),(.014,.93,.023),IR,.004)
        for y in (-.41,-.25,.25,.41):
            disk('Side mounting rivet',(side*1.182,y,z),.0085,.0035,OX,(side,0,0),16)
block('Recessed rear panel',(0,.514,.551),(2.281,.048,.746),CI,.019)
for j in range(-9,10):
    x=j*.111
    block('Back flange louver shadow',(x,.540,.802),(.076,.003,.013),BLACK,.002)
    block('Back flange embossed louver',(x,.545,.816),(.083,.012,.018),IR,.005)
for x in (-1.036,1.036):
    block('Rear vertical stiffener',(x,.548,.548),(.035,.024,.681),IR,.005)
    for z in (.27,.44,.63,.82): disk('Back bolt',(x,.559,z),.009,.001,OX,(0,1,0),12)

def handle(x,z,span,ty='door'):
    y=-.492
    for u in (-1,1):
        front_boss('Handle escutcheon',x+u*span*.50,z,.022,y,.012,OX)
        tube('Forged grip return',[(x+u*span*.50,y-.01,z),(x+u*span*.49,y-.032,z),(x+u*span*.43,y-.050,z)],.009,COP,14)
    lathe('Turned ebonised grip',(x-span*.46,y-.053,z),[(0,0),(.009,0),(.011,.014),(.010,.026),(.012,.036),(.013,span*.38),(.013,span*.56),(.011,span*.81),(.010,span*.85),(.009,span*.92),(0,span*.92)],WOOD,30,basis=(1,0,0))

def rosette(x,z,y,r):
    front_boss('Cast button mask',x,z,r,y,.004,PAT,36)
    circle('Rosette outer fillet',(x,y-.004,z),r*.82,.0013,OX,True,44)
    for k in range(6):
        a=k*pi/3
        tube('Pressed radials',[(x+cos(a)*r*.27,y-.005,z+sin(a)*r*.27),(x+cos(a+.17)*r*.59,y-.005,z+sin(a+.17)*r*.59)],.0019,OX,8)
    rivet(x,y-.005,z,r*.215,mat=OX)

# Two distinct baking ovens, central solid-fuel box and clinker tray.
def door(x,z,w,h,outside,style):
    name='Slow oven' if style else 'Baking oven'
    y=-.485
    block(name+' dark perimeter',(x,-.468,z),(w+.022,.033,h+.023),BLACK,.023,5)
    block(name+' machined outer flange',(x,-.478,z),(w,.034,h),CI,.026,6)
    bezel=rect(name+' copper wire edge',x,z,w-.033,h-.037,y-.015,.027,.0044,OX)
    block(name+' sunk cast centre',(x,-.489,z),(w-.089,.024,h-.092),IR,.023,5)
    rect(name+' raised inner fillet',x,z,w-.115,h-.120,-.502,.032,.0043,PAT)
    rect(name+' fine pressed bead',x,z,w-.139,h-.145,-.502,.029,.0021,POL)
    xh=x+outside*(w/2-.013)
    for dz in (h*.25,-h*.25):
        block('Half mortise hinge leaf',(xh-outside*.044,-.503,z+dz),(.109,.024,.050),IR,.01,5)
        for off in (.019,.066): rivet(xh-outside*off,-.517,z+dz,.0065,True,OX,True)
        lathe('Door hinge pin and separate sleeve',(xh,-.514,z+dz-.039),[(0,0),(.013,0),(.015,.006),(.015,.013),(.012,.014),(.012,.022),(.016,.024),(.016,.050),(.013,.053),(.013,.068),(.015,.071),(.014,.077),(0,.077)],COP,34,assign={5:IR,6:IR,7:IR,8:IR})
    for v in (-1,1):
        for u in (-1,1):
            rosette(x+u*(w*.34),z+v*h*.32,-.504,.021)
    if style:
        for k in range(5):
            off=(k-2)*.024
            tube('Warming oven raised badge flute',[(x+off,-.506,z-.060),(x+off,-.509,z-.043),(x+off,-.507,z-.029)],.0022,PAT,8)
    else:
        ob=front_boss('Oven emblem blank',x,z-.043,.055,-.502,.008,CI,58); ob.scale.x=.83
        for k in range(3):
            circle('Stamped concentric badge',(x,-.511,z-.043),.013+k*.009,.0016,(OX,POL,OX)[k],True,48)
    handle(x-outside*.04,z+.066,.21)

door(-.750,.559,.737,.475,-1,0)
door(.750,.559,.737,.475,1,1)
for x in (-.750,.750):
    z=.252
    block('Warming drawer shaded seam',(x,-.484,z),(.712,.024,.104),BLACK,.013)
    block('Warming drawer casting',(x,-.500,z),(.686,.022,.082),CI,.014)
    rect('Warming drawer fine shoulder',x,z,.641,.056,-.515,.012,.0032,OX)
    tube('Warming drawer finger pull',[(x-.066,-.514,z+.014),(x-.058,-.532,z), (x-.041,-.538,z-.007),(x+.041,-.538,z-.007),(x+.058,-.532,z),(x+.066,-.514,z+.014)],.0052,COP,12)
for x in (-.343,.343,-1.134,1.134):
    block('Raised vertical cabinet mullion',(x,-.491,.549),(.025,.038,.68),CI,.006)
    for z in (.236,.335,.781,.888): rivet(x,-.513,z,.007,True,OX)

# Shallow occluded fire chamber: dark well, clinker silhouettes and front cast grille.
block('Firebox shadow well',(0,-.483,.606),(.629,.015,.373),BLACK,.047,5)
rect('Firebox loom',0,.611,.626,.370,-.502,.047,.014,CI)
rect('Machined firebox lip',0,.611,.592,.333,-.515,.035,.0055,OX)
block('Firebox raised ash sill',(0,-.507,.478),(.540,.047,.041),IR,.009)
for k in range(20):
    x=rng.uniform(-.254,.254); z=rng.uniform(.510,.586); y=rng.uniform(-.516,-.501)
    r=rng.uniform(.011,.043)
    ob=lathe('Asymmetric clinker lump',(x,y,z),[(0,0),(r*.61,.001),(r,.010),(r*.74,r*.60),(r*.28,r*.9),(0,r*.94)],ASH,12,wobble=.22)
    ob.rotation_euler=(rng.uniform(-.8,.8),rng.uniform(-1,1),rng.uniform(0,pi))
    if k%4==0:
        off=rng.uniform(-.012,.012)
        tube('Emissive clinker fissure',[(x-r*.57,-.532,z+.006),(x+off,-.533,z+.013),(x+r*.38,-.530,z+.020)],.0016,EMB,7)
for j in range(-5,6):
    x=j*.043
    tube('Vented forged grate tine',[(x,-.542,.463),(x,-.548,.503),(x+(.013 if j%2 else -.013),-.551,.599),(x,-.544,.710),(x,-.533,.737)],.0079,PAT,11)
    if j%2==0: rivet(x,-.551,.504,.0064,True,OX)
for z in (.485,.720):
    block('Grate load stirrup',(0,-.536,z),(.514,.024,.024),CI,.008)
for x in (-.289,.289):
    rosette(x,.612,-.528,.017)
block('Lower ash drawer casting',(0,-.493,.318),(.622,.035,.168),CI,.025)
rect('Ash drawer raised edge',0,.319,.565,.123,-.518,.019,.005,OX)
front_boss('Round air choke plate',0,.318,.046,-.522,.011,IR,48)
for k in range(7):
    a=k*2*pi/7
    tube('Stamped radial air-choke relief',[(.022*cos(a),-.536,.318+.022*sin(a)),(.035*cos(a+.08),-.536,.318+.035*sin(a+.08))],.0022,BLACK,8)
front_boss('Air choke lever pivot',0,.318,.011,-.534,.006,OX,24)
tube('Air choke lever',[(0,-.542,.318),(.033,-.546,.314),(.064,-.549,.310)],.0045,COP,12)
for s in (-1,1): handle(s*.163,.317,.092)
# Enamel dials and hand-formed fascias
block('Rolled instrument fascia',(0,-.494,.888),(2.287,.044,.112),CI,.025,5)
rect('Roll edge of instrument fascia',0,.889,2.238,.089,-.522,.034,.0036,OX)
for x,z in [(-.780,.889),(-.551,.889),(.551,.889),(.780,.889)]:
    front_boss('Turned dial escutcheon',x,z,.045,-.522,.009,OX)
    front_boss('Enamel dial with black isolator',x,z,.0361,-.530,.003,BLACK)
    front_boss('Original cream enamel dial face',x,z,.032,-.533,.0018,CREAM)
    circle('Dial turned bezel',(x,-.535,z),.0382,.0031,TALL,True,60)
    for k in range(19):
        a=(.73+k*.185)*pi/1.5
        rr=.019 if k%3==0 else .024
        tube('Calibrated enamel graduation',[(x+rr*cos(a),-.5355,z+rr*sin(a)),(x+.0285*cos(a),-.5355,z+.0285*sin(a))],.00061,INK,6)
    a=rng.uniform(.65,2.1)
    tube('Porcelain gauge leaf needle',[(x-.004*cos(a),-.537,z-.004*sin(a)),(x+.023*cos(a),-.537,z+.023*sin(a))],[.0015,.00045],RUBY,9)
    front_boss('Dial needle axle',x,z,.0034,-.538,.0016,OX,24)
for x in (-1.02,-.35,.35,1.02):
    front_boss('Control boss',x,.889,.036,-.520,.010,PAT,48)
    front_boss('Bakeloid cast control',x,.889,.028,-.530,.022,JAP,46)
    for j in range(20):
        a=j*2*pi/20
        tube('Knob fingertip fluting',[(x+.027*cos(a),-.537,.889+.027*sin(a)),(x+.027*cos(a),-.546,.889+.027*sin(a))],.0014,CI,8)
    tube('Knob inset indicator',[(x,-.553,.892),(x,-.553,.910)],.0018,OX,9)
rect('Unbranded maker plate mounting',(0),.888,.348,.065,-.527,.029,.0042,OX)
for x in (-.143,.143):
    rivet(x,-.533,.888,.0059,mat=POL,cross=True)
for x in (-.074,0,.074):
    p=[(x-.024,-.536,.888),(x-.011,-.537,.897),(x,-.537,.905),(x+.011,-.537,.897),(x+.024,-.536,.888),(x+.011,-.537,.879),(x,-.537,.871),(x-.011,-.537,.879),(x-.024,-.536,.888)]
    tube('Unmarked toolwork escutcheon lozenge',p,.0018,OX,8,False)

# Six concentric lift-out hotplates, with angle-indexed slots and split seams.
for idx,(x,y,rad) in enumerate([(-.805,.242,.215),(-.795,-.259,.207),(0,.242,.229),(0,-.241,.193),(.788,.245,.211),(.791,-.254,.204)]):
    disk('Hotplate shadow caulk',(x,y,1.0346),rad+.008,.0006,BLACK,(0,0,1),96)
    for j in range(4):
        r0=(rad*.17 if j==0 else rad*(j+1)*.245)
        r1=(rad*.245 if j==0 else rad*(j+2)*.245) if j<3 else rad
        if j==3: r0=rad*.753
        elif j==2: r0,r1=rad*.515,rad*.744
        elif j==1: r0,r1=rad*.253,rad*.505
        if j==0:
            disk('Liftable centre target',(x,y,1.035),r1-.002,.007,IR,(0,0,1),96)
        else:
            lathe('Detachable iron burner ring',(x,y,1.035),[(r0,0),(r1,0),(r1,.0038),(r1-.0018,.0064),(r0+.0018,.0064),(r0,.0038),(r0,0)],IR,100)
    a0=idx*.34+.41
    slot=block('Poker slot shadow',(x+.015*cos(a0),y+.015*sin(a0),1.0424),(.044,.011,.0017),BLACK,.003)
    slot.rotation_euler[2]=a0
for x in (-1.055,-.468,.445,1.058):
    for y in (-.43,.43):
        rivet(x,y,1.032,.0072,False,OX,True)
for x in (-.419,.412):
    for y0,y1 in [(-.480,.479)]:
        tube('Hotplate expansion seam',[(x,y0,1.0347),(x,y1,1.0347)],.0016,BLACK,8)

# Copper stockpot on the left front ring; spun lid and original turned top handle.
sx,sy=-.794,-.247
base=1.043
stk=[(0,0),(.172,0),(.188,.009),(.198,.019),(.205,.040),(.214,.080),(.219,.153),(.226,.285),(.226,.336),(.229,.346),(.231,.356),(.229,.366),(.220,.371),(.213,.365),(.212,.349),(.212,.334),(.209,.273),(.202,.103),(.192,.046),(.183,.034),(0,.034)]
lathe('Stockpot hammered copper drawn wall',(sx,sy,base),stk,CP,118,wobble=.0024,assign={0:OX,1:OX,2:OX,10:COP,11:COP,12:COP,13:TN,14:TN,15:TN,16:TN,17:TN,18:TN,19:TN})
for z,r,th in [(.041,.205,.0032),(.347,.228,.0035)]:
    circle('Stockpot rolled seam',(sx,sy,base+z),r,th,COP,n=108)
lathe('Stockpot spun lid',(sx,sy,base+.361),[(0,0),(.212,0),(.229,.004),(.234,.010),(.230,.018),(.221,.021),(.209,.024),(.19,.030),(.151,.041),(.098,.050),(.057,.051),(0,.051)],CP,112,assign={0:TN,1:TN,3:COP,4:COP})
for r in (.068,.195,.223):
    z=.049 if r==.068 else (.030 if r==.195 else .020)
    circle('Spun lid tool ring',(sx,sy,base+.361+z),r,.0017,COP,n=96)
lathe('Stockpot lid turned grip',(sx,sy,base+.361+.050),[(0,0),(.055,0),(.055,.006),(.039,.010),(.016,.042),(.022,.061),(.032,.074),(.036,.088),(.034,.105),(.028,.120),(.012,.126),(0,.126)],JAP,70,assign={0:OX,1:OX,2:OX,3:OX,4:OX,5:COP})
for s in (-1,1):
    x=sx+s*.219; z=base+.254
    for ys in (-1,1):
        disk('Stockpot exterior ear',(x,sy+ys*.071,z),.025,.012,OX,(s,0,0),45)
        for k in (-1,1): disk('Hand peened lining tacks',(x+s*.010,sy+ys*.071+k*.009,z+.005),.0044,.004,COP,(s,0,0),16)
    # forged D bow with visibly rounded return bends
    ps=[]
    for j in range(29):
        a=j*pi/28
        ps.append((x+s*(.006+.054*sin(a)),sy+.073*cos(a),z+.010*sin(a)))
    tube('Stockpot hand forged D bail handle',ps,[.0086+.0033*sin(pi*j/28) for j in range(29)],OX,14)

# Copper kettle: high tapering dome, sculpted curved spout and ebonised swinging bail.
kx,ky=.791,.241
k0=1.042
kt=[(0,0),(.125,0),(.149,.008),(.179,.023),(.196,.052),(.199,.091),(.194,.126),(.181,.159),(.158,.184),(.126,.203),(.096,.215),(.073,.218),(.073,.226),(.066,.226),(.065,.215),(.064,.207),(.08,.203),(.12,.194),(.150,.171),(.175,.144),(.187,.083),(.180,.037),(.145,.022),(0,.021)]
lathe('Kettle hand-planished domed shell',(kx,ky,k0),kt,CP,110,wobble=.0031,assign={0:OX,1:OX,2:OX,9:COP,10:COP,11:COP,12:COP,13:TN,14:TN,15:TN,16:TN,17:TN,18:TN,19:TN,20:TN,21:TN,22:TN})
circle('Kettle soldered lapped collar',(kx,ky,k0+.052),.196,.0026,COP,n=105)
lathe('Kettle stepped lid',(kx,ky,k0+.224),[(0,0),(.073,0),(.079,.003),(.076,.009),(.071,.012),(.060,.021),(.041,.029),(0,.030)],COP,88)
lathe('Kettle lid grip',(kx,ky,k0+.251),[(0,0),(.023,0),(.020,.009),(.012,.013),(.016,.023),(.024,.027),(.023,.035),(.014,.040),(0,.042)],WOOD,68)
def bez(a,b,c,d,t):
    return Vector(a)*(1-t)**3+3*Vector(b)*t*(1-t)**2+3*Vector(c)*t*t*(1-t)+Vector(d)*t**3
# A thin-walled swept conical spout with darkened tin opening; no solid plug.
def hollow_spout():
    p=[bez((kx-.163,ky-.074,k0+.078),(kx-.272,ky-.106,k0+.083),(kx-.244,ky-.119,k0+.200),(kx-.307,ky-.128,k0+.245),i/27) for i in range(28)]
    vs=[]; fs=[]; n=36
    for wall in range(2):
        for j,pt in enumerate(p):
            axis=(p[min(j+1,27)]-p[max(j-1,0)]).normalized()
            u=axis.cross(Vector((0,1,0))).normalized(); v=axis.cross(u)
            r=.037*(1-j/27)**1.64+.0125
            for k in range(n):
                t=k*pi*2/n
                vs.append(pt+(r-wall*.004)*(u*cos(t)+v*sin(t)))
    for wall in range(2):
        b=wall*len(p)*n
        for j in range(len(p)-1):
            for i in range(n):
                a=b+j*n+i; c=b+j*n+(i+1)%n
                f=(a,c,c+n,a+n)
                fs.append(f if wall==0 else f[::-1])
    out=len(p)*n; b=(len(p)-1)*n
    for j in range(n):
        a=b+j; c=b+(j+1)%n
        fs.append((a,c,c+out,a+out)[::-1])
    ob=mesh('Hollow soldered kettle spout',vs,fs,CP,True)
    ob.data.materials.append(TN); ob.data.materials.append(COP)
    for f in ob.data.polygons:
        f.material_index=0 if f.index<27*n else (1 if f.index<54*n else 2)
    return p
hollow_spout()
for s in (-1,1):
    x=kx+s*.144
    disk('Kettle bail bracket',(x,ky,k0+.187),.022,.012,OX,(s,0,.25),52)
    disk('Kettle bracket pin',(x+s*.010,ky,k0+.188),.012,.009,COP,(s,0,.2),38)
bail=[]
for j in range(63):
    a=j*pi/62
    bail.append((kx+.155*cos(a),ky+.014*sin(a),k0+.192+.274*sin(a)))
tube('Kettle swinging bail',bail,.0068,OX,14)
j1,j2=22,40
tube('Kettle ebonised centre grip',bail[j1:j2+1],[.008+.011*sin(pi*(j-j1)/(j2-j1))**.78 for j in range(j1,j2+1)],WOOD,20)
# Skillet turned towards the centre, not overhanging the stove.
px,py=.786,-.230
p0=1.043
pan=[(0,0),(.118,0),(.130,.004),(.143,.011),(.153,.023),(.171,.043),(.179,.058),(.181,.069),(.178,.076),(.172,.077),(.168,.073),(.169,.067),(.159,.049),(.142,.026),(.126,.017),(0,.016)]
lathe('Saute pan rolled copper exterior and tinned well',(px,py,p0),pan,CP,106,wobble=.0015,assign={0:OX,7:COP,8:COP,9:COP,10:TN,11:TN,12:TN,13:TN,14:TN})
for j in range(16):
    rr=.016+j*.0067
    circle('Faint spun tin concentric line',(px,py,p0+.0172),rr,.00015,POL,n=56)
ph=[]
for i in range(37):
    t=i/36
    ph.append((px-.155-.326*t,py+.019+.087*t,p0+.043+.065*t+.024*sin(pi*t)))
tube('Long forged skillet tang',ph,[.009+.009*cos(i*pi/75) for i in range(37)],OX,14)
tube('Skillet grip sleeve',ph[18:],[.012+.004*sin(i*pi/18) for i in range(19)],WOOD,18)
circle('Skillet hanging eye',(ph[-1][0]-.017,ph[-1][1]+.005,ph[-1][2]),.011,.0039,OX,n=30)
for y in (py+.001,py+.041):
    disk('Skillet inner peened rivet',(px-.153,y,p0+.041),.0078,.0046,TN,(.76,-.17,.64),24)

# Scroll/bellflower pressed ornaments on the top/front corner strength castings.
for h in (-1,1):
    x=h*1.119
    for z in (.380,.725):
        for j in (-1,1):
            pts=[]
            for i in range(30):
                a=2*pi*i/39; r=.020*(1-i/35)
                pts.append((x+j*(.006+r*cos(a)),-.503,z+r*sin(a)))
            tube('Cast corner bellflower scroll',pts,.0022,PAT,8)
        rosette(x,z,-.506,.0095)

# Transform evaluated meshes into a single static mesh, one material batch per material.
# Preserve authored normal smoothing and use metric face-projected UV islands for cast texture.
print('Evaluating static mesh',flush=True)
deps=bpy.context.evaluated_depsgraph_get()
vs=[]; fs=[]; mids=[]; sm=[]
idmap={m.name:i for i,m in enumerate(MATS)}
for ob in parts:
    eva=ob.evaluated_get(deps); local=eva.to_mesh()
    start=len(vs); mx=ob.matrix_world
    vs.extend([tuple(mx @ v.co) for v in local.vertices])
    fs.extend([tuple(start+i for i in p.vertices) for p in local.polygons])
    mids.extend([idmap[local.materials[p.material_index].name] for p in local.polygons])
    sm.extend([p.use_smooth for p in local.polygons]); eva.to_mesh_clear()
for ob in list(parts): bpy.data.objects.remove(ob,do_unlink=True)
geo=bpy.data.meshes.new('Range measured mesh')
geo.from_pydata(vs,[],fs); geo.update()
main=bpy.data.objects.new('EBM_Range_03',geo); bpy.context.scene.collection.objects.link(main)
for m in MATS: geo.materials.append(m)
uv=geo.uv_layers.new(name='Metric_Cast_PBR')
for p,i,s in zip(geo.polygons,mids,sm):
    p.material_index=i; p.use_smooth=s
    # Differential UV scale: the same continuous texture period per physical surface scale.
    mat=MATS[i].name
    scale=2.65 if 'Copper' in mat else (3.7 if 'Cast_Iron' in mat else 3.0)
    n=p.normal; ax=max(range(3),key=lambda k:abs(n[k]))
    for li in p.loop_indices:
        x,y,z=geo.vertices[geo.loops[li].vertex_index].co
        if ax==0: u,v=(y if n.x>0 else -y),z
        elif ax==1: u,v=(-x if n.y>0 else x),z
        else: u,v=(x if n.z>0 else -x),y
        uv.data[li].uv=(u*scale+.271,v*scale+.381)
# Crop only floor precision caused by bevel or bottom profile. Named geometry is world-local identity.
geo.update()
triang=main.modifiers.new('Non-destructive tangent-ready triangulation','TRIANGULATE')
triang.keep_custom_normals=True
triang.min_vertices=4
bpy.context.view_layer.objects.active=main; main.select_set(True)
f=ROOT/'delivery'/'asset.glb'
print('Exporting GLB',flush=True)
bpy.ops.export_scene.gltf(filepath=str(f),export_format='GLB',use_selection=True,export_texcoords=True,export_normals=True,export_tangents=True,export_apply=True,export_yup=True,export_cameras=False,export_lights=False,export_animations=False,export_extras=False,export_image_format='AUTO')
with f.open('rb') as fh:
    magic,version,length=struct.unpack('<4sII',fh.read(12)); size,kind=struct.unpack('<I4s',fh.read(8)); assert (magic,version,kind)==(b'glTF',2,b'JSON')
    doc=json.loads(fh.read(size))
allpos=[doc['accessors'][p['attributes']['POSITION']] for m in doc['meshes'] for p in m['primitives']]
mins=[min(a['min'][i] for a in allpos) for i in range(3)]
maxs=[max(a['max'][i] for a in allpos) for i in range(3)]
tri=sum(doc['accessors'][p['indices']]['count']//3 for m in doc['meshes'] for p in m['primitives'])
assert abs(mins[1])<1.e-5
assert not doc.get('cameras')
assert not doc.get('extensionsRequired')
assert all('TANGENT' in p['attributes'] for m in doc['meshes'] for p in m['primitives'])
assert all(not n.get('translation') and not n.get('rotation') and not n.get('scale') and not n.get('matrix') for n in doc['nodes'])
assert all('bufferView' in im and 'uri' not in im for im in doc.get('images',[]))
asset=dict(slug='range',bounds_min=mins,bounds_max=maxs,triangles=tri,materials=len(doc.get('materials',[])),embedded_images=len(doc.get('images',[])),credits=['Original modelling, materials and offline renders: Ebony Manor / Dot, workstation 03-range (see CREDITS.md).'],known_limitations=['Static prop: oven doors, gauges, grate and cookware do not animate.','Subtle ash emission is material-only and does not create a light node.','Blender offline views rendered from the re-imported GLB; authoritative Godot Forward+ scene composition remains integration-side.'])
(ROOT/'delivery'/'asset.json').write_text(json.dumps(asset,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('Measured GLB',asset,flush=True)

