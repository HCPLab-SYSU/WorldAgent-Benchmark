
import bpy, math, json, struct, pathlib, sys
import numpy as np
from mathutils import Vector, Matrix
from math import sin, cos, pi
BASE=pathlib.Path(__file__).resolve().parent.parent
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
def P(x,y,z): return (x,-z,y)
def mat(n,c,m=0,r=.43):
 a=bpy.data.materials.new(n);a.diffuse_color=(*c,1);a.use_nodes=True
 b=a.node_tree.nodes.get('Principled BSDF')
 for k,v in [('Base Color',(*c,1)),('Metallic',m),('Roughness',r)]: b.inputs[k].default_value=v
 return a
def tex(m,kind,c0,c1,size=1024):
 y,x=np.mgrid[0:size,0:size].astype(np.float32)/size; rng=np.random.default_rng(1201)
 n=rng.random((size,size),dtype=np.float32)-.5
 if kind=='wood':
  v=y+.014*np.sin(10*x+8*y)+.004*np.sin(35*x+14*y)+.007*np.sin(22*x-16*y)
  f=.43+.21*np.sin(157*v+2*np.sin(42*v))+.17*np.sin(643*v+6*np.sin(62*v))+.09*np.sin(1907*v)+.1*n
  f-=.18*np.maximum(0,np.sin(371*v))**18
 elif kind=='leather':
  p=2*pi; f=.45+.1*np.sin(59*x+7*np.sin(38*y))*.5+.11*np.sin(1405*x+5*np.sin(850*y))*np.sin(1351*y+np.sin(809*x))+.15*n
 else: f=.5+.11*np.sin(56*x)*np.sin(96*y)+.24*n
 arr=np.zeros((size,size,4),np.float32);arr[:,:,3]=1
 for i in range(3): arr[:,:,i]=c0[i]+np.clip(f,0,1)*(c1[i]-c0[i])
 im=bpy.data.images.new(m.name+' | original '+kind,width=size,height=size,alpha=False)
 im.pixels.foreach_set(arr.ravel()); im.update(); im.pack()
 t=m.node_tree.nodes.new('ShaderNodeTexImage');t.image=im
 m.node_tree.links.new(t.outputs['Color'],m.node_tree.nodes.get('Principled BSDF').inputs['Base Color'])
 if kind in ('wood','leather'):
  by,bx=np.gradient(f)
  bx*=1.22 if kind=='wood' else .76; by*=1.22 if kind=='wood' else .76
  leng=np.sqrt(1+bx*bx+by*by)
  norm=np.stack((.5-.5*bx/leng,.5-.5*by/leng,.5+.5/leng,np.ones_like(f)),axis=-1).astype(np.float32)
  nm=bpy.data.images.new(m.name+' | micro-normal',width=size,height=size,alpha=False)
  nm.colorspace_settings.name='Non-Color';nm.pixels.foreach_set(norm.ravel());nm.update();nm.pack()
  nt=m.node_tree.nodes.new('ShaderNodeTexImage');nt.image=nm
  nn=m.node_tree.nodes.new('ShaderNodeNormalMap');nn.inputs['Strength'].default_value=.68
  m.node_tree.links.new(nt.outputs['Color'],nn.inputs['Color'])
  m.node_tree.links.new(nn.outputs['Normal'],m.node_tree.nodes.get('Principled BSDF').inputs['Normal'])
