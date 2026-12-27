import os, math, json, struct, sys, random
from pathlib import Path
import bpy
import numpy as np
from mathutils import Vector
from math import sin, cos, pi, sqrt
ROOT = Path(__file__).resolve().parents[1]
OUT=ROOT/'delivery'
PRE=ROOT/'preview'
bpy.ops.wm.read_factory_settings(use_empty=True)
sc=bpy.context.scene
rng=random.Random(843)
ART=[]
def material(name,c,rough=.35,metal=0,kind=None):
    m=bpy.data.materials.new(name);m.diffuse_color=(*c,1);m.use_nodes=True
    n=m.node_tree.nodes; b=n.get('Principled BSDF')
    b.inputs['Base Color'].default_value=(*c,1)
    b.inputs['Roughness'].default_value=rough
    b.inputs['Metallic'].default_value=metal
    if kind:
        s=1024
        gen=np.random.default_rng(402)
        yy,xx=np.mgrid[0:s,0:s].astype(np.float32)/s
        tide=np.sin
        if kind=='timber':
            flow=yy+(.007*tide(xx*2*pi)+.009*tide(xx*4*pi+yy*5))
            grain=.13*tide(flow*2*pi*43)+.10*tide(flow*2*pi*123+xx*4)+ .08*tide(flow*2*pi*279)
            grain+=.09*tide(flow*2*pi*17 +xx*2.3)+gen.normal(0,.05,xx.shape)
        elif kind=='steel':
            grain=.044*tide(yy*2*pi*237)+.036*tide(yy*2*pi*311)+gen.normal(0,.036,xx.shape)
            for k in range(125):
                iy=gen.integers(0,s); ix=gen.integers(12,s-99); le=gen.integers(3,92); grain[iy,ix:ix+le]-=gen.uniform(.10,.26)
        else:
            grain=.085*tide(xx*2*pi*5+1.2*tide(yy*2*pi*4))*tide(yy*2*pi*6)+.046*tide(xx*2*pi*29+yy*2*pi*27)
            grain+=gen.normal(0,.048,xx.shape)
            if kind=='brass':
                for k in range(380):
                    iy=gen.integers(1,s-2);ix=gen.integers(1,s-2)
                    grain[iy-1:iy+2,ix-1:ix+2]-=gen.uniform(.12,.32)
        arr=np.empty((s,s,4),np.float32); arr[:,:,:3]=np.maximum(0,np.asarray(c)[None,None,:]*(1+grain[:,:,None])); arr[:,:,3]=1
        srgb=np.where(arr[:,:,:3]<=.0031308, arr[:,:,:3]*12.92, 1.055*arr[:,:,:3]**(1/2.4)-.055)
        arr[:,:,:3]=srgb
        im=bpy.data.images.new(name+'_Color',width=s,height=s,alpha=False)
        im.colorspace_settings.name='sRGB'
        im.pixels.foreach_set(arr.ravel()); im.update()
        im.filepath_raw=str(ROOT/'scratch'/(kind+'.png')); im.file_format='PNG'; im.save(); im.pack()
        tex=n.new('ShaderNodeTexImage');tex.image=im; m.node_tree.links.new(tex.outputs['Color'],b.inputs['Base Color'])
        if kind in ('timber','enamel','steel'):
            # Raw linear roughness channel, linked via G for standard GLB packing.
            roughpixels=np.empty_like(arr)
            roughpixels[:,:,:3]=np.clip(rough-grain[:,:,None]*(.35 if kind=='timber' else .46),.11,.59)
            roughpixels[:,:,3]=1
            ri=bpy.data.images.new(name+'_Roughness',width=s,height=s,alpha=False)
            ri.colorspace_settings.name='Non-Color';ri.pixels.foreach_set(roughpixels.ravel());ri.update()
            ri.filepath_raw=str(ROOT/'scratch'/(kind+'_rough.png'));ri.file_format='PNG';ri.save();ri.pack()
            rt=n.new('ShaderNodeTexImage');rt.image=ri
            sep=n.new('ShaderNodeSeparateColor');sep.mode='RGB'
            m.node_tree.links.new(rt.outputs['Color'],sep.inputs['Color'])
            m.node_tree.links.new(sep.outputs['Green'],b.inputs['Roughness'])
    return m
black=material('Coal black • oven-cured enamel',(.011,.013,.015),.24,.12,'enamel')
bedpaint=material('Platform • rubbed black japanning',(.009,.010,.011),.34,.06)
iron=material('Graphite • cast and blued iron',(.028,.023,.020),.37,.72)
steel=material('Nickel • milled and brushed',(.44,.48,.49),.27,.91,'steel')
shiny=material('Bright steel • turned edges',(.66,.68,.67),.19,.92)
gold=material('Old bronze • oxidized underlay',(.40,.185,.047),.45,.76,'brass')
bright=material('Milled rosettes • honey brass',(.66,.35,.102),.29,.76)
ink=material('Ochre • original worn gold lining',(.63,.381,.099),.38,.49)
dark=material('Mechanism recesses • oil black',(.010,.0085,.007),.66,.07)
wood=material('French-polished dark walnut',(.060,.021,.009),.36,.03,'timber')
end=material('Turned spool ends • waxed beech',(.263,.126,.051),.34,.03)
thread=material('Thread • faded oxblood cotton',(.244,.035,.023),.70,0)
felt=material('Oiled felt • burgundy brown',(.057,.031,.017),.88,0)
def assign(o,n,m,keep=True):
    o.name=n
    o.data.materials.append(m)
    if keep: ART.append(o)
    return o
