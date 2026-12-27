"""Ebony Manor: original 1920s brass tea trolley. Blender 4.5 / Python bpy.
Run this script without arguments: creates GLB, metadata and optional renders.
Blender XY floor, +Z up, front -Y (exports as glTF +Z).
"""
import bpy, math, mathutils, pathlib, struct, json, os, random, numpy as np
from math import sin,cos,pi,sqrt
from mathutils import Vector
root=pathlib.Path(__file__).resolve().parent.parent
for d in ('delivery','preview','scratch'): (root/d).mkdir(exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
random.seed(42)
def mat(name,color,metal=0,rough=.4):
 m=bpy.data.materials.new(name);m.diffuse_color=(*color,1);m.use_nodes=True
 bs=m.node_tree.nodes.get('Principled BSDF')
 bs.inputs['Base Color'].default_value=(*color,1);bs.inputs['Metallic'].default_value=metal;bs.inputs['Roughness'].default_value=rough
 return m
brass=mat('01 Burnished champagne brass',(.40,.214,.060),.88,.34)
edge=mat('02 Hand polished edge brass',(.57,.325,.103),.90,.28)
patina=mat('03 Dark patina in joints',(.155,.086,.035),.79,.41)
rubber=mat('04 Vulcanized wheel treads',(.031,.022,.016),0,.72)
wood=mat('05 Bookmatched dark walnut',(.096,.037,.016),0,.50)
mahogany=mat('06 Walnut endgrain and moulding',(.054,.017,.006),0,.49)
dark=mat('07 Ebonized inlay',(.012,.006,.004),0,.38)
holly=mat('08 Pale holly stringing',(.29,.113,.035),0,.39)
ivory=mat('09 Warm glazed bone china',(.74,.66,.48),0,.22)
green=mat('10 Fir green underglaze',(.024,.097,.079),.08,.24)
tea=mat('11 Poured black tea',(.075,.025,.007),.04,.16)
silver=mat('12 Satin nickel silver',(.54,.48,.37),.84,.26)
fabric=mat('13 Natural oat linen',(.58,.467,.32),0,.86)
thread=mat('14 Flax and rust selvedge',(.265,.074,.034),0,.82)
twist=mat('15 Unbleached seam',(.78,.65,.44),0,.79)
glass=mat('16 Cut bottle glass',(.76,.67,.49),.0,.118)
glass.node_tree.nodes.get('Principled BSDF').inputs['Transmission Weight'].default_value=.68
glass.node_tree.nodes.get('Principled BSDF').inputs['IOR'].default_value=1.46
whisky=mat('17 Amber bottle lower facets',(.37,.104,.019),.07,.14)
whisky.node_tree.nodes.get('Principled BSDF').inputs['Transmission Weight'].default_value=.32
ice=mat('18 Facet highlights opaque',(.38,.327,.235),.24,.16)
net=wood.node_tree;n=1024
rng=np.random.default_rng(62)
Y,X=np.mgrid[0:n,0:n].astype(np.float32)/n
M=np.abs(Y-.5)*2
W=M+.019*np.sin(6*X+5*M)+.012*np.sin(13*X+10*M)+.008*np.sin(25*X+13*M)+.004*np.sin(44*X+19*M)+.008*np.sin(10*X-21*M)
F=(np.sin(W*2*pi*39)+.47*np.sin(W*2*pi*103)+.21*np.sin(W*2*pi*203))
F=.47+.22*F+.11*np.sin((M+.02*np.sin(X*8))*17)+.025*rng.standard_normal((n,n)).astype(np.float32)
F=np.maximum(.10,F); pores=np.maximum(0,np.sin(W*2*pi*146)-.83)*(.45+.55*np.sin(X*960+M*70)**2)
F=F*(1-.28*pores)
tmp=np.ones((n,n,4),np.float32)
for i,(base,slope) in enumerate(((.011,.178),(.004,.067),(.002,.027))):
 lin=base+slope*F
 tmp[:,:,i]=np.where(lin<=.0031308,12.92*lin,1.055*lin**(1/2.4)-.055) # byte image expects sRGB
img=bpy.data.images.new('Walnut color - authored linear',width=n,height=n,alpha=True)
img.pixels.foreach_set(tmp.ravel()); img.filepath_raw=str(root/'scratch'/'walnut_color.png');img.file_format='PNG'; img.save();img.pack()
tex=net.nodes.new('ShaderNodeTexImage');tex.image=img
net.links.new(tex.outputs['Color'],net.nodes.get('Principled BSDF').inputs['Base Color'])
# Original micro-weave normal, tile with per-panel UV in the mesh.
n=256
v,u=np.mgrid[0:n,0:n].astype(np.float32)/n
h=(np.cos(u*2*pi*32)*(.65+.35*np.cos(v*2*pi*16))+
   np.cos(v*2*pi*32)*(.65-.35*np.cos(u*2*pi*16)))*.07
gx=np.roll(h,-1,axis=1)-np.roll(h,1,axis=1);gy=np.roll(h,-1,axis=0)-np.roll(h,1,axis=0)
ln=np.sqrt(1+gx**2+gy**2)
tmp=np.ones((n,n,4),np.float32);tmp[:,:,0]=.5-.5*gx/ln;tmp[:,:,1]=.5-.5*gy/ln;tmp[:,:,2]=.5+.5/ln
ni=bpy.data.images.new('Linen bump - authored tangent normal',width=n,height=n,alpha=True,is_data=True)
ni.colorspace_settings.name='Non-Color'; ni.pixels.foreach_set(tmp.ravel());ni.filepath_raw=str(root/'scratch'/'linen_normal.png');ni.file_format='PNG';ni.save();ni.pack()
fnet=fabric.node_tree;ftex=fnet.nodes.new('ShaderNodeTexImage');ftex.image=ni
nm=fnet.nodes.new('ShaderNodeNormalMap');nm.inputs['Strength'].default_value=.44;fnet.links.new(ftex.outputs['Color'],nm.inputs['Color']);fnet.links.new(nm.outputs['Normal'],fnet.nodes.get('Principled BSDF').inputs['Normal'])
def mesh(name,v,f,m,smooth=False,uv=None,midx=None):
 me=bpy.data.meshes.new(name);me.from_pydata(v,[],f);me.update()
 o=bpy.data.objects.new(name,me);scene.collection.objects.link(o)
 for mm in m if isinstance(m,list) else [m]: me.materials.append(mm)
 for p in me.polygons:
  p.use_smooth=smooth
  if midx is not None:p.material_index=midx[p.index]
 if uv:
  layer=me.uv_layers.new(name='UV0')
  for j,l in enumerate(me.loops): layer.data[j].uv=uv[l.vertex_index]
 return o
def box(name,xyz,dim,m,b=.004):
 bpy.ops.mesh.primitive_cube_add(size=1,location=xyz);o=bpy.context.object;o.name=name;o.dimensions=dim
 bpy.ops.object.transform_apply(location=False,rotation=False,scale=True);o.data.materials.append(m)
 if b:
  mod=o.modifiers.new('Machined edge','BEVEL');mod.width=b;mod.segments=3
  wn=o.modifiers.new('Face-weighted normals','WEIGHTED_NORMAL');wn.keep_sharp=True
 return o
def lathe(name,xy,z,p,m,N=36,smooth=True,axis='Z',facets=0,ir=None):
 v=[];uv=[]
 for j,(r,ht) in enumerate(p):
  for i in range(N):
   a=2*pi*i/N;rr=r*(1+facets*cos(a*(N//2)))
   x,y=rr*cos(a),rr*sin(a)
   if axis=='Z': v.append((xy[0]+x,xy[1]+y,z+ht))
   elif axis=='Y': v.append((xy[0]+x,xy[1]+ht,z-y))
   else: v.append((xy[0]+ht,xy[1]+x,z+y))
   uv.append((i/N,j/(len(p)-1)))
 f=[tuple(range(N-1,-1,-1))]
 for j in range(len(p)-1):
  for i in range(N):
   a=j*N+i;b=j*N+(i+1)%N; f.append((a,b,b+N,a+N))
 f.append(tuple(range(len(v)-N,len(v))))
 o=mesh(name,v,f,m,smooth,uv)
 o.data.polygons[0].use_smooth=False;o.data.polygons[-1].use_smooth=False
 if ir:
  for poly in o.data.polygons[1:-1]: poly.material_index=ir((poly.index-1)//N,(poly.index-1)%N)
 return o
def tube(name,pts,r,m,n=8,closed=False):
 v=[];uv=[];k=len(pts)
 for i,p in enumerate(pts):
  p=Vector(p);prev=Vector(pts[(i-1)%k] if closed or i>0 else pts[i]);nxt=Vector(pts[(i+1)%k] if closed or i<k-1 else pts[i]);t=(nxt-prev).normalized()
  basis = (Vector((0,0,1)) if abs(t.z)<.95 else Vector((0,1,0)))
  a=t.cross(basis).normalized();b=t.cross(a)
  for j in range(n):
   ang=j*2*pi/n;v.append(tuple(p+r*(a*cos(ang)+b*sin(ang))));uv.append((i/max(1,k-1),j/n))
 f=[] if closed else [tuple(range(n-1,-1,-1))]
 for i in range(k if closed else k-1):
  for j in range(n): f.append((i*n+j,i*n+(j+1)%n,((i+1)%k)*n+(j+1)%n,((i+1)%k)*n+j))
 if not closed:f.append(tuple(range((k-1)*n,k*n)))
 o=mesh(name,v,f,m,True,uv)
 if not closed:o.data.polygons[0].use_smooth=False;o.data.polygons[-1].use_smooth=False
 return o
def line(name,a,b,r,m,n=12):return tube(name,[a,b],r,m,n)
def rounded(W,D,R,n=12):
 return [(sx*(W/2-R)+R*cos(a*pi/2+j*pi/(2*n)),sy*(D/2-R)+R*sin(a*pi/2+j*pi/(2*n)))
  for a,(sx,sy) in enumerate(((1,1),(-1,1),(-1,-1),(1,-1))) for j in range(n+1)]
def tablemesh(name,levels,m):
 v=[];uv=[]
 for h,w,d,r in levels:
  for x,y in rounded(w,d,r):
   v.append((x,y,h));uv.append((.5+x/1.15,.5+y/.63))
 n=len(v)//len(levels)
 f=[tuple(range(n-1,-1,-1))]
 for i in range(len(levels)-1):
  for j in range(n): f.append((i*n+j,i*n+(j+1)%n,(i+1)*n+(j+1)%n,(i+1)*n+j))
 f.append(tuple(range(len(v)-n,len(v))))
 o=mesh(name,v,f,m,True,uv)
 for p in (o.data.polygons[0],o.data.polygons[-1]): p.use_smooth=False
 return o
def ring(name,xy,z,r,rad,m,N=44):
 return tube(name,[(xy[0]+r*cos(i*2*pi/N),xy[1]+r*sin(i*2*pi/N),z) for i in range(N)],rad,m,8,True)
# Two full structural trays, bevel laminations, bookmatch surfaces, contrasting inlay.
for idx,Z in enumerate((.363,.856),1):
 W=1.06;D=.499
 tablemesh(f'Tray {idx} carved walnut apron',[(Z-.066,W-.035,D-.034,.063),(Z-.061,W-.019,D-.018,.071),(Z-.049,W-.012,D-.013,.069),(Z-.044,W-.027,D-.027,.061),(Z-.025,W-.016,D-.016,.068),(Z-.020,W,D,.072),(Z-.008,W,D,.074),(Z,W-.015,D-.014,.069)],mahogany)
 tablemesh(f'Tray {idx} bookmatched top',[(Z-.003,W-.040,D-.039,.061),(Z+.000,W-.039,D-.038,.061),(Z+.001,W-.040,D-.039,.061)],wood)
 for tier,m,inc,rad in ((-.059,holly,.022,.002),(-.046,dark,.018,.003),(-.011,brass,.001,.0022),(.001,holly,.072,.00135),(.001,dark,.084,.00155),(.001,edge,.092,.0008)):
  tube(f'Tray {idx} border {tier}/{inc}',[(x,y,Z+tier) for x,y in rounded(W-inc,D-inc,.065,8)],rad,m,6,True)
 # Retaining gallery rail with turned supports, clear service opening on front.
 for y in (-.221,.221):
  for x in (-.447,-.295,-.148,0,.148,.295,.447):
   if y<0 and abs(x)<.17: continue
   lathe(f'Tray {idx} cast gallery post',(x,y),Z,[(.011,0),(.012,.003),(.010,.006),(.006,.008),(.0045,.022),(.007,.030),(.008,.036),(.006,.040)],brass,16)
  for zoff,rad in ((.037,.0043),(.020,.0023)):
   for x1,x2 in ([(-.447,-.198),(.198,.447)] if y<0 else [(-.447,.447)]):
    line('Drawn brass gallery bar',(x1,y,Z+zoff),(x2,y,Z+zoff),rad,edge)
 for side in (-1,1):
  for zoff,rad in ((.037,.0043),(.020,.0023)):
   x=side*.447
   pts=[(x+side*.038*sin(pi*t/20),-.221+.442*t/20,Z+zoff) for t in range(21)]
   tube('Swept brass gallery return',pts,rad,edge,12)
  for x,y in [(side*.447,.105),(side*.447,-.105)]:
   lathe('Turned end gallery pedestal',(x+side*.026,y),Z,[(.009,0),(.01,.003),(.006,.007),(.004,.022),(.006,.032),(.008,.037)],brass,20)
 # Oval hand chased aprons, washer/screw fixings
 for s in (-1,1):
  for x in (-.42,.42):
   o=box('Apron saddle plate',(x,s*.242,Z-.037),(.054,.007,.034),patina,.004)
   for dx in (-.014,.014):
    lathe('Slotted brass apron fastener',(x+dx,s*.245),Z-.037,[(.005,0),(.0048,.002)],edge,20,True,'Y')
    box('Recessed cut slot',(x+dx,s*.248,Z-.037),(.006,.0009,.0013),dark,.00025)
# Four structural walnut/fluted brass columns
for x in (-.435,.435):
 for y in (-.204,.204):
  lathe('Solid turned stanchion core',(x,y),0,[(.018,.133),(.022,.153),(.022,.172),(.016,.182),(.016,.283),(.023,.31),(.024,.353),(.026,.366),(.017,.385),(.015,.418),(.014,.521),(.014,.703),(.018,.780),(.024,.796),(.024,.843)],mahogany,40)
  for z in (.155,.183,.287,.310,.355,.384,.404,.756,.784,.832):
   lathe('Cast knuckle and ferrule',(x,y),z,[(.017,-.009),(.022,-.008),(.022,-.005),(.020,-.004),(.019,.002),(.021,.004),(.020,.007),(.017,.009)],brass,18)
  for i in range(8):
   a=i*pi/4; pts=[(x+.0138*cos(a),y+.0138*sin(a),z) for z in (.420,.485,.645,.716)]
   tube('Fine fluting inlay',pts,.00125,holly,6)
  # Wheel swivel vertical portions with retainer bolts
  lathe('Short caster swivel',(x,y),0,[(.027,.126),(.027,.129),(.018,.132),(.018,.151),(.023,.152),(.023,.158)],brass,36)
# Four mixed-scale spoked wheels in fork. Rt. pair slightly smaller but grounded.
for x,R in ((-.424,.112),(.424,.082)):
 for yy in (-.204,.204):
  y=yy+(.022 if yy>0 else -.022);z=R
  # outer tire has radiused cross-section and narrow witness groove
  for r,w,m,nam in ((R,.023,rubber,'Tapered treated rubber tyre'),(R-.010,.016,brass,'Rolled brass rim'),(R-.014,.020,edge,'Beaded bright brass rim')):
   p=[(r-.009,-w/2+.002),(r-.005,-w/2),(r-.002,-w/2),(r,-w/2+.004),(r,w/2-.004),(r-.002,w/2),(r-.006,w/2),(r-.009,w/2-.002)]
   # closed annular profile, omit caps so inner spokes visible
   V=[];F=[];N=48
   for rr,hy in p:
    for j in range(N):
     a=j*2*pi/N;V.append((x+rr*cos(a),y+hy,z-rr*sin(a)))
   for i in range(len(p)):
    for j in range(N):F.append((i*N+j,i*N+(j+1)%N,((i+1)%len(p))*N+(j+1)%N,((i+1)%len(p))*N+j))
   mesh(nam,V,F,m,True)
  for s in (-1,1):
   for rr in (R-.0038,R-.0085):
    tube('Circular tread seam',[(x+rr*cos(j*pi/24),y+s*.0115,z+rr*sin(j*pi/24)) for j in range(48)],.00055,patina,5,True)
  for j in range(10):
   a=j*2*pi/10
   for s in (-1,1):
    pts=[(x+r*cos(a+tw*s),y+dy*s,z+r*sin(a+tw*s)) for r,tw,dy in ((.020,.13,.006),(.031,.12,.004),(.052,.074,.003),(R-.019,.008, .0035),(R-.013,0,.005))]
    tube('Tapered paired wire spoke',pts,.00245,brass,6)
  lathe('Wheel bearing',(x,y),z,[(.017,-.028),(.023,-.024),(.022,-.019),(.015,-.012),(.017,0),(.015,.012),(.022,.019),(.023,.024),(.016,.028)],brass,40,True,'Y')
  for s in (-1,1):
   lathe('Axle domed cap',(x,y+s*.027),z,[(.012,-.003),(.012,.001),(.010,.004),(.006,.006)],edge,32,True,'Y')
   dz=.167 if x<0 else .146
   pts=[(x-.011,yy,z+dz-z),(x-.004,y+s*.016,z+.046),(x+.005,y+s*.022,z+.023),(x,y+s*.022,z)]
   tube('Forged wheel fork',pts,.0075,patina,12)
# Negative X end handle and handgrip. X min -0.649; balance with end bumper to X +0.649.
for s in (-1,1):
 y=.201*s
 tube('Cast handle rising sweep',[(-.463-.170*sin(t*pi/2),y,.839+.194*t) for t in [i/24 for i in range(25)]],.0085,brass,14)
 lathe('Handle fixing cap',(-.465,y),.846,[(.022,-.017),(.022,-.013),(.019,-.009),(.016,0),(.021,.004)],edge,36)
line('Handle continuous axle',(-.633,-.215,1.033),(-.633,.215,1.033),.0095,edge,16)
lathe('Turned black walnut grip',(-.633,0),1.033,[(.011,-.198),(.015,-.191),(.016,-.174),(.013,-.153),(.012,-.120),(.013,0),(.012,.12),(.013,.153),(.016,.174),(.015,.191),(.011,.198)],mahogany,48,True,'Y')
for s in (-1,1):
 lathe('Button cap on handle',(-.633,s*.217),1.033,[(.008,-.004),(.013,-.002),(.014,.000),(.012,.003),(.008,.004)],edge,28,True,'Y')
 for y in (.171,.184,.198,.212):
  lathe('Grip brass sleeve',(-.633,s*y),1.033,[(.012,-.003),(.016,-.001),(.016,.002),(.013,.004)],edge,30,True,'Y')
for y in (-.171,.171):
 tube('Right end decorative brass bumper',[(.475+.165*sin(i*pi/18),y+.047*cos(i*pi/18),.82+.017*sin(i*pi/18)) for i in range(19)],.008,brass,13)
# Original bone china silhouettes with inward profile and concentric fired bands.
def saucer(x,y,h,stack=False):
 p=[(.007,0),(.036,0),(.039,.002),(.041,.004),(.054,.0045),(.067,.009),(.076,.015),(.078,.018),(.077,.022),(.074,.0225),(.066,.019),(.054,.013),(.043,.011),(.037,.011),(.034,.012),(.005,.012)]
 lathe('Bone china tea saucer',(x,y),h,p,[ivory,green,edge],40,True,ir=lambda i,j:1 if i in (6,10) else 2 if i in (7,8) else 0)
def cup(x,y,h,angle,filled=True):
 p=[(.005,0),(.023,0),(.027,.002),(.027,.006),(.023,.009),(.025,.011),(.033,.019),(.041,.035),(.044,.049),(.044,.052),(.0418,.053),(.04,.051),(.0398,.047),(.037,.032),(.031,.019),(.020,.013),(.004,.012)]
 lathe('Flared china teacup, true interior',(x,y),h,p,[ivory,green,edge],52,True,ir=lambda i,j:2 if i in (9,10) else 1 if i in (7,8) else 0)
 for i in range(18):
  a=i*pi/9
  tube('Gilt hand lined scallops',[(x+r*cos(a+t),y+r*sin(a+t),h+zz) for r,t,zz in ((.0375,-.105,.028),(.0371,-.045,.025),(.037,0,.024),(.0371,.045,.025),(.0375,.105,.028))],.00055,edge,6)
 A=Vector((cos(angle),sin(angle),0))
 pts=[tuple(Vector((x,y,h))+A*r+Vector((0,0,z))) for r,z in ((.042,.043),(.050,.043),(.060,.042),(.067,.037),(.068,.029),(.063,.021),(.054,.017),(.044,.017),(.035,.020))]
 tube('Teacup scrolled handle',pts,.0028,ivory,12)
 if filled:lathe('Tea surface meniscus',(x,y),h,[(.0368,.031),(.037,.033),(.003,.033)],tea,48)
def decanter(x,y,h):
 p=[(.007,0),(.051,0),(.054,.003),(.059,.012),(.061,.020),(.059,.085),(.055,.108),(.046,.121),(.036,.136),(.024,.149),(.022,.158),(.021,.188),(.026,.190),(.027,.195),(.026,.199),(.019,.201),(.018,.197),(.017,.174),(.014,.162),(.006,.155)]
 lathe('Heavy cut glass decanter, faceted shoulder',(x,y),h,p,[glass,whisky,ice],24,False,facets=.038,ir=lambda i,j: 1 if i in (4,5) else 2 if (j%6 in (0,1) and i in (2,3,6,7,8)) else 0)
 for j in range(12):
  a=j*pi/6
  vs=[]
  for zz,r,da in ((.084,.060,0),(.067,.062,-.078),(.031,.064,0),(.067,.062,.078),(.066,.0648,0)):
   vs.append((x+r*cos(a+da),y+r*sin(a+da),h+zz))
  mesh('Individual bevel cut glass lozenge',vs,[(2,1,4),(1,0,4),(0,3,4),(3,2,4)],[whisky,ice,glass],False,midx=[0,1,2,0])
 ring('Decanter gold collar',(x,y),h+.163,.023,.00125,edge)
 lathe('Separate original crystal stopper',(x,y),h,[(.014,.193),(.017,.205),(.022,.209),(.030,.219),(.031,.232),(.021,.243),(.013,.245),(.006,.245)],[ice,glass],16,False,'Z',.06,lambda i,j:1 if j%3!=0 else 0)
h=.857
decanter(.282,.097,h)
for x,y,A in ((-.134,-.090,.4),(.077,-.104,-.18)):
 saucer(x,y,h);cup(x,y,h+.012,A)
# Tea vessel: lidded low dark green stoneware with carved handle and swept silver spout.
x,y=-.258,.091
p=[(.020,0),(.035,0),(.044,.006),(.048,.013),(.063,.031),(.069,.050),(.070,.069),(.065,.089),(.054,.103),(.047,.106),(.044,.109),(.007,.110)]
lathe('Fired dark green tea vessel',(x,y),h,p,[green,ivory,edge],56,True,ir=lambda i,j:2 if i in (1,9) else 0)
lathe('Lid, stepped central brass finial',(x,y),h,[(.042,.108),(.046,.111),(.044,.116),(.036,.12),(.021,.123),(.008,.122)],green,50)
lathe('Lid grip',(x,y),h,[(.007,.122),(.009,.124),(.007,.130),(.014,.133),(.013,.139),(.006,.142)],edge,40)
tube('Tea vessel broad handle',[(x+dx,y,h+zz) for dx,zz in ((-.058,.093),(-.077,.105),(-.095,.102),(-.107,.082),(-.108,.055),(-.099,.037),(-.080,.029),(-.061,.039))],.0065,brass,16)
def spout():
 V=[];N=28
 p=[(.053,.039,.020),(.066,.041,.021),(.078,.048,.019),(.091,.059,.014),(.102,.077,.011),(.116,.101,.009),(.128,.114,.010),(.131,.116,.009),(.130,.115,.0065),(.124,.108,.0057),(.115,.10,.0053)]
 for X,Z,R in p:
  for j in range(N):
   a=j*2*pi/N; V.append((x+X-R*.48*sin(a),y+R*cos(a),h+Z+R*.88*sin(a)))
 F=[]
 for i in range(len(p)-1):
  for j in range(N):F.append((i*N+j,i*N+(j+1)%N,(i+1)*N+(j+1)%N,(i+1)*N+j))
 mesh('Pierced swept spout',V,F,[silver,patina],True,midx=[0 if i//N<8 else 1 for i in range(len(F))])
spout()
# Silver biscuit plate and original ceramic ramekin, placed on lower tray.
h2=.364
for i in range(3):saucer(.278,.065,h2+.009*i)
def dish(x,y):
 p=[(.017,0),(.079,0),(.082,.004),(.083,.008),(.095,.013),(.105,.020),(.109,.024),(.106,.028),(.100,.026),(.088,.018),(.077,.010),(.006,.010)]
 lathe('Turned silver biscuit plate',(x,y),h2,p,[silver,edge],68,True,ir=lambda i,j:1 if i==6 else 0)
 for i in range(36):
  a=i*pi/18
  lathe('Hand rolled rim bead',(x+.100*cos(a),y+.100*sin(a)),h2,[(.0016,.023),(.0019,.025),(.0013,.0264)],edge,8)
dish(-.265,.076)
# Folded linen, true continuous layered cloth with secondary folds, hem and embroidery.
def cloth(x0,y0,z0,L,D,N=32,M=18,ph=0):
 def P(u,v,d=0):
  x=x0+u*L+.004*sin(v*pi)*sin(u*5)
  y=y0+v*D+.004*sin(u*pi)*sin(v*2.9+ph)
  z=z0+(.0028*sin(u*12+ph)*sin(v*pi)**2+.0014*cos(v*7+u*11)+.0038*math.exp(-((u-.90)/.10)**2))*sin(pi*v)+d
  return x,y,z
 v=[P(i/N,j/M) for j in range(M+1) for i in range(N+1)]
 uv=[(i/N*2.8,j/M*1.65) for j in range(M+1) for i in range(N+1)]
 f=[(j*(N+1)+i,j*(N+1)+i+1,(j+1)*(N+1)+i+1,(j+1)*(N+1)+i) for j in range(M) for i in range(N)]
 o=mesh('Hand folded linen panel',v,f,fabric,True,uv);sol=o.modifiers.new('Folded hem thickness','SOLIDIFY');sol.thickness=.0013
 pts=[P(t/30,0) for t in range(30)]+[P(1,t/30) for t in range(30)]+[P(1-t/30,1) for t in range(30)]+[P(0,1-t/30) for t in range(30)]
 tube('Rolled stitched cloth edge',pts,.00145,twist,7,True)
 for para in (.055,.081,.120,.89,.919):
  tube('Woven rust linen stripe',[P(t/24,para,.001) for t in range(25)],.00065,thread,5)
 for i in range(28):
  u=.06+i*.032
  tube('Visible linen saddle stitches',[P(u,.019,.001),P(u+.010,.020,.0012)],.00036,twist,6)
cloth(-.168,-.185,h2+.002,.336,.171)
cloth(-.157,-.181,h2+.008,.321,.162,ph=.6)
cloth(-.172,-.170,h2+.014,.315,.151,ph=1.9)
# Serving spoon with real concavity, miniature support high enough to rest on cloth.
def spoon(x,y,z,a):
 C=cos(a);S=sin(a)
 def P(u,v,w): return (x+u*C-v*S,y+u*S+v*C,z+w)
 V=[P(0,0,.0015)];N=32
 for k in range(1,9):
  r=k/8
  for j in range(N):
   ang=j*2*pi/N;V.append(P(r*.026*cos(ang),r*.014*sin(ang),.0015+.004*r*r))
 F=[(0,1+i,1+(i+1)%N) for i in range(N)]
 for j in range(7):
  for i in range(N):F.append((1+j*N+i,1+(j+1)*N+i,1+(j+1)*N+(i+1)%N,1+j*N+(i+1)%N))
 o=mesh('Silver spoon bowl',V,F,silver,True);o.modifiers.new('Silver wall','SOLIDIFY').thickness=.0012
 tube('Silver spoon forged handle',[P(u,0,w) for u,w in ((.022,.004),(.033,.008),(.056,.012),(.078,.015),(.102,.014),(.117,.012))],.00265,silver,12)
spoon(.072,-.085,h2+.018,2.5)
# Reflect dimensions about rectangle center by translating vertices before export.
bpy.ops.object.select_all(action='DESELECT')
O=list(scene.objects)
for o in O: o.select_set(True)
bpy.context.view_layer.objects.active=O[0]
bpy.ops.object.transform_apply(location=True,rotation=True,scale=True)
# Bake construction modifiers and keep logical assemblies for inspection.
bpy.ops.object.convert(target='MESH')
bpy.context.view_layer.update()
mn=[min(v.co[i] for o in O for v in o.data.vertices) for i in range(3)]
mx=[max(v.co[i] for o in O for v in o.data.vertices) for i in range(3)]
off=Vector((-(mn[0]+mx[0])/2,-(mn[1]+mx[1])/2,-mn[2]))
for o in O:
 for vert in o.data.vertices:vert.co+=off
# Single integrated asset with one draw surface per material; readable separate objects remain in this source.
# The join preserves assigned materials, UV layers, smooth flags and sharp normals.
bpy.ops.object.join()
bpy.context.object.name='05-teacart | brass and walnut, complete'
bpy.context.view_layer.update()
bpy.ops.export_scene.gltf(filepath=str(root/'delivery'/'asset.glb'),export_format='GLB',use_selection=True,export_yup=True,export_cameras=False,export_lights=False,export_materials='EXPORT')
p=root/'delivery'/'asset.glb';data=p.read_bytes(); ln,ct=struct.unpack_from('<I4s',data,12); g=json.loads(data[20:20+ln])
access=g['accessors']; mn=[math.inf]*3;mx=[-math.inf]*3;tri=0
for m in g['meshes']:
 for p in m['primitives']:
  q=access[p['attributes']['POSITION']]
  for i in range(3):mn[i]=min(mn[i],q['min'][i]);mx[i]=max(mx[i],q['max'][i])
  tri+=access[p['indices']]['count']//3 if 'indices' in p else q['count']//3
assert mx[0]-mn[0]<=1.31 and mx[2]-mn[2]<=.63 and mx[1]<=1.25 and abs(mn[1])<1e-6,(mn,mx)
assert all(not (n.get('translation') or n.get('matrix') or n.get('rotation') or n.get('scale')) for n in g['nodes'])
meta={'slug':'05-teacart','bounds_min':mn,'bounds_max':mx,'triangles':tri,'mesh_primitives':sum(len(m['primitives']) for m in g['meshes']),'material_count':len(g['materials']),'lights':[],'attribution':'Ebony Manor project — original geometry and authored procedural maps; see CREDITS.md','known_limitations':['Static prop; wheel and service pieces do not articulate.','Cut-glass body uses partial transmission on one faceted shell, without alpha blending; amber facets remain readable without it. Windows Godot 4.5.1 headless reported opaque glass with refraction disabled; no sorting dependency. The GLB retains KHR_materials_transmission for supporting viewers. The shipped Godot fallback is faceted amber.','Baked wood color and linen tangent normal are original procedural maps; no third-party textures.']}
(root/'delivery'/'asset.json').write_text(json.dumps(meta,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
print('GLB VERIFIED',meta,flush=True)
bpy.ops.wm.save_as_mainfile(filepath=str(root/'scratch'/'teacart.blend'))
if os.environ.get('TEACART_GEOMETRY_ONLY')=='1':raise SystemExit(0)
# Reimport into an empty scene: renders are of exported GLB, not source proxies.
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
bpy.ops.import_scene.gltf(filepath=str(root/'delivery'/'asset.glb'))
scene.render.engine='CYCLES';scene.cycles.device='CPU';scene.cycles.samples=20;scene.cycles.use_denoising=True
scene.render.threads_mode='FIXED';scene.render.threads=3
scene.render.resolution_percentage=100;scene.render.resolution_x=1040;scene.render.resolution_y=1000
scene.world=bpy.data.worlds.new('Warm-neutral studio env');scene.world.use_nodes=True
scene.world.node_tree.nodes['Background'].inputs[0].default_value=(.19,.22,.27,1)
scene.world.node_tree.nodes['Background'].inputs[1].default_value=.23
scene.view_settings.view_transform='AgX'
box('Neutral charcoal sweep',(0,0,-.026),(200,200,.050),mat('Slate preview only',(.048,.043,.037),0,.84),0)
def aim(o,t):o.rotation_euler=(Vector(t)-o.location).to_track_quat('-Z','Y').to_euler()
def area(name,pos,t,energy,sz,color):
 d=bpy.data.lights.new(name,'AREA');o=bpy.data.objects.new(name,d);scene.collection.objects.link(o);o.location=pos;aim(o,t);d.energy=energy;d.shape='DISK';d.size=sz;d.color=color
area('Softbox warm key',(-1.8,-2.6,3.0),(0,0,.60),390,2.25,(1,.82,.65))
area('Softbox cool fill',(2.2,-1.0,1.8),(0,0,.50),175,2.0,(.70,.83,1))
area('Back and brass edge',(0,2.0,2.8),(0,0,.60),460,1.65,(1,.77,.48))
area('Overhead porcelain fill',(0,.25,3),(0,0,.66),80,1.6,(1,.94,.86))
camdata=bpy.data.cameras.new('Review camera'); cam=bpy.data.objects.new('Review camera',camdata);scene.collection.objects.link(cam);scene.camera=cam;camdata.type='ORTHO'
for name,pos,target,scale in [
 ('01-front',(.15,-3.2,1.44),(0,0,.55),1.58),
 ('02-three-quarter',(1.58,-2.42,2.13),(0,0,.55),1.54),
 ('03-back',(-1.5,2.60,1.65),(0,0,.55),1.57),
 ('04-tray-detail',(1.05,-1.48,1.73),(.045,0,.900),.89)]:
 cam.location=pos;aim(cam,target);camdata.ortho_scale=scale
 scene.render.filepath=str(root/'preview'/(name+'.png'))
 bpy.ops.render.render(write_still=True)
print('RENDERED ALL FOUR',flush=True)