eb=mat('Macassar ebony | shellac',(.048,.020,.011),.0,.49);tex(eb,'wood',(.014,.005,.003),(.139,.057,.022))
eb2=mat('Ebony | drawer panels',(.051,.021,.01),.0,.46);tex(eb2,'wood',(.021,.008,.004),(.171,.066,.025))
for m in (eb,eb2): m.node_tree.nodes.get('Principled BSDF').inputs['Specular IOR Level'].default_value=.19
edge=mat('Ebonized pearwood | mouldings',(.023,.015,.011),.02,.31)
inlay=mat('Boxwood | stringing',(.29,.127,.044),.0,.39)
shadow=mat('Ebony | dark recesses',(.017,.009,.005),0,.59)
brass=mat('Patinated brass',(.47,.253,.075),.84,.3)
gold=mat('Hand-polished brass highlights',(.63,.405,.157),.82,.24)
oxide=mat('Bronze | patinated recesses',(.092,.049,.018),.72,.48)
leather=mat('Oxblood goatskin',(.101,.026,.018),0,.65);tex(leather,'leather',(.054,.009,.006),(.155,.038,.026))
leatherg=mat('Deep bottle green bookcloth',(.023,.078,.039),0,.72);tex(leatherg,'paper',(.011,.040,.020),(.048,.132,.071),512)
paper=mat('Ivory laid writing paper',(.71,.60,.44),0,.72);tex(paper,'paper',(.57,.455,.317),(.85,.735,.565),512)
page=mat('Toned leaf edges',(.558,.438,.302),0,.78)
ink=mat('Black ebonite',(.016,.013,.011),0,.26)
steel=mat('Blued steel',(.09,.12,.15),.82,.25)
cream=mat('Porcelain enamel dial',(.89,.80,.61),0,.25)
glass=mat('electric_shade',(.010,.165,.058),.04,.28)
glass.node_tree.nodes.get('Principled BSDF').inputs['Coat Weight'].default_value=.35
rim_green=mat('Baked dark emerald glaze',(.013,.083,.043),.17,.19)
bulb=mat('Opalized lamp bulb',(.94,.68,.28),0,.3)
bs=bulb.node_tree.nodes.get('Principled BSDF');bs.inputs['Emission Color'].default_value=(1,.52,.16,1);bs.inputs['Emission Strength'].default_value=.35
def smooth(o):
 for f in o.data.polygons:f.use_smooth=True
def bevel(o,w,seg=3):
 if w:
  m=o.modifiers.new('Cabinetmaker softened arris','BEVEL'); m.width=w;m.segments=seg
  m=o.modifiers.new('Weighted corner normals','WEIGHTED_NORMAL');m.keep_sharp=True;m.weight=50
def mesh(n,v,f,m):
 d=bpy.data.meshes.new(n);d.from_pydata(v,[],f);d.update()
 o=bpy.data.objects.new(n,d);scene.collection.objects.link(o);d.materials.append(m);return o
def box(n,x,y,z,w,h,d,m,b=.002,ang=0):
 v=[(-w/2,-d/2,-h/2),(w/2,-d/2,-h/2),(w/2,d/2,-h/2),(-w/2,d/2,-h/2),(-w/2,-d/2,h/2),(w/2,-d/2,h/2),(w/2,d/2,h/2),(-w/2,d/2,h/2)]
 f=[(3,2,1,0),(4,5,6,7),(0,1,5,4),(1,2,6,5),(2,3,7,6),(3,0,4,7)]
 o=mesh(n,v,f,m);o.location=P(x,y,z);o.rotation_euler.z=ang
 if any(t.type=='TEX_IMAGE' for t in m.node_tree.nodes):
  uv=o.data.uv_layers.new()
  for j,poly in enumerate(o.data.polygons):
   for li in poly.loop_indices:
    a,c,e=v[o.data.loops[li].vertex_index]
    u,k=(a,c) if j<2 else ((a,e) if j in (2,4) else (c,e))
    uv.data[li].uv=(u*.57+x*.31+.47,k*.88+y*.17+.45)
 bevel(o,b);return o
def polyline(n,pts,r,m,res=2):
 d=bpy.data.curves.new(n,'CURVE');d.dimensions='3D';d.resolution_u=1;d.bevel_depth=r;d.bevel_resolution=res;d.use_fill_caps=True
 s=d.splines.new('POLY');s.points.add(len(pts)-1)
 for p,v in zip(s.points,pts):p.co=(*P(*v),1)
 o=bpy.data.objects.new(n,d);scene.collection.objects.link(o);o.data.materials.append(m);return o