def bevel(o, r, seg=3):
    if not r:return
    md=o.modifiers.new('Machined edge radius','BEVEL');md.width=r;md.segments=seg
    md=o.modifiers.new('Corner normals','WEIGHTED_NORMAL');md.keep_sharp=True;md.weight=50
def box(n,p,d,m,r=0,keep=True):
    bpy.ops.mesh.primitive_cube_add(size=1,location=p);o=bpy.context.object
    o.dimensions=d;bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
    return assign(o,n,m,keep) if not r else (bevel(o,r),assign(o,n,m,keep))[1]
def sphere(n,p,d,m,sz=24,rr=12):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=sz,ring_count=rr,location=p)
    o=bpy.context.object; o.scale=d
    for f in o.data.polygons:f.use_smooth=True
    return assign(o,n,m)
def rod(n,a,b,r,m,v=28,edge=.0):
    a,b=Vector(a),Vector(b); vec=b-a
    bpy.ops.mesh.primitive_cylinder_add(vertices=v,radius=r,depth=vec.length,location=(a+b)/2)
    o=bpy.context.object;o.rotation_mode='QUATERNION';o.rotation_quaternion=vec.to_track_quat('Z','Y')
    for f in o.data.polygons:
        if len(f.vertices)==4:f.use_smooth=True
    bevel(o,edge,2)
    return assign(o,n,m)
def mesh(n,vs,fs,m,smooth=True,uv=None):
    d=bpy.data.meshes.new(n);d.from_pydata(vs,[],fs);d.update()
    o=bpy.data.objects.new(n,d);sc.collection.objects.link(o);assign(o,n,m)
    if uv:
        a=d.uv_layers.new(name='UVMap')
        for f in d.polygons:
            for lid,val in zip(f.loop_indices,uv[f.index]):
                a.data[lid].uv=val
    for f in d.polygons: f.use_smooth = smooth and len(f.vertices)==4
    return o
def tube(n,ps,r,m,res=3,cyc=False):
    c=bpy.data.curves.new(n,'CURVE');c.dimensions='3D';c.bevel_depth=r;c.bevel_resolution=0 if r < .00115 else min(2,res);c.use_fill_caps=True
    k=c.splines.new('POLY');k.points.add(len(ps)-1)
    for t,p in zip(k.points,ps):t.co=(*p,1)
    k.use_cyclic_u=cyc
    o=bpy.data.objects.new(n,c);sc.collection.objects.link(o)
    return assign(o,n,m)
def lathe(n,profile,C,axis,m,segments=96,closed=False):
    B=Vector(axis).normalized();P=B.cross(Vector((0,1,0))).normalized();Q=B.cross(P)
    C=Vector(C); vs=[]; fs=[];uv=[]
    for h,r in profile:
        for j in range(segments):
            t=2*pi*j/segments; vs.append(C+B*h+(P*cos(t)+Q*sin(t))*r)
    pairs=len(profile) if closed else len(profile)-1
    for i in range(pairs):
        for j in range(segments):
            jj=(j+1)%segments;ii=(i+1)%len(profile)
            fs.append((i*segments+j,i*segments+jj,ii*segments+jj,ii*segments+j))
            uv.append(((j/segments,i/pairs),((j+1)/segments,i/pairs),((j+1)/segments,(i+1)/pairs),(j/segments,(i+1)/pairs)))
    return mesh(n,vs,fs,m,uv=uv)
def band(n,p,r1,r2,t,m,axis=(0,0,1),seg=72):
    d=min((r2-r1)*.28,t*.25)
    return lathe(n,[(-t/2,r1+d),(-t/2,r2-d),(-t/2+d,r2),(t/2-d,r2),(t/2,r2-d),(t/2,r1+d),(t/2-d,r1),(-t/2+d,r1)],p,axis,m,seg,True)
def screw(n,p,axis,r=.007,mat=shiny,ang=0):
    B=Vector(axis).normalized(); U=B.cross(Vector((1,0,0)) if abs(B.x)<.9 else Vector((0,0,1))).normalized()
    V=B.cross(U);p=Vector(p)
    # Two D-sections preserve the actual slot geometry and show machined side walls.
    rod(n+' shaft',p-B*.0025,p-B*.0009,r*.85,mat,16,.00015)
    su=U*cos(ang)+V*sin(ang); sv=-U*sin(ang)+V*cos(ang)
    h=.002;r0=r*.95;gap=.19
    for side in (-1,1):
        ps=[]
        for j in range(11):
            a=math.asin(gap)+(pi-2*math.asin(gap))*j/10
            ps.append(p+su*(cos(a)*r0)+sv*(side*sin(a)*r0))
        if side<0:ps.reverse()
        N=len(ps);vs=[x+B*z for z in (-.001,h) for x in ps]
        fs=[tuple(reversed(range(N))),tuple(range(N,N*2))]
        fs += [(i,(i+1)%N,(i+1)%N+N,i+N) for i in range(N)]
        bevel(mesh(n+' slotted cheek',vs,fs,mat,False),.00031,2)