def orb(n,x,y,z,sx,sy,sz,m,seg=24,rings=12):
 bpy.ops.mesh.primitive_uv_sphere_add(segments=seg,ring_count=rings,location=P(x,y,z));o=bpy.context.object;o.name=n;o.scale=(sx,sz,sy);o.data.materials.append(m);smooth(o);return o
def cyl(n,a,b,r1,m,r2=None,N=32):
 va,vb=Vector(P(*a)),Vector(P(*b));v=vb-va
 bpy.ops.mesh.primitive_cone_add(vertices=N,radius1=r1,radius2=r1 if r2 is None else r2,depth=v.length,location=(va+vb)/2)
 o=bpy.context.object;o.name=n;o.rotation_euler=v.to_track_quat('Z','Y').to_euler();o.data.materials.append(m);smooth(o);bevel(o,min(r1*.09,.0013),2);return o
def lathe(n,x,y,z,profile,m,N=64):
 v=[P(x+r*cos(2*pi*i/N),y+h,z+r*sin(2*pi*i/N)) for h,r in profile for i in range(N)]
 f=[(j*N+i,(j+1)*N+i,(j+1)*N+(i+1)%N,j*N+(i+1)%N) for j in range(len(profile)-1) for i in range(N)]
 f.extend([tuple(range(N)),tuple(reversed(range((len(profile)-1)*N,len(profile)*N)))])
 o=mesh(n,v,f,m)
 for q in o.data.polygons:q.use_smooth=len(q.vertices)==4
 return o
def rect(n,x,y,z,w,h,m,r=.0014,plane='front'):
 pts=[(-w/2,-h/2),(w/2,-h/2),(w/2,h/2),(-w/2,h/2),(-w/2,-h/2)]
 return polyline(n,[(x+a,y+b,z) if plane=='front' else (x+a,y,z+b) for a,b in pts],r,m)
# Figured wood top, triple profile, inset stringing and the two free-standing pedestals.
box('Solid hand-rubbed desk top',0,.835,0,2.35,.058,1.23,eb,.012)
box('Upper ogee apron shadow',0,.798,0,2.310,.026,1.190,edge,.009)
box('Boxwood fine apron bead',0,.788,0,2.301,.006,1.182,inlay,.002)
box('Under-top fillet',0,.773,0,2.284,.026,1.163,eb2,.006)
rect('Desktop double line marquetry outer',0,.8646,0,2.243,1.127,inlay, .0014,'top')
rect('Desktop double line marquetry inner',0,.8647,0,2.224,1.108,edge,.0021,'top')
box('Kneehole shallow frieze',0,.72,.418,1.10,.094,.219,eb,.006)
box('Central drawer panel',0,.716,.535,1.046,.074,.022,eb2,.007)
rect('Central drawer catch surround',0,.717,.548,.978,.047,inlay,.0013)
def pull(cx,y,z,w):
 for x in (cx-w/2,cx+w/2):
  orb('Cast brass flower escutcheon',x,y,z,.018,.018,.004,oxide)
  for i in range(8):
   t=i*pi/4;orb('Petal',x+.012*cos(t),y+.012*sin(t),z+.003,.0045,.0045,.0025,brass,12,8)
  cyl('Hand-fitted pin',(x,y,z),(x,y,z+.021),.0065,gold,N=20)
 polyline('Drop bow pull',[(cx+(-.5+i/30)*w,y-.021*sin(pi*i/30),z+.02+.011*sin(pi*i/30)) for i in range(31)],.0039,brass,3)
pull(0,.723,.552,.117)
for side in (-1,1):
 x=side*.836
 box('Pedestal base plinth',x,.048,0,.616,.075,1.126,edge,.01)
 box('Pedestal plinth bead',x,.083,0,.609,.017,1.120,eb2,.006)
 box('Ebony cabinet carcass',x,.414,-.003,.566,.669,1.051,eb,.013)
 for dx in (-.217,.217):
  for zf in (-.41,.41):
   box('Low plinth block foot',x+dx,.019,zf,.13,.038,.17,edge,.006)
 for j,(hy,hh) in enumerate(((.626,.158),(.439,.188),(.235,.198))):
  box('Drawer reveal shadow',x,hy,.526,.507,hh+.008,.013,shadow,.004)
  box('Ebony raised drawer front',x,hy,.543,.480,hh-.006,.044,eb2,.014)
  rect('Fine boxwood stringing on drawer',x,hy,.566,.445,hh-.043,inlay,.00135)
  pull(x,hy+.016,.568,.116)
  orb('Teardrop keyhole brass surround',x,hy-.040,.568,.014,.018,.003,brass)
  orb('Keyhole round aperture',x,hy-.036,.572,.0047,.0055,.0017,ink)
  box('Keyhole tapered slot',x,hy-.043,.572,.004,.012,.002,ink,.00065)
 for dx in (-.268,.268):
  box('Pedestal front pilaster',x+dx,.418,.535,.035,.661,.048,edge,.007)
  for a in (-.009,0,.009):
   polyline('Pilaster fluting',[(x+dx+a,.135,.559),(x+dx+a,.678,.559)],.0015,eb2)
 for dx in (-.290,.290):
  for zf in (-.251,.249):
   box('Side frame raised field',x+dx,.417,zf,.017,.544,.442,eb2,.009)
   polyline('Side panel boxwood bead',[(x+dx*1.037,y,zf+z) for y,z in [(.16,-.19),(.674,-.19),(.674,.19),(.16,.19),(.16,-.19)]],.0014,inlay)
 box('Back panel raised field',x,.415,-.536,.474,.558,.025,eb2,.012)
 rect('Rear panel boxwood bead',x,.415,-.550,.428,.503,inlay,.0015)


# Low leather blotter, pencil marks avoided; saddle stitching is actual geometry.
box('Leather writing blotter backing',.025,.871,.084,1.160,.014,.697,edge,.005)
box('Hand-finished oxblood leather writing pad',.025,.879,.084,1.142,.012,.678,leather,.006)
rect('Embossed blotter perimeter',.025,.885,.084,1.097,.632,edge,.002,'top')
for axis in (0,1):
 for side in (-1,1):
  length=.626 if axis else 1.086
  n=int(length/.018)
  for j in range(n):
   t=-length/2+j*length/n
   coords=[(.025+side*.545,.886,.084+t+d) if axis else (.025+t+d,.886,.084+side*.314) for d in (0,.008)]
   polyline('Brown waxed saddle stitch',coords,.00065,inlay,0)