def rr(cx,cy,w,d,r,z,steps=16):
    p=[]
    for i,(x,y) in enumerate(((cx+w/2-r,cy+d/2-r),(cx-w/2+r,cy+d/2-r),(cx-w/2+r,cy-d/2+r),(cx+w/2-r,cy-d/2+r))):
        for j in range(steps+1):
            a=(i+j/steps)*pi/2;p.append((x+r*cos(a),y+r*sin(a),z))
    return p

# Original, stepped walnut plinth and cast bed. Front is Blender -Y (glTF +Z).
# Extruded rounded deck uses continuous oval bevel sections and planar deck UV.
def mould(n,levels,m):
    rings=[rr(0,0,w,d,r,z) for z,w,d,r in levels]
    vs=sum(rings,[]); den=len(rings[0]);fs=[tuple(reversed(range(den)))]; uv=[]
    uv.append(tuple((v[0]/.78+.5,v[1]/.36+.5) for v in reversed(rings[0])))
    for i in range(len(rings)-1):
        for j in range(den):
            k=(j+1)%den
            ids=(i*den+j,i*den+k,(i+1)*den+k,(i+1)*den+j);fs.append(ids)
            uv.append(tuple((vs[t][0]/.78+.5, vs[t][1]/.36+.5+vs[t][2]*.19) for t in ids))
    ids=tuple(range(len(vs)-den,len(vs)));fs.append(ids);uv.append(tuple((vs[t][0]/.78+.5,vs[t][1]/.36+.5) for t in ids))
    return mesh(n,vs,fs,m,uv=uv)
mould('Walnut plinth',[(0,.716,.286,.029),(.003,.738,.307,.031),(.009,.753,.324,.034),(.014,.76,.33,.035),(.020,.76,.33,.035),(.023,.754,.324,.033),(.029,.733,.307,.030),(.036,.719,.295,.028),(.042,.719,.295,.028),(.047,.708,.285,.027)],wood)
tube('Inlet brass bedding bead',rr(0,0,.754,.324,.033,.0215),.00065,gold,2,True)
mould('Black cast iron bed',[(.045,.666,.239,.022),(.050,.681,.254,.025),(.061,.692,.263,.027),(.066,.686,.258,.026),(.076,.674,.246,.025),(.079,.666,.237,.024)],bedpaint)
for k in [0,1]:
    tube('Bed lining',rr(0,0,.642-k*.013,.216-k*.013,.028,.07935),.00057 if k else .00083,ink,2,True)
for x in [-.304,.308]:
    for y in [-.089,.089]: screw('Bed fastening', (x,y,.0795),(0,0,1),.0048,ang=x*17+y*7)
for y in (-.138,.138):
    for x in (-.274,.274):
        # hand-cut hinge plates, at the join between base and cast bed
        box('Bronze hinge leaf',(x,y,.041),(.045,.024,.009),gold,.003)
        rod('Hinge knuckle',(x-.021,y,.046),(x+.021,y,.046),.0048,iron,24,.0004)
        for dx in [-.013,.013]: screw('Hinge rivet',(x+dx,y+.007,.045),(0,0,1),.0030,gold,ang=x*8+y)
# Variable-section casting, designed with an uninterrupted upper profile.
# A broad lower pillar narrows at the throat; broad shoulder rolls into the needle head.
S=[(.192,.073,.083,.069),(.193,.111,.072,.067),(.204,.172,.054,.055),(.208,.251,.049,.048),
   (.199,.322,.057,.049),(.170,.366,.057,.056),(.113,.394,.049,.061),(.038,.404,.047,.058),
   (-.057,.400,.047,.054),(-.142,.386,.048,.052),(-.211,.361,.047,.051),(-.248,.322,.040,.048),
   (-.257,.277,.029,.042),(-.257,.258,.022,.040)]
def interp(s):
    i=min(int(s),len(S)-2);t=s-i
    a,b,c,d=[np.array(S[min(max(j,0),len(S)-1)]) for j in (i-1,i,i+1,i+2)]
    return .5*((2*b)+(-a+c)*t+(2*a-5*b+4*c-d)*t*t+(-a+3*b-3*c+d)*t*t*t)
def surface(s,a,add=0):
    x,z,w,d=interp(s)
    t1=interp(min(s+.003,len(S)-1));t0=interp(max(0,s-.003)); dx,dz=t1[:2]-t0[:2]; le=sqrt(dx*dx+dz*dz); nx=-dz/le;nz=dx/le
    return (x+nx*(w+add)*cos(a),(d+add)*sin(a),z+nz*(w+add)*cos(a))
def sweep_body():
    nn=83; seg=56
    v=[surface(i/(nn-1)*(len(S)-1),2*pi*j/seg) for i in range(nn) for j in range(seg)]
    # Profile tangent and clockwise cross section define outward normals.
    fs=[tuple(reversed(range(seg)))];uv=[[(.5+.48*cos(-2*pi*j/seg),.5+.48*sin(-2*pi*j/seg)) for j in range(seg)]]
    for i in range(nn-1):
        for j in range(seg):
            nj=(j+1)%seg; fs.append((i*seg+j,i*seg+nj,(i+1)*seg+nj,(i+1)*seg+j))
            uv.append([(j/seg,i/(nn-1)),((j+1)/seg,i/(nn-1)),((j+1)/seg,(i+1)/(nn-1)),(j/seg,(i+1)/(nn-1))])
    fs.append(tuple(range(len(v)-seg,len(v))))
    uv.append([(.5+.48*cos(2*pi*j/seg),.5+.48*sin(2*pi*j/seg)) for j in range(seg)])
    return mesh('One-piece sculpted goose-neck enamel casting',v,fs,black,uv=uv)
body=sweep_body()
for z,r,x in [(.083,.076,.192),(.092,.069,.193)]:
    box('Cast pillar bedding flange',(x,0,z),(r*2,.142,.014),black,.011)
for side in (-1,1):
    mid=side*pi/2
    for off,k in [(-.92,0),(.92,0),(-1.01,1),(1.01,1)]:
        ps=[surface(.51+11.69*j/145,mid+off*(sin(pi*j/145)**.43),.0006) for j in range(146)]
        tube('Period hand-ruled pinstripe',ps,.00058 if k==0 else .00031,ink,2)
    # A non-branded sweeping branch, curling brass leaves and a drafted art-deco lozenge.
    for s0,sign in [(4.6,1),(10.2,-1)]:
        def deco(u,v,plus=.00062):return surface(s0+sign*u,mid+v,plus)
        for m in (-1,1):
            ps=[deco(j/70*1.5,m*.40*sin(pi*j/70)) for j in range(71)]
            tube('Engraved elongated vine',ps,.00066,ink,2)
            for ix,u in enumerate([.22,.48,.77,1.07,1.34]):
                v=m*.40*sin(pi*u/1.5)
                p=[deco(u+.20*sin(pi*j/22),v+m*(.26*sin(pi*j/22)+.082*sin(2*pi*j/22))) for j in range(23)]
                tube('Gold curling leaf',p,.00054 if ix%2==0 else .00046,ink,2)
    for a in range(2):
        p=[surface(7.35+(1.08+.20*a)*cos(2*pi*j/72),mid+(.43+.11*a)*sin(2*pi*j/72),.00069) for j in range(72)]
        tube('Double oval cartouche (unlettered)',p,.00074 if a==0 else .00037,ink,2,True)
    p=[surface(7.35+.73*cos(2*pi*j/64),mid+.28*sin(2*pi*j/64),.00074) for j in range(64)]
    tube('Unbranded center lozenge',p,.00046,ink,2,True)
    for k in range(8):
        A=2*pi*k/8
        p=[surface(7.35+.60*(.46+.39*cos(2*pi*j/23))*cos(A+.17*sin(2*pi*j/23)),mid+.27*(.46+.39*cos(2*pi*j/23))*sin(A+.17*sin(2*pi*j/23)),.00073) for j in range(24)]
        tube('Eight-leaf workshop ornament',p,.00044,bright,2)
# right flywheel: rim in transverse plane, belt groove, physically shaded spokes and hub.
Z=.351
ax=(1,0,0)
rod('Drive shaft',(.209,0,Z),(.366,0,Z),.011,steel,72,.0012)
for x,r,d,m in [(.248,.038,.038,black),(.265,.029,.02,iron),(.282,.024,.026,steel),(.305,.028,.015,gold),(.330,.030,.038,black),(.351,.024,.010,steel),(.360,.017,.013,bright)]:
    rod('Turned shaft collar',(x-d/2,0,Z),(x+d/2,0,Z),r,m,64,.0019)
x=.324
lathe('Flywheel rim - belt groove',[(h,r) for h,r in [(-.023,.099),(-.025,.106),(-.024,.116),(-.020,.122),(-.014,.123),(-.010,.118),
   (-.007,.114),(.007,.114),(.010,.118),(.014,.123),(.023,.123),(.027,.119),(.027,.107),(.023,.099)]],(x,0,Z),ax,black,128,True)
for h,r,m,w in [(-.021,.119,bright,.0018),(.024,.119,steel,.0017),(.019,.1222,ink,.0013),(-.015,.1219,ink,.0011)]:
    band('Flywheel polished concentric land',(x+h,0,Z),r-w,r,.0016,m,ax,128)