def local(cx,cz,dx,dz,a):return cx+dx*cos(a)+dz*sin(a),cz-dx*sin(a)+dz*cos(a)
def sheet(n,cx,cy,cz,w,d,angle,lift):
 v=[];f=[]
 for j in range(7):
  for i in range(7):
   x=(i/6-.5)*w;z=(j/6-.5)*d;h=lift*((i/6)**8)*(abs(j/6-.5)*2)**3
   a,b=local(cx,cz,x,z,angle);v.append(P(a,cy+h,b))
 for j in range(6):
  for i in range(6):
   k=j*7+i;f.append((k,k+7,k+8,k+1))
 o=mesh(n,v,f,paper);u=o.data.uv_layers.new()
 for k,lo in enumerate(o.data.loops):u.data[k].uv=((lo.vertex_index%7)/6,(lo.vertex_index//7)/6)
 so=o.modifiers.new('Physical paper edge','SOLIDIFY');so.thickness=.00054
 return o
sheet('Blank laid letter, lower',-.14,.886,.132,.264,.335,-.22,.004)
sheet('Blank laid letter, curled corner',-.088,.887,.105,.270,.337,.16,.012)
# Two leather-bound books with separate boards, toned page blocks and leather hinge ribs.
for idx,(cx,cy,cz,w,d,h,a,m) in enumerate(((.76,.864,-.257,.337,.238,.053,-.12,leatherg),(.784,.924,-.24,.284,.199,.048,.14,leather))):
 box('Book lower leather board',cx,cy+.005,cz,w,.010,d,m,.003,a)
 box('Book upper leather board',cx,cy+h+.005,cz,w,.010,d,m,.003,a)
 px,pz=local(cx,cz,.007,.003,a);box('Book toned page block',px,cy+(h+.01)/2,pz,w-.020,h-.009,d-.016,page,.003,a)
 def bp(dx,y,dz):
  x,z=local(cx,cz,dx,dz,a);return (x,y,z)
 sx,sz=local(cx,cz,-w/2+.012,0,a);box('Tooled leather book spine',sx,cy+(h+.01)/2,sz,.029,h+.013,d,m,.007,a)
 for k in range(5):
  t=(k-2)*d*.17
  polyline('Raised binder spine rib',[bp(-w/2+.016-.021*sin(pi*i/16),cy+.004+h*i/16,t) for i in range(17)],.0029,m)
 for k in range(1,10):
  hy=cy+.010+k*(h-.010)/10
  polyline('Visible individual book folia',[bp(-w/2+.027,hy,d/2-.0075),bp(w/2-.008,hy,d/2-.0075),bp(w/2-.008,hy,-d/2+.0075)],.00041,inlay,0)
 for off in (.013,.020):
  pp=[(-w/2+off,-d/2+off),(w/2-off,-d/2+off),(w/2-off,d/2-off),(-w/2+off,d/2-off),(-w/2+off,-d/2+off)]
  polyline('Blind-tooled gold border',[bp(q,cy+h+.0104,t) for q,t in pp],.00082,gold,1)
 polyline('Gold titling ornament, no lettering',[bp(q,cy+h+.0104,t) for q,t in [(0,-.024),(.021,0),(0,.024),(-.021,0),(0,-.024)]],.001,gold,1)
# Ebonite plunger fountain pen and filigreed nib.
x,y,z=.225,.895,.16
cyl('Ebonite pen barrel',(x-.109,y,z-.041),(x+.066,y,z+.028),.0095,ink,.0108)
cyl('Gold nib ferrule',(x+.046,y,z+.020),(x+.080,y,z+.033),.0108,gold,.008)
cyl('Gold nib tapered body',(x+.074,y,z+.030),(x+.110,y-.003,z+.044),.0074,gold,.0014)
cyl('Gold pen butt band',(x-.104,y,z-.039),(x-.095,y,z-.035),.0102,gold)
ox,oz=.24,.287
cyl('Detached ebonite cap',(ox-.059,.896,oz-.021),(ox+.036,.896,oz+.019),.011,ink,.0103)
cyl('Cap collar',(ox-.060,.896,oz-.021),(ox-.051,.896,oz-.017),.0114,gold)
polyline('Spring pocket clip',[(ox+.030,.903,oz+.017),(ox+.027,.914,oz+.015),(ox-.039,.913,oz-.012),(ox-.048,.907,oz-.016)],.00165,gold,2)
# Pocket watch: coin-edged brass body, decorated dial and 23 genuinely linked oval rings.
wx,wz=.773,.244
lathe('Pocket watch case',wx,.864,wz,[(0,.045),(.003,.053),(.008,.055),(.015,.055),(.021,.049)],brass,80)
lathe('Brass watch bezel',wx,.885,wz,[(0,.0445),(.002,.051),(.006,.050),(.008,.0468)],gold,80)
lathe('Ivory enamel watch face',wx,.893,wz,[(0,.046),(.001,.046)],cream,80)
def ringtop(n,x,y,z,R,r,m):
 return polyline(n,[(x+R*cos(i*pi/32),y,z+R*sin(i*pi/32)) for i in range(65)],r,m)
ringtop('Printed dial chapter ring',wx,.8943,wz,.0405,.00052,ink)
for j in range(60):
 a=j*pi/30;R=.0397;r=.0344 if j%5==0 else .0375
 polyline('Dial minute index',[(wx+r*sin(a),.8945,wz+r*cos(a)),(wx+R*sin(a),.8945,wz+R*cos(a))],.00077 if j%5==0 else .00045,ink,1)
 if j%3==0:
  x=wx+.053*cos(a);z=wz+.053*sin(a)
  cyl('Fine coined watch rim',(x,.869,z),(x,.880,z),.0011,oxide,N=10)
for a,L,r in ((1.015,.030,.0011),(-1.2,.022,.0014),(2.64,.034,.00048)):
 polyline('Mechanical watch dial hand',[(wx,.895,wz),(wx+L*sin(a),.895,wz+L*cos(a))],r,steel,2)
orb('Dial arbor',wx,.8954,wz,.0025,.001,.0025,gold,16,8)
cyl('Winding stem',(wx,.876,wz-.050),(wx,.876,wz-.065),.0073,brass,N=24)
for j in range(11):
 a=j*2*pi/11
 cyl('Winding crown ridged serration',(wx+.007*cos(a),.876+.007*sin(a),wz-.060),(wx+.007*cos(a),.876+.007*sin(a),wz-.065),.0012,gold,N=10)
for j in range(23):
 t=j/22; x=wx-.293*t;z=wz-.071-.052*sin(t*4.4)-.043*t;hy=.871+(.004 if j%2 else .002)
 dx=-.293;dz=-.052*4.4*cos(t*4.4)-.043;sz=math.hypot(dx,dz);dx/=sz;dz/=sz
 pp=[]
 for i in range(25):
  a=i*2*pi/24;u=.009*cos(a);v=.00425*sin(a)
  pp.append((x+u*dx-v*dz*(.95 if j%2==0 else .08),hy+v*(.16 if j%2==0 else 1),z+u*dz+v*dx*(.95 if j%2==0 else .08)))
 polyline('Interlinked watch chain oval',pp,.00125,brass if j%3 else gold,2)
# Articulated banker lamp: stepped brass base, ribbed stem, curved swept arm, enamel emerald shade.
lx,lz=-.735,-.246
lathe('Banker lamp weighted brass base',lx,.864,lz,[(0,.137),(.005,.151),(.013,.153),(.018,.149),(.024,.140),(.032,.133),(.039,.124),(.046,.109),(.052,.088),(.053,.072),(.058,.052),(.073,.036),(.080,.032)],brass,96)
lathe('Banker lamp ebonized foot ring',lx,.864,lz,[(0,.142),(.001,.146),(.006,.148),(.01,.147)],ink,96)
lathe('Lamp neck stepped brass ferrules',lx,.938,lz,[(0,.037),(.009,.039),(.015,.031),(.020,.028),(.026,.028),(.029,.021),(.039,.022),(.043,.023),(.051,.017),(.055,.015)],gold)
lathe('Long fluted lamp pillar',lx,.983,lz,[(0,.019),(.016,.019),(.030,.015),(.164,.014),(.234,.017),(.264,.018),(.284,.022),(.295,.022)],brass)
for i in range(16):
 a=i*pi/8;polyline('Long brass stem flute',[(lx+r*cos(a),y,lz+r*sin(a)) for y,r in [(1.005,.018),(1.020,.0158),(1.183,.0158),(1.234,.017)]],.00135,oxide,2)
for hy,R in ((.889,.143),(.901,.134),(.925,.057),(.951,.035),(1.242,.020),(1.266,.025)):
 ringtop('Turned brass lamp rim',lx,hy,lz,R,.0018,gold)
orb('Adjustable shaft elbow',lx,1.273,lz,.027,.028,.027,brass)
for s in (-1,1):
 pts=[]
 for i in range(41):
  t=i/40;pts.append((lx+s*(.016+.205*t),1.274+.151*sin(t*pi*.54),lz+.078*t))
 polyline('Bent brass shade arm',pts,.0125,brass,4)
 ox=lx+s*.224;cy=1.425;cz=lz+.078
 cyl('Shade transverse axle',(ox-.020,cy,cz),(ox+.020,cy,cz),.020,brass,N=32)
 orb('Shade decorative pivot cap',ox+s*.024,cy,cz,.009,.019,.019,gold)
# Cylindrical trough sculpted with a broad lip and end caps; thickness and pale underside modeled.
cz=lz+.109; cy=1.416
inner=mat('Ivory flashed interior glass',(.54,.72,.40),.06,.28)
def shade_pos(i,j,inside=False):
 t=i/56;th=pi*j/32
 width=.454; span=(1-.087*(abs(t-.5)*2)**12)
 rx=.143*span;rz=.137*span
 if inside:rx-=.006;rz-=.006
 x=lx+(t-.5)*width
 return (x,cy+rx*sin(th),cz+rz*cos(th))
for inside,M in ((False,glass),(True,inner)):
 v=[P(*shade_pos(i,j,inside)) for i in range(57) for j in range(33)];f=[]
 for i in range(56):
  for j in range(32):
   a=i*33+j
   q=(a,a+1,a+34,a+33)
   f.append(q if inside else tuple(reversed(q)))
 o=mesh('Curved emerald lampshade' if not inside else 'Ivory inner lamp liner',v,f,M);smooth(o)
for j in (0,32):
 polyline('Dark emerald glass rolled edge',[shade_pos(i,j) for i in range(57)],.004,rim_green,3)
for i in (0,56):
 polyline('Shade semicircular brass end rim',[shade_pos(i,j) for j in range(33)],.0035,brass,3)
 v=[P(*shade_pos(i,j)) for j in range(33)]
 mesh('Contoured shade end glass',v,[tuple(reversed(range(33))) if i else tuple(range(33))],glass)
cyl('Internal opal bulb casing',(lx-.086,1.430,cz),(lx+.086,1.430,cz),.014,bulb,N=48)
orb('Bulb white tip',lx+.086,1.430,cz,.014,.014,.014,bulb)
cyl('Lamp switch and chain collar',(lx+.178,1.411,cz-.043),(lx+.178,1.386,cz-.043),.009,brass)
for i in range(16):
 orb('Pull-chain brass bead',lx+.178+.003*sin(i*.26),1.381-i*.006,cz-.043,.0025,.0025,.0025,gold,10,6)
orb('Knurled pull-chain finial',lx+.176,1.282,cz-.043,.0065,.010,.0065,brass)


# Bake modifiers and combine by material, yielding identity-transform glTF batches.
bpy.ops.object.select_all(action='SELECT')
bpy.context.view_layer.objects.active=next(iter(scene.objects))
bpy.ops.object.convert(target='MESH')
bpy.ops.object.transform_apply(location=True,rotation=True,scale=True)
groups={}
for o in tuple(scene.objects): groups.setdefault(o.data.materials[0].name,[]).append(o)
for name,batches in groups.items():
 bpy.ops.object.select_all(action='DESELECT')
 for o in batches:o.select_set(True)
 bpy.context.view_layer.objects.active=batches[0]
 if len(batches)>1:bpy.ops.object.join()
 batches[0].name=name
out=BASE/'delivery'/'asset.glb'
bpy.ops.export_scene.gltf(filepath=str(out),export_format='GLB',export_cameras=False,export_lights=False,export_yup=True)
raw=out.read_bytes()
magic,version,total,jlen,jtype=struct.unpack_from('<4sIIII',raw)
assert (magic,version,total,jtype)==(b'glTF',2,len(raw),0x4e4f534a)
g=json.loads(raw[20:20+jlen]); bstart=28+jlen
assert not g.get('extensionsRequired') and not g.get('cameras') and len(g.get('images',[]))>=4
assert all('bufferView' in im for im in g['images'])
for node in g['nodes']:
 assert not any(k in node for k in ('translation','rotation','scale','matrix'))
ok=[]
tri=0
for m in g['meshes']:
 for q in m['primitives']:
  A=g['accessors'][q['attributes']['POSITION']]
  assert q.get('mode',4)==4 and 'NORMAL' in q['attributes']
  ok.append((A['min'],A['max']))
  tri+=(g['accessors'][q['indices']]['count'] if 'indices' in q else A['count'])//3
lo=[round(min(x[0][i] for x in ok),6) for i in range(3)]
hi=[round(max(x[1][i] for x in ok),6) for i in range(3)]
assert abs(lo[1])<=.0001 and abs(hi[2]-lo[2]-1.23)<.01 and abs(hi[0]-lo[0]-2.35)<.01
data=dict(slug='bureau',bounds_min=lo,bounds_max=hi,triangle_count=tri,material_count=len(g['materials']),embedded_texture_count=len(g['images']),lights=[dict(position=[lx,1.43,cz],kind='point',radius=1.45)],credit='Dot / bureau_retry; original geometry and procedural texture imagery made for Ebony Manor',known_limitations=['Static as furnished; drawers, watch and lamp switch are not articulated.', 'Emerald shade uses opaque glTF core PBR; physically transmitted light/glow is not exported.', 'Godot in-game appearance remains for integration review.'])
(BASE/'delivery'/'asset.json').write_text(json.dumps(data,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
print('Measured GLB:',data,flush=True)
if '--no-preview' in sys.argv: raise SystemExit()
# Preview only; none of the following studio geometry or lighting is exported.
floor=mat('Preview | iron grey studio floor',(.073,.062,.051),0,.62)
box('Preview stage',0,-.044,0,200,.085,200,floor,0)
def aim(o,p):o.rotation_euler=(Vector(P(*p))-o.location).to_track_quat('-Z','Y').to_euler()
def area(n,p,target,color,power,size):
 l=bpy.data.lights.new(n,'AREA');l.energy=power;l.shape='DISK';l.size=size;l.color=color
 o=bpy.data.objects.new(n,l);scene.collection.objects.link(o);o.location=P(*p);aim(o,target)
area('Warm studio key',(-2.5,3.25,2.1),(0,.6,0),(1,.79,.63),465,2.6)
area('Cold winter fill',(2.9,2.55,1.3),(0,.65,0),(.72,.83,1),310,2.7)
area('Rear broad separation',(0,2.8,-2.7),(0,.71,0),(1,.89,.73),235,2.7)
area('Large top reflection',(-.3,4.4,-.1),(0,.7,0),(.93,.96,1),90,3.3)
cam=bpy.data.cameras.new('Inspection camera');cam.type='ORTHO';o=bpy.data.objects.new('Inspection camera',cam);scene.collection.objects.link(o);scene.camera=o
scene.world=bpy.data.worlds.new('Preview world');scene.world.use_nodes=True;scene.world.node_tree.nodes.get('Background').inputs[0].default_value=(.34,.37,.42,1);scene.world.node_tree.nodes.get('Background').inputs[1].default_value=.25
scene.render.engine='CYCLES';scene.cycles.device='CPU';scene.render.threads_mode='FIXED';scene.render.threads=2
scene.cycles.samples=20;scene.cycles.use_denoising=True;scene.render.resolution_x=1050;scene.render.resolution_y=810;scene.render.resolution_percentage=100
scene.view_settings.view_transform='AgX'
for n,p,t,sc in [('01-front',(.13,1.58,3.6),(0,.75,0),2.85),('02-oblique',(2.62,2.82,3.06),(0,.68,0),3.22),('03-back',(-1.66,1.60,-3.65),(0,.74,0),2.92),('04-desktop-detail',(.34,2.48,1.28),(0,.98,.008),2.48)]:
 selected=[a.split('=',1)[1] for a in sys.argv if a.startswith('--view=')]
 if selected and n not in selected: continue
 o.location=P(*p);aim(o,t);cam.ortho_scale=sc
 scene.render.filepath=str(BASE/'preview'/(n+'.png'));bpy.ops.render.render(write_still=True)