for i in range(6):
    angle=(i+.2)*pi/3
    vs=[]; fs=[]; nn=18; ns=20
    for j in range(nn):
        t=j/(nn-1);r=.021+.086*t;a=angle+.35*sin(pi*.74*t)
        wd=.014*(1-t)+.005*t+.002*cos(pi*t)**2
        for k in range(ns):
            b=k*2*pi/ns
            y=r*cos(a)-sin(a)*wd*cos(b); z=Z+r*sin(a)+cos(a)*wd*cos(b)
            vs.append((x+.006*cos(t*pi)+(.009+.002*cos(t*pi))*sin(b),y,z))
    fs.append(tuple(reversed(range(ns))))
    for j in range(nn-1):
        for k in range(ns):fs.append((j*ns+k,j*ns+(k+1)%ns,(j+1)*ns+(k+1)%ns,(j+1)*ns+k))
    fs.append(tuple(range((nn-1)*ns,nn*ns)))
    mesh('Swept cast spoke',vs,fs,iron)
    ps=[]
    for j in range(30):
        t=j/29;r=.049+.043*t;a=angle+.35*sin(pi*.74*((r-.021)/.086))
        ts=(r-.021)/.086
        ps.append((x+.006*cos(ts*pi)+(.009+.002*cos(ts*pi))+.0003,r*cos(a),Z+r*sin(a)))
    tube('Fine gold wheel spoke detail',ps,.00062,ink,2)
screw('Central axle cap',(.371,0,Z),ax,.012,bright,ang=.3)
for i in range(28):
    t=i*2*pi/28
    rod('Hub cap fluting',(.358,.016*cos(t),Z+.016*sin(t)),(.365,.016*cos(t),Z+.016*sin(t)),.0010,gold,10,.00015)
# Left head mechanics: faceplate, needle and presser bar, spring, stop lever.
# x-negative end receives a scalloped nickel service cover.
def badge(n,p,ax,form,mat,th,bev=.0015):
    B=Vector(ax).normalized(); U=B.cross(Vector((0,0,1))).normalized();V=B.cross(U)
    # Input vertical coordinate is z for horizontal surface normals.
    v=[]
    for d in [-th/2,th/2]:
        for u,h in form:v.append(Vector(p)+U*u-V*h+B*d)
    N=len(form);f=[tuple(reversed(range(N))),tuple(range(N,2*N))]
    f.extend((i,(i+1)%N,(i+1)%N+N,i+N) for i in range(N))
    o=mesh(n,v,f,mat,False,uv=[[(v[x].dot(U)*8+.5,v[x].z*5) for x in poly] for poly in f])
    bevel(o,bev,3)
    return o
contour=[(.037,-.051),(.030,-.067),(.015,-.071),(-.021,-.067),(-.033,-.056),(-.036,-.024),(-.028,.017),(-.029,.044),(-.037,.057),(-.026,.065),(-.009,.064),(.018,.056),(.036,.041),(.038,.014),(.029,-.023)]
badge('Formed nickel needle service plate',(-.292,0,.300),(-1,0,0),contour,steel,.015)
for zz,yy in [(.251,-.016),(.346,.009)]:
    screw('Head retention screw',(-.300,yy,zz),(-1,0,0),.0067,ang=zz*39)
for dx in range(7):
    A=dx*.12
    ps=[(-.3001, .016+.020*cos(1.10+j/24*3.65)*(.95-dx*.075), .305+.041*sin(1.10+j/24*3.65)*(.95-dx*.07)) for j in range(25)]
    tube('Etched scallop on faceplate',ps,.00030,bright,2)
def ring_xy(n,p,r,m,w=.0018):
    tube(n,[(p[0]+r*cos(j*pi/32),p[1]+r*sin(j*pi/32),p[2]) for j in range(64)],w,m,2,True)
X=-.255;Y=-.024
rod('Needle Bar', (X,Y,.131),(X,Y,.273),.0064,shiny,48,.001)
rod('Needle-bar oil bush', (X,Y,.239),(X,Y,.258),.0121,steel,48,.001)
rod('Needle chuck lower ferrule',(X,Y,.128),(X,Y,.148),.0103,steel,48,.0013)
screw('Needle chuck retaining screw',(X,Y-.009,.141),(0,-1,0),.0045,ang=.76)
rod('Needle shank',(X,Y,.103),(X,Y,.133),.00163,steel,24,.00023)
rod('Needle point',(X,Y,.091),(X,Y,.105),.00115,shiny,20,.00021)
tube('Needle guide mount',[(X,Y,.245),(X-.008,Y-.018,.248),(X-.016,Y-.029,.248)],.0047,steel,2)
screw('Thread guide retaining screw',(X-.016,Y-.031,.248),(0,-1,0),.0043,ang=.6)
tube('Needle guide hook',[(X-.013,Y-.034,.248),(X-.017,Y-.038,.237),(X-.016,Y-.035,.232),(X-.009,Y-.033,.232),(X-.008,Y-.034,.236)],.0016,steel,3)
XP=-.234;YP=.020
rod('Presser plunger',(XP,YP,.101),(XP,YP,.264),.0065,shiny,44,.001)
rod('Pressure-bar guide sleeve',(XP,YP,.202),(XP,YP,.244),.0095,iron,44,.001)
helix=[(XP+.0103*cos(t),YP+.0103*sin(t),.188+t/(20*pi)*.042) for t in np.linspace(0,20*pi,429)]
tube('Pressure spring',helix,.0013,steel,2)
tube('Lifter thumb lever',[(XP,YP+.003,.212),(XP+.001,YP+.026,.207),(XP+.001,YP+.050,.208),(XP+.013,YP+.066,.212),(XP+.023,YP+.074,.217),(XP+.033,YP+.071,.219)],.0043,steel,3)
for x0 in [-.274,-.249]:
    p=(x0,-.030,.0875)
    o=box('Open toe on forged presser foot',p,(.009,.051,.0075),shiny,.0027)
    o.rotation_euler.y=-.04
    o=box('Upturned presser toe',(x0,-.057,.090),(.009,.014,.0065),shiny,.0026)
    o.rotation_euler.x=-.32
box('Presser foot heel',(-.259,-.001,.090),(.037,.020,.0105),steel,.0031)
tube('Forged articulated ankle',[(-.249,.004,.094),(XP,YP,.099),(XP,YP,.115)],.0079,shiny)
# Throat plates, true channels between two bars of stippled feed teeth.
for x2,w,cy,d in [(-.299,.046,-.005,.126),(-.208,.053,-.005,.126),(-.255,.041,-.052,.031),(-.255,.041,.046,.032)]:
    box('Bedded bright throat plate',(x2,cy,.0804),(w,d,.0045),steel,.00195)
for dx in [-.010,.010]:
    for i in range(12):
        o=box('Individual serrated feed-dog',(-.255+dx,-.038+i*.0062,.082),(.010,.0030,.0032),iron,.00065)
        o.rotation_euler.x=.17
for p in [(-.303,-.043,.083),(-.235,.043,.083),(-.203,-.043,.083)]:
    screw('Countersunk plate fixing',p,(0,0,1),.0047,ang=p[0]*43)
for i,L in enumerate([.030,.039,.030,.041,.031]):
    y=-.054+i*.007
    tube('Etched seam alignment ruler',[(-.208,y,.0827),(-.208+L*.60,y,.0827)],.00032,iron,1)
# Thread management: resilient tension disks, thumb nut, winding bobbin, top supply spool.
tx=-.191;tz=.329
for j,(ya,yb,r,m) in enumerate([(-.047,-.066,.020,black),(-.066,-.075,.017,steel),(-.075,-.080,.016,shiny),(-.080,-.083,.015,gold),(-.083,-.088,.016,shiny),(-.088,-.098,.013,bright),(-.098,-.106,.011,black)]):
    rod('Stacked tension clutch disk',(tx,ya,tz),(tx,yb,tz),r,m,60,.0008)
for i in range(44):
    A=2*pi*i/44
    rod('Tension nut diamond grip',(tx+.0128*cos(A),-.089,tz+.0128*sin(A)),(tx+.0130*cos(A+.09),-.098,tz+.0130*sin(A+.09)),.00063,gold,8)
screw('Tension shaft adjustment',(tx,-.108,tz),(0,-1,0),.0048,ang=.6)
hook=[(tx+.022*cos(t),-.074,tz+.021*sin(t)) for t in np.linspace(-1.2,3.0,43)]
tube('Check spring loop',hook,.0014,steel,3)
bob=(.250,-.076,.199)
rod('Bobbin winder swivel base',(.222,-.028,.203),(.222,-.073,.203),.017,black,48,.0015)
ps=[(.222,-.071,.203),(.240,-.076,.188),(.260,-.076,.195),(.279,-.071,.230),(.291,-.065,.246)]
tube('Articulated winder arm',ps,.0079,iron,3)
rod('Friction tire hub',(.286,-.063,.239),(.307,-.063,.239),.019,steel,48,.001)
band('Winder aged rubber tire',(.299,-.063,.239),.016,.022,.011,felt,ax,72)
for x3 in [.246,.270]:
    rod('Filling bobbin end disc',(x3-.001,-.082,.209),(x3+.001,-.082,.209),.0125,steel,48,.00048)
rod('Bobbin tube',(.242,-.082,.209),(.274,-.082,.209),.0049,shiny,36,.0003)
for i in range(6):
    a=2*pi*i/6
    sphere('Bobbin spool piercing',(.2712,-.082+.008*cos(a),.209+.008*sin(a)),(.0005,.0016,.0016),dark,12,8)
screw('Winder knuckle screw',(.221,-.087,.203),(0,-1,0),.009,ang=-.31)
# Stitch regulator is engraved and unnumbered; handle position is purely visual.
form=[(-.019,-.038),(-.008,-.045),(.007,-.045),(.020,-.033),(.022,.025),(.012,.038),(-.012,.038),(-.022,.028)]
badge('Curved stitch regulator bezel',(.196,-.048,.261),(0,-1,0),form,gold,.006)
box('Recessed regulator track',(.196,-.052,.260),(.007,.003,.048),dark,.003)
for i in range(8):
    p=.231+.009*i
    tube('Regulator scale mark',[(.205,-.0524,p),(.214 if i%2==0 else .211,-.0524,p)],.00053,bright,2)
screw('Regulator slotted fixing',(.196,-.0523,.293),(0,-1,0),.0049,gold,ang=.4)
rod('Stitch setting knob',(.196,-.051,.255),(.196,-.068,.255),.0105,black,42,.001)
for i in range(20):
    a=2*pi*i/20;x2=.196+.0103*cos(a);z2=.255+.0103*sin(a)
    rod('Dial grip',(x2,-.055,z2),(x2,-.064,z2),.00085,iron,8)
screw('Stitch setting cap',(.196,-.069,.255),(0,-1,0),.0062,bright,ang=-.45)
# Opposite shoulder access plate, oiling nipples and top polished-thread hardware.
p=[(.029*cos(i*2*pi/56),.048*sin(i*2*pi/56)) for i in range(56)]
badge('Rear elliptic crank inspection door',(.202,.051,.264),(0,1,0),p,iron,.006)
q=[(.202+.024*cos(i*2*pi/64),.0546,.264+.042*sin(i*2*pi/64)) for i in range(64)]
tube('Rear cover bright rolled seam',q,.0010,gold,2,True)
for z in [.228,.300]:screw('Oiling door pivot',(.202,.055,z),(0,1,0),.0044,steel,ang=z*41)
sx=.041;sy=.005
for rp,tr,z,m in [(.020,.003,.449,black),(.020,.004,.453,felt),(.020,.005,.457,end),(.019,.005,.472,end),(.007,.003,.477,steel)]:
    rod('Thread spool hardware',(sx,sy,z-tr/2),(sx,sy,z+tr/2),rp,m,64,.001)
rod('Spool core',(sx,sy,.457),(sx,sy,.473),.012,end,64,.0015)
def winding(i):
    t=i/1440; a=2*pi*48*t; w=2*abs((48*t/13)%2-1)-1
    r=.0138+.0036*t+.00013*sin(a*2)
    return (sx+r*cos(a),sy+r*sin(a),.4640+w*.0048)
tube('Continuous crossed oxblood spool winding',[winding(i) for i in range(1441)],.00071,thread,1)
for gx,gz in [(-.105,.437),(-.199,.417)]:
    rod('Oiling point brass rim',(gx,0,gz-.010),(gx,0,gz),.006,bright,36,.001)
    rod('Oiling port shadow core',(gx,0,gz-.001),(gx,0,gz+.0002),.003,dark,28)
tube('Upper wire thread eyelet',[(-.152,-.003,.418),(-.153,-.011,.438),(-.153,-.018,.441),(-.153,-.024,.437),(-.153,-.023,.431),(-.152,-.014,.431)],.00165,steel,3)
tube('Worker thread run from spool to needle',[(sx-.015,-.004,.468),(-.057,-.015,.446),(-.145,-.019,.436),(-.168,-.043,.421),(-.180,-.059,.401),(-.185,-.066,.380),(-.185,-.070,.359),(-.177,-.077,.345),(-.175,-.092,.335),(-.179,-.092,.319),(-.194,-.087,.313),(-.211,-.075,.299),(-.240,-.058,.259),(-.266,-.057,.233),(-.254,-.027,.165),(-.254,-.025,.095),(-.273,-.032,.087),(-.296,-.036,.083)],.00078,thread,2)

# Normalize orientation and preserve GLB color/geometry. Recalculate outside-facing normals on
# closed pieces before aggregation; per material batching keeps Godot draw overhead low.
def bake():
    import bmesh
    bymat={}
    dg=bpy.context.evaluated_depsgraph_get()
    new=[]
    for o in ART:
        ev=o.evaluated_get(dg)
        d=bpy.data.meshes.new_from_object(ev,preserve_all_data_layers=True,depsgraph=dg)
        d.transform(o.matrix_world)
        if not len(d.vertices):
            bpy.data.meshes.remove(d);continue
        if o.type=='MESH':
            bm=bmesh.new();bm.from_mesh(d)
            bmesh.ops.recalc_face_normals(bm,faces=list(bm.faces));bm.to_mesh(d);bm.free()
        ob=bpy.data.objects.new(o.name,d);sc.collection.objects.link(ob); new.append(ob)
        bymat.setdefault(d.materials[0],[]).append(ob)
    for o in ART:bpy.data.objects.remove(o,do_unlink=True)
    final=[]
    for mat,group in bymat.items():
        bpy.ops.object.select_all(action='DESELECT')
        for ob in group:ob.select_set(True)
        bpy.context.view_layer.objects.active=group[0]
        if len(group)>1:bpy.ops.object.join()
        group[0].name=mat.name
        final.append(group[0])
    bpy.ops.object.select_all(action='DESELECT')
    for ob in final:ob.select_set(True)
    return final
final=bake()
bpy.ops.export_scene.gltf(filepath=str(OUT/'asset.glb'),export_format='GLB',use_selection=True,
    export_yup=True,export_cameras=False,export_lights=False,export_animations=False,export_apply=False)
raw=(OUT/'asset.glb').read_bytes()
assert raw[:4]==b'glTF' and struct.unpack_from('<II',raw,4)==(2,len(raw))
l,typ=struct.unpack_from('<II',raw,12); assert typ==0x4E4F534A
g=json.loads(raw[20:20+l])
minb=[float('inf')]*3;maxb=[float('-inf')]*3;tri=0
for node in g['nodes']:
    assert 'camera' not in node and 'matrix' not in node
    assert node.get('translation',[0,0,0])==[0,0,0]
    assert node.get('rotation',[0,0,0,1])==[0,0,0,1]
    assert node.get('scale',[1,1,1])==[1,1,1]
    for p in g['meshes'][node['mesh']]['primitives']:
        assert p.get('mode',4)==4 and 'NORMAL' in p['attributes']
        a=g['accessors'][p['attributes']['POSITION']]
        minb=[min(x,y) for x,y in zip(minb,a['min'])];maxb=[max(x,y) for x,y in zip(maxb,a['max'])]
        tri+=g['accessors'][p['indices']]['count']//3
assert abs(minb[1])<1e-6 and abs(minb[0]+maxb[0])<1e-5 and abs(minb[2]+maxb[2])<1e-5
assert not g.get('extensionsRequired') and all('bufferView' in i for i in g.get('images',[]))
meta=dict(slug='06-sewing',bounds_min=[round(x,6) for x in minb],bounds_max=[round(x,6) for x in maxb],
    triangles=tri,materials=len(g['materials']), lights=[], attribution='乌木庄园 · Dot 06-sewing 工位原创',
    known_limitations=['静态桌上机头与底座；未包含场景现有桌子、踏板机架或布匹。','无骨骼、碰撞体或转动动画。','预览为独立 CPU Cycles 检查，不等于正式场景内 Godot 灯光。'])
(OUT/'asset.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('GLB VERIFIED',meta,flush=True)
if '--no-render' in sys.argv: sys.exit(0)

# Import the actual exported asset for previews, not the pre-export working geometry.
bpy.ops.object.select_all(action='SELECT');bpy.ops.object.delete(use_global=False)
bpy.ops.import_scene.gltf(filepath=str(OUT/'asset.glb'))
bg=material('Neutral warm grey cyclorama',(.105,.095,.084),.82)
box('Preview ground',(0,0,-.012),(200,200,.023),bg,0,False)
sc.render.engine='CYCLES';sc.cycles.device='CPU';sc.render.threads_mode='FIXED';sc.render.threads=3
sc.cycles.samples=16;sc.cycles.use_denoising=True
sc.render.resolution_x=1080;sc.render.resolution_y=810;sc.render.resolution_percentage=100
sc.render.image_settings.file_format='PNG'
sc.world=bpy.data.worlds.new('Warm gray ambient')
sc.world.use_nodes=True;sc.world.node_tree.nodes['Background'].inputs[0].default_value=(.39,.43,.50,1)
sc.world.node_tree.nodes['Background'].inputs[1].default_value=.30
sc.view_settings.view_transform='AgX'
def light(n,p,target,power,color,shape,x,y):
    d=bpy.data.lights.new(n,'AREA'); d.energy=power;d.shape=shape;d.size=x
    if shape=='RECTANGLE':d.size_y=y
    d.color=color
    o=bpy.data.objects.new(n,d);sc.collection.objects.link(o);o.location=p
    o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
light('Window from left',(-.87,-1.18,1.28),(0,0,.18),67,(1,.83,.65),'RECTANGLE',.70,.93)
light('Cool high rear reflector',(.70,.65,1.25),(0,0,.22),89,(.64,.78,1),'RECTANGLE',.55,.57)
light('Long specular softbox',(.54,-.73,.62),(0,0,.25),31,(1,.92,.80),'RECTANGLE',.25,.69)
light('Rear bounce',(-.52,.84,.81),(0,0,.23),37,(1,.77,.56),'RECTANGLE',.53,.87)
d=bpy.data.cameras.new('Product inspection');o=bpy.data.objects.new('Product inspection',d);sc.collection.objects.link(o);sc.camera=o
d.type='ORTHO'
for name,pos,target,scale in [
    ('01-front',(0,-1.53,.43),(0,0,.223),.92),
    ('02-three-quarter',(1.11,-1.48,1.02),(0,0,.211),1.03),
    ('03-back',(-.65,1.52,.73),(0,0,.21),.99),
    ('04-needle-detail',(-.72,-.86,.42),(-.222,-.037,.21),.47)
]:
    o.location=pos;o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
    d.ortho_scale=scale;sc.render.filepath=str(PRE/(name+'.png'))
    bpy.ops.render.render(write_still=True)
    print('RENDER SAVED',name,flush=True)
