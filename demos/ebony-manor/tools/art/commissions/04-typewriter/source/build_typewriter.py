"""Original 1920s mechanical typewriter. bpy 4.5.3 LTS; no external inputs."""
import bpy, math, json, struct, sys
import numpy as np
from pathlib import Path
from mathutils import Vector
from math import sin,cos,pi
P=Path(__file__).resolve().parents[1]
for d in ['preview','delivery']: (P/d).mkdir(exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
S=bpy.context.scene
G={}
g='base'
def mat(name, rgb, met=0, rough=.5, texture=False):
    m=bpy.data.materials.new(name)
    m.diffuse_color=(*rgb,1)
    m.use_nodes=True
    p=m.node_tree.nodes.get('Principled BSDF')
    p.inputs['Base Color'].default_value=(*rgb,1)
    p.inputs['Metallic'].default_value=met
    p.inputs['Roughness'].default_value=rough
    if texture:
        rng=np.random.default_rng(827)
        size=1024
        y,x=np.mgrid[:size,:size]/size
        f=1+0.040*np.sin(80*x+21*y)+0.04*np.cos(101*y-43*x)+rng.normal(0,.033,(size,size))
        for _ in range(155):
            u,v=rng.random(2); length=rng.uniform(.001,.013); width=rng.uniform(.0002,.0009)
            f+=rng.uniform(.03,.20)*np.exp(-((x-u)/length)**2-((y-v-.18*(x-u))/width)**2)
        a=np.ones((size,size,4),np.float32)
        a[:,:,:3]=np.clip(f[:,:,None]*np.array(rgb)[None,None,:],0,1)
        image=bpy.data.images.new('Original microtexture - '+name,width=size,height=size,alpha=False)
        image.colorspace_settings.name='Linear Rec.709'
        image.pixels.foreach_set(a.ravel()); image.update()
        image.filepath_raw=str(P/'source'/('micro_'+name.split()[0]+'.png'))
        image.file_format='PNG'
        image.save()
        # Use a conventional sRGB image input and package it in the GLB.
        bpy.data.images.remove(image)
        image=bpy.data.images.load(str(P/'source'/('micro_'+name.split()[0]+'.png')))
        image.pack()
        n=m.node_tree.nodes.new('ShaderNodeTexImage')
        n.image=image
        m.node_tree.links.new(n.outputs['Color'], p.inputs['Base Color'])
        # Explicit glTF ORM convention: G roughness, B metallic.
        orm=np.ones((size,size,4),np.float32)
        orm[:,:,1]=np.clip(rough+(f-1)*.10+.028*np.sin(37*x-53*y),.17,.37)
        orm[:,:,2]=met
        mr=bpy.data.images.new('Original enamel micro-roughness',width=size,height=size,alpha=False)
        mr.colorspace_settings.name='Non-Color'
        mr.pixels.foreach_set(orm.ravel()); mr.update()
        mrpath=P/'source'/'micro_Enamel_MR.png'
        mr.filepath_raw=str(mrpath); mr.file_format='PNG'; mr.save()
        bpy.data.images.remove(mr)
        mr=bpy.data.images.load(str(mrpath)); mr.colorspace_settings.name='Non-Color'; mr.pack()
        t=m.node_tree.nodes.new('ShaderNodeTexImage');t.image=mr
        sep=m.node_tree.nodes.new('ShaderNodeSeparateColor')
        m.node_tree.links.new(t.outputs['Color'],sep.inputs[0])
        m.node_tree.links.new(sep.outputs['Green'],p.inputs['Roughness'])
        m.node_tree.links.new(sep.outputs['Blue'],p.inputs['Metallic'])

    return m
black=mat('Enamel baked midnight',(.010,.013,.016),.11,.25,True)
cast=mat('Iron blue charcoal casting',(.050,.058,.062),.61,.37)
edge=mat('Japanned dark steel fittings',(.055,.061,.063),.72,.29)
nickel=mat('Satin nickel brightwork',(.43,.45,.42),.87,.29)
dk=mat('Blued spring steel',(.15,.175,.181),.83,.4)
brass=mat('Old brass inlay',(.39,.24,.088),.74,.31)
brassd=mat('Oxidized bronze bushings',(.19,.103,.045),.77,.40)
rubber=mat('Vulcanite platen and feet',(.024,.021,.019),0,.64)
keys=mat('Black phenolic key inserts',(.016,.012,.009),0,.43)
ivory=mat('Warm off-white legends',(.74,.64,.44),.03,.55)
ruby=mat('Muted oxblood ribbon',(.20,.031,.032),0,.92)
ink=mat('Black inked ribbon',(.040,.036,.043),0,.86)
def record(o,name,m):
    o.name=name
    o.data.materials.append(m)
    G.setdefault(g,[]).append(o)
    return o
def finish(o,b=0,smooth=False):
    if smooth:
        for f in o.data.polygons: f.use_smooth=True
    if b:
        q=o.modifiers.new('Machined or cast edge radius','BEVEL');q.width=b;q.segments=3 if b>=.0035 else (2 if b>=.0011 else 1)
        q=o.modifiers.new('Face weighted normals','WEIGHTED_NORMAL'); q.keep_sharp=True
    return o
def box(n,c,d,m,b=.002,rot=None):
    bpy.ops.mesh.primitive_cube_add(size=1,location=c)
    o=bpy.context.object
    o.dimensions=d
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
    if rot is not None:o.rotation_euler=rot
    return finish(record(o,n,m),b)
def cyl(n,a,b,r,m,segments=32,bevel=.001):
    a,b=Vector(a),Vector(b); D=b-a
    if r<.0025: segments=min(segments,10)
    elif r<.0060: segments=min(segments,16)
    bpy.ops.mesh.primitive_cylinder_add(vertices=segments,radius=r,depth=D.length,location=(a+b)*.5)
    o=bpy.context.object
    o.rotation_euler=D.to_track_quat('Z','Y').to_euler()
    record(o,n,m)
    for f in o.data.polygons: f.use_smooth=len(f.vertices)==4
    return finish(o,min(bevel,r*.20,D.length*.17))
def custom(n,v,f,m,b=.0):
    mesh=bpy.data.meshes.new(n);mesh.from_pydata(v,[],f);mesh.update()
    o=bpy.data.objects.new(n,mesh); S.collection.objects.link(o)
    # Make all closed-shell profile normals outward.
    import bmesh
    bm=bmesh.new();bm.from_mesh(mesh);bmesh.ops.recalc_face_normals(bm,faces=list(bm.faces));bm.to_mesh(mesh);bm.free()
    uv=mesh.uv_layers.new()
    for face in mesh.polygons:
        k=max(range(3),key=lambda i:abs(face.normal[i]))
        a,b1=[i for i in range(3) if i!=k]
        for i in face.loop_indices:
            vtx=mesh.vertices[mesh.loops[i].vertex_index].co
            uv.data[i].uv=(vtx[a]*2.1+.47,vtx[b1]*2.1+.48)
    return finish(record(o,n,m),b)
def profile(n,shape,x0,x1,m,b=.003):
    L=len(shape);vs=[(x,y,z) for x in (x0,x1) for y,z in shape]
    fs=[tuple(reversed(range(L))),tuple(range(L,2*L))]+[(i,(i+1)%L,L+(i+1)%L,L+i) for i in range(L)]
    return custom(n,vs,fs,m,b)
def line(n,points,r,m,res=3,loop=False):
    cv=bpy.data.curves.new(n,'CURVE');cv.dimensions='3D';cv.resolution_u=1;cv.bevel_depth=r;cv.bevel_resolution=min(res, 2 if r>=.004 else (1 if r>=.0017 else 0));cv.use_fill_caps=not loop
    spl=cv.splines.new('POLY');spl.points.add(len(points)-1)
    for p,q in zip(spl.points,points): p.co=(*q,1)
    spl.use_cyclic_u=loop
    o=bpy.data.objects.new(n,cv); S.collection.objects.link(o)
    return record(o,n,m)
def ring(n,c,r,t,m,axis='Z',count=36,res=3):
    x,y,z=c
    if axis=='Z': pts=[(x+r*cos(2*pi*i/count),y+r*sin(2*pi*i/count),z) for i in range(count)]
    elif axis=='X':pts=[(x,y+r*cos(2*pi*i/count),z+r*sin(2*pi*i/count)) for i in range(count)]
    else: pts=[(x+r*cos(2*pi*i/count),y,z+r*sin(2*pi*i/count)) for i in range(count)]
    return line(n,pts,t,m,res,True)
def screw(n,c,r,m=nickel,axis='Z',a=0):
    x,y,z=c;w=.0020
    if axis=='Z':
        cyl(n,(x,y,z-w),(x,y,z),r,m,20)
        uv=lambda p,q:(x+p*cos(a)-q*sin(a),y+p*sin(a)+q*cos(a),z+.0002)
    elif axis=='Y':
        cyl(n,(x,y+w,z),(x,y,z),r,m,20)
        uv=lambda p,q:(x+p*cos(a)-q*sin(a),y-.0002,z+p*sin(a)+q*cos(a))
    else:
        d=1 if x>=0 else -1
        cyl(n,(x-d*w,y,z),(x,y,z),r,m,20)
        uv=lambda p,q:(x+d*.0002,y+p*cos(a)-q*sin(a),z+p*sin(a)+q*cos(a))
    f=[uv(p,q) for p,q in [(-r*.65,-.00040),(r*.65,-.00040),(r*.65,.00040),(-r*.65,.00040)]]
    custom(n+' slot',f,[(0,1,2,3)],rubber)
def lettering(n,s,at,size,m,rot=None):
    cu=bpy.data.curves.new(n,'FONT');cu.body=s;cu.align_x='CENTER';cu.align_y='CENTER';cu.size=size;cu.resolution_u=3;cu.extrude=.00010
    o=bpy.data.objects.new(n,cu);S.collection.objects.link(o);o.location=at
    if rot:o.rotation_euler=rot
    return record(o,n,m)
# Foundation: pitched pod surround, with a narrower raised carriage frame.
for x in [-.213,.213]:
    for y in [-.171,.157]:
        cyl('Moulded isolation foot',(x,y,0),(x,y,.014),.022,rubber,40,.003)
        cyl('Foot steel retaining cup',(x,y,.012),(x,y,.024),.023,edge,40)
box('Underside iron pan',(0,0,.026),(.492,.400,.026),cast,.011)
box('Cast base with rolled sill',(0,0,.047),(.505,.414,.029),black,.012)
box('Front fascia',(0,-.200,.066),(.474,.027,.040),black,.009)
box('Front fascia inset',(0,-.214,.066),(.219,.003,.019),edge,.003)
box('Front fascia foil rule',(0,-.216,.066),(.188,.0018,.0017),brass,.0005)
for x in [-.217,-.133,.133,.217]:screw('Fascia countersunk screw',(x,-.215,.066),.0042,brassd,'Y',x*14)
side=[(-.204,.050),(-.196,.076),(-.172,.101),(-.119,.115),(-.025,.151),(.008,.167),(.038,.206),(.074,.240),(.130,.251),(.174,.243),(.197,.219),(.204,.117),(.201,.055)]
for s in [-1,1]:
    profile('Deep enamel chassis cheek',side,min(s*.249,s*.200),max(s*.249,s*.200),black,.008)
    sil=[(-.186,.062),(-.144,.087),(-.042,.124),(.012,.150),(.054,.196),(.105,.215),(.163,.216),(.184,.203),(.185,.063)]
    for delta,t in [(0,.00078),(.0038,.00040)]:
        line('Twin coach lines',[(s*.2496,y,z+delta) for y,z in sil],t,brass,2,True)
    for y in [.104,.137,.168]:screw('Body mount screw',(s*.250,y,.111),.005,dk,'X',y*40)
    for y in [-.132,-.019,.075,.149]:
        box('Frame web gusset',(s*.198,y,.072),(.025,.005,.045),cast,.001)
bed=[(-.190,.064),(-.190,.077),(-.149,.092),(-.100,.108),(-.052,.124),(-.006,.140),(.035,.140),(.035,.065)]
profile('Stepped internal keybed',bed,-.202,.202,cast,.003)
box('Back frame bridge',(0,.182,.170),(.427,.034,.135),black,.008)
box('Recessed back inspection panel',(0,.202,.166),(.314,.009,.080),edge,.004)
for x in [-.137,.137]:
    for z in [.138,.194]:
        # head pointing back: separate screwdriver slot suggested by bright cut.
        cyl('Back plate binding screw',(x,.206,z),(x,.210,z),.005,nickel,24)
        box('Back plate screw slot',(x,.2102,z),(.006,.0005,.0007),rubber,.0001)
for x in [-.112,-.094,-.076,-.058,-.040,-.022,-.004,.014,.032,.050,.068,.086,.104]:
    box('Back grille shadow',(x,.207,.166),(.007,.0025,.033),rubber,.0019)
    box('Raised louvre lip',(x+.0051,.2084,.166),(.0026,.0028,.030),cast,.0008)
# Individual capped glass/phenolic keys, real steel key arms and stem guides.
g='keyboard'
rows=[('ZXCVBNM,.?',-.133,.109,-.166),('ASDFGHJKL;',-.087,.126,-.173),('QWERTYUIOP',-.040,.144,-.179),('1234567890',.006,.163,-.185)]
for row,(symbols,y,z,x0) in enumerate(rows):
    for j,k in enumerate(symbols):
        x=x0+j*.0378
        arm=(x,y+.006,z-.030)
        support=(x*.91,.089,.089+row*.006)
        line('Stamped key lever',[(x,y,z-.027),arm,(x,y+.022,z-.042),support],.00235,dk,2)
        cyl('Key guide slug',(x,y,z-.023),(x,y,z-.011),.0044,edge,16,.0005)
        cyl('Nickel stem',(x,y,z-.016),(x,y,z-.003),.0039,nickel,20,.0005)
        cyl('Key metal cup',(x,y,z-.003),(x,y,z+.006),.0148,nickel,28,.0017)
        cyl('Key phenolic face',(x,y,z+.0052),(x,y,z+.0081),.01255,keys,28,.0010)
        ring('Crisp polished key rim',(x,y,z+.0071),.0135,.00046,nickel,count=28,res=1)
        lettering('Raised key legend '+k,k,(x,y,z+.00825),.0148,ivory)
for s in [-1,1]:
    x=s*.180;y=-.170
    box('Shift lever web',(x,y+.030,.082),(.014,.075,.007),dk,.002)
    box('Shift key bright rim',(x,y,.094),(.045,.025,.009),nickel,.004)
    box('Shift phenolic button',(x,y,.100),(.041,.021,.007),keys,.004)
    lettering('Embossed shift','SHIFT',(x,y,.104),.0105,ivory)
    line('Space bar hinge strut',[(s*.134,-.175,.083),(s*.137,-.194,.079),(s*.137,-.203,.079)],.004,dk)
box('Space key bright stem',(0,-.191,.082),(.245,.025,.010),dk,.004)
box('Polished ebonite space bar',(0,-.192,.087),(.237,.025,.009),keys,.0038)
line('Space bar polished leading lip',[(-.111,-.204,.088),(0,-.204,.088),(.111,-.204,.088)],.00065,nickel,2)
# Open mechanical well, visible U-shaped type basket and fixed type-bar rest.
g='typebasket'
box('Ribbon well iron bed',(0,.082,.131),(.410,.130,.040),cast,.005)
for j in range(2):
    pts=[(.187*cos(a),.098+.069*sin(a),.162+.036*j+.018*abs(cos(a))) for a in [pi+i*pi/46 for i in range(47)]]
    line('U-shaped comb casting',pts,.009 if j==0 else .005,edge,3)
line('Low arcuate fulcrum rail',[(.188*cos(pi+i*pi/44),.099+.065*sin(pi+i*pi/44),.166) for i in range(45)],.0038,nickel)
for i in range(40):
    a=pi+.12+(pi-.24)*i/39
    x=.179*cos(a);y=.098+.067*sin(a)
    u=(i-19.5)/19.5
    pivot=(x,y,.171+.019*abs(u)); mid=(x*.67,y+.040,.190+.025*abs(u))
    end=(x*.32,.118-.045*(1-abs(u)),.210+.026*abs(u))
    line('Forged typebar with bridle',[pivot,(x*.90,y+.014,pivot[2]+.005),mid,end],.00165,dk if i%3 else nickel,2)
    box('Individual type slug',end,(.0060,.0050,.0090),nickel,.0008,(0,-u*.43,u*.5))
    cyl('Typebar return linkage',(x,y,.142),pivot,.00115,brassd,12,.0002)
    cyl('Comb fulcrum rivet',(x,y,pivot[2]-.003),(x,y,pivot[2]+.0032),.0029,dk,16,.0004)
for s in [-1,1]:
    for i in range(4):
        x=s*(.064+i*.015)
        cyl('Open key mechanism strut',(x,-.018,.128),(x,.050,.159+i*.002),.0014,nickel,12)
box('Central type guide base',(0,.115,.193),(.025,.027,.009),cast,.003)
for s in [-1,1]:
    line('Shiny fork of ribbon vibrator',[(s*.008,.121,.195),(s*.012,.114,.223),(s*.014,.109,.246)],.0018,nickel,2)
    screw('Vibrator fork screw',(s*.009,.120,.201),.0026,brassd)
# Exposed twin ribbon spools with open structural spokes and textile web.
g='ink_ribbon'
for s in [-1,1]:
    x=s*.169;y=.099; z=.209
    cyl('Spool mounting boss',(x,y,.154),(x,y,z-.010),.026,black,40)
    cyl('Spool bottom dish',(x,y,z-.012),(x,y,z-.008),.035,edge,48)
    cyl('Wound ribbon coil',(x,y,z-.008),(x,y,z+.006),.020 if s<0 else .025,ink,40)
    for i in range(4):
        ring('Layered winding seam',(x,y,z-.006+i*.0038),(.020 if s<0 else .025)+.00025,.00036,ruby if i<2 else ink,count=40,res=1)
    ring('Top open spool rim',(x,y,z+.009),.031,.00245,edge,count=48)
    ring('Inner bright spool trim',(x,y,z+.011),.031,.00055,nickel,count=48,res=1)
    for i in range(5):
        a=i*2*pi/5+s*.2; u=(cos(a),sin(a))
        box('Stamped spool spider',(x+.019*u[0],y+.019*u[1],z+.009),(.028,.0065,.0035),edge,.001,(0,0,a))
    cyl('Spool inner hub',(x,y,z-.004),(x,y,z+.013),.009,brassd,36,.0016)
    cyl('Spool knurled lock',(x,y,z+.012),(x,y,z+.019),.007,nickel,32)
    for i in range(14):
        a=i*2*pi/14; xx=x+.00705*cos(a);yy=y+.00705*sin(a)
        cyl('Lock knurl',(xx,yy,z+.013),(xx,yy,z+.018),.00043,dk,8,.00012)
    screw('Spool lock slotted cap',(x,y,z+.0198),.003,dk)
    pts=[(x-s*.020,.083,z+.001),(s*.109,.093,.218),(s*.054,.106,.231),(s*.014,.121,.239)]
    for idx,m in enumerate([ruby,ink]):
        vv=[]
        for i in range((len(pts)-1)*9+1):
            j=min(len(pts)-2,i//9); k=(i-j*9)/9
            a,b=pts[j],pts[j+1]
            xx=a[0]+(b[0]-a[0])*k; yy=a[1]+(b[1]-a[1])*k+.001*sin(i*.29); zz=a[2]+(b[2]-a[2])*k+.0004*sin(i*.5)
            vv.extend([(xx,yy,zz-.006+.006*idx),(xx,yy,zz+.006*idx)])
        obj=custom('Woven bicolour ribbon web',vv,[(2*i,2*i+1,2*i+3,2*i+2) for i in range(len(vv)//2-1)],m)
        q=obj.modifiers.new('Real ribbon thickness','SOLIDIFY');q.thickness=.00044
    cyl('Ribbon guide post',(s*.110,.093,.190),(s*.110,.093,.231),.003,brass,18)
# Carriage, bearings, platen, scale and sprung sliders.
g='carriage'
def ax(n,x0,x1,y,z,r,m,seg=40,b=.001):
    return cyl(n,(x0,y,z),(x1,y,z),r,m,seg,b)
box('Sliding cast carriage spine',(0,.157,.253),(.459,.041,.023),black,.008)
ax('Lower bright carriage guide',-.228,.229,.181,.239,.0051,nickel)
ax('Rack rail mounting shaft',-.226,.226,.198,.249,.004,dk)
box('Machined rack base',(0,.198,.247),(.412,.013,.006),dk,.001)
for i in range(91):
    x=(i-45)*.0044
    box('Escapement rack tooth',(x,.205,.247),(.0024,.0050,.0048),nickel,.00038,(0,0,.1))
ax('Black rubber platen',-.198,.198,.150,.279,.0255,rubber,64,.0035)
for s in [-1,1]:
    def sax(n,a,b,y,z,r,m,seg=40):
        return ax(n,min(s*a,s*b),max(s*a,s*b),y,z,r,m,seg)
    sax('Platen nickel ferrule',.192,.214,.150,.279,.0228,nickel)
    sax('Platen end bearing',.210,.229,.150,.279,.0160,cast)
    sax('Outer adjuster spring collar',.226,.244,.150,.279,.0150,brassd)
    sax('Platen dark knurled knob',.242,.279,.150,.279,.0330,keys,48)
    sax('Thumbwheel nickel bezel',.276,.283,.150,.279,.0250,nickel,48)
    sax('Inset wheel end glaze',.282,.285,.150,.279,.0200,black,48)
    ring('Outer thumbwheel brass pinstripe',(s*.2855,.150,.279),.0168,.0006,brass,'X',48,2)
    for i in range(36):
        a=i*2*pi/36
        y=.150+.0328*cos(a); z=.279+.0328*sin(a)
        sax('Raised vulcanite wheel fluting',.246,.275,y,z,.00165,rubber,10)
    screw('Central knob screw',(s*.285,.150,.279),.0058,dk,'X',s*.8)
    profile('Carriage bearing upright',[(.113,.233),(.102,.260),(.120,.296),(.162,.310),(.180,.290),(.184,.238)],min(s*.221,s*.205),max(s*.221,s*.205),black,.0045)
    box('Platen brake slider',(s*.190,.190,.290),(.015,.022,.017),dk,.003)
    screw('Brake slide witness screw',(s*.190,.190,.301),.0035,nickel)
    cyl('Carriage front paper roller arm',(s*.150,.115,.231),(s*.150,.107,.267),.0038,nickel,24)
    ax('Paper pressure wheel',s*.150-.014,s*.150+.014,.106,.265,.0095,rubber,32)
    line('Paper bail finger',[(s*.202,.142,.303),(s*.194,.129,.311),(s*.170,.130,.310),(s*.153,.133,.304)],.0026,nickel)
ax('Paper bail cross rail',-.206,.206,.119,.310,.0027,nickel)
box('Margin scale bar',(0,.112,.245),(.373,.007,.020),edge,.0020)
box('Brass scale guide line',(0,.1077,.249),(.358,.0014,.0014),brass,.0003)
for i in range(77):
    x=(i-38)*.0046
    box('Graduated margin rule',(x,.1064,.2425 if i%5 else .2435),(.0009,.0007,.0028 if i%5 else .0050),ivory,.00012)
for i in range(7):
    lettering('Margin number',str((i+1)*10),((i-3)*.049,.106,.2528),.0085,ivory,(pi*.5,0,0))
for s in [-1,1]:
    x=s*.136
    box('Sliding adjustable margin stop',(x,.106,.245),(.011,.013,.025),dk,.002)
    cyl('Margin stop stud',(x,.106,.256),(x,.106,.263),.0046,brassd,18)
    box('Margin stop pad',(x,.105,.263),(.013,.012,.006),keys,.002)
# Rear paper table with tall low Art Deco arch, blank platen, and return lever.
profile('Sculpted paper support cross section',[(.183,.266),(.178,.288),(.183,.320),(.195,.351),(.197,.356),(.203,.353),(.203,.344),(.191,.311),(.188,.273)],-.154,.154,black,.0028)
for s in [-1,1]:
    profile('Shaped paper-table wings',[(.183,.266),(.178,.286),(.188,.321),(.196,.343),(.201,.342),(.190,.308),(.189,.270)],min(s*.168,s*.151),max(s*.168,s*.151),black,.002)
    line('Rear paper support ribs',[(s*.112,.193,.278),(s*.112,.194,.310),(s*.112,.203,.344)],.0018,edge,2)
line('Paper-table nickel top bead',[(-.151,.200,.351),(-.105,.201,.355),(.105,.201,.355),(.151,.200,.351)],.0019,nickel,2)
line('Paper-table rear pin line',[(-.128,.200,.329),(-.104,.201,.345),(.104,.201,.345),(.128,.200,.329)],.00060,brass,2)
# Return lever flattened handle, overlapping arm, bushing and visible spring.
g='controls'
center=(-.228,.148,.312)
cyl('Return arm angle pivot',(-.228,.148,.302),(-.228,.148,.323),.014,dk,36,.002)
cyl('Return arm pivot cap',(-.228,.148,.320),(-.228,.148,.327),.009,nickel,36,.0008)
screw('Return pivot slotted nut',(-.228,.148,.3278),.0058)
def sweep_strip(n,centers,width,depth,m):
    v=[]
    for i,c in enumerate(centers):
        d=Vector(centers[min(i+1,len(centers)-1)])-Vector(centers[max(i-1,0)])
        u=Vector((d.y,-d.x,0)).normalized()*width[i]/2
        for h,q in [(-1,-1),(-1,1),(1,1),(1,-1)]:
            v.append(tuple(Vector(c)+u*h+Vector((0,0,depth*q/2))))
    f=[(3,2,1,0)]
    for i in range(len(centers)-1):
        for j in range(4):f.append((i*4+j,i*4+(j+1)%4,(i+1)*4+(j+1)%4,(i+1)*4+j))
    f.append(tuple(range(len(v)-4,len(v))))
    custom(n,v,f,m,.0015)
sweep_strip('Hand-formed carriage return lever',[(-.228,.142,.319),(-.243,.121,.330),(-.250,.103,.345),(-.246,.084,.355),(-.234,.066,.356),(-.223,.048,.355),(-.218,.022,.352)],[.021,.014,.012,.012,.013,.017,.024],.006,nickel)
box('Shaped return finger pad',(-.217,.020,.352),(.030,.030,.009),dk,.0038,(0,0,-.32))
line('Return finger pad wear line',[(-.225,.007,.357),(-.218,.020,.357),(-.214,.031,.357)],.00055,nickel,2)
for s in [-1,1]:
    x=s*.213
    line('Carriage tension spring',[(x+.005*cos(i*pi/7),.206+i*.00045,.226+.005*sin(i*pi/7)) for i in range(59)],.00074,dk,2)
    line('Cast rear body anchor',[(x,.185,.223),(x,.199,.223),(x,.208,.227),(x,.217,.227)],.0031,edge,2)
line('Ribbon colour selector',[(.172,-.005,.134),(.189,-.020,.143),(.205,-.032,.153)],.0027,nickel,2)
cyl('Selector red phenolic button',(.203,-.031,.149),(.203,-.031,.157),.007,ruby,28,.0014)
for i in range(3):
    x=.166+i*.012
    cyl('Selector witness color stud',(x,-.013,.143),(x,-.013,.145),.00185,[ink,ruby,ivory][i],16,.00025)
# Secondary side linkage and original thin decorative faience along rear apron.
for s in [-1,1]:
    line('Oil link under bearing',[(s*.248,.132,.116),(s*.252,.126,.143),(s*.252,.130,.173),(s*.249,.146,.195)],.0015,dk,2)
    ring('Side pivot surround',(s*.2504,.134,.120),.0089,.00068,brassd,'X',30,2)
    screw('Oil fitting anchor',(s*.251,.134,.120),.0059,nickel,'X',s*.5)
for s in [-1,1]:
    line('Rear decorative hairline',[(s*.128,.204,.200),(s*.065,.206,.200),(s*.018,.206,.200)],.00055,brass,2)

# Collapse source geometry to six semantic meshes, keeping originals in this generator.
from mathutils import Matrix
dg=bpy.context.evaluated_depsgraph_get()
parts=[]
for group,objects in G.items():
    cooked=[]
    for ob in objects:
        ev=ob.evaluated_get(dg)
        mm=bpy.data.meshes.new_from_object(ev,preserve_all_data_layers=True,depsgraph=dg)
        if len(mm.polygons)==0: continue
        mm.transform(ob.matrix_world)
        ready=bpy.data.objects.new(ob.name,mm)
        cooked.append(ready)
    bpy.ops.object.select_all(action='DESELECT')
    for o in cooked: S.collection.objects.link(o);o.select_set(True)
    bpy.context.view_layer.objects.active=cooked[0]
    if len(cooked)>1: bpy.ops.object.join()
    one=bpy.context.object
    one.name=group
    for ob in objects: bpy.data.objects.remove(ob,do_unlink=True)
    parts.append(one)
coords=[v.co for o in parts for v in o.data.vertices]
mi=Vector(tuple(min(v[i] for v in coords) for i in range(3)))
ma=Vector(tuple(max(v[i] for v in coords) for i in range(3)))
shift=Vector((-(ma.x+mi.x)*.5,-(ma.y+mi.y)*.5,-mi.z))
root=bpy.data.objects.new('typewriter',None);S.collection.objects.link(root)
for o in parts:
    o.data.transform(Matrix.Translation(shift));o.parent=root
    o.data.update()
S.render.engine='CYCLES'
S.render.threads_mode='FIXED';S.render.threads=2
out=P/'delivery'/'asset.glb'
bpy.ops.export_scene.gltf(filepath=str(out),export_format='GLB',export_yup=True, export_apply=False,export_draco_mesh_compression_enable=False,export_cameras=False,export_lights=False)
# Read the actual GLB header, nodes, primitives and accessor bounds, not source estimates.
with open(out,'rb') as f:
    mag,vs,flen=struct.unpack('<4sII',f.read(12))
    assert (mag,vs)==(b'glTF',2) and flen==out.stat().st_size
    n,kind=struct.unpack('<I4s',f.read(8));assert kind==b'JSON'
    gl=json.loads(f.read(n))
assert not (set(gl.get('extensionsRequired',[])) & {'KHR_draco_mesh_compression','EXT_meshopt_compression'})
assert not gl.get('cameras')
roots=gl['scenes'][gl.get('scene',0)]['nodes'];assert len(roots)==1
r=gl['nodes'][roots[0]]
assert r['name']=='typewriter' and not any(t in r for t in ['translation','rotation','scale','matrix'])
A=gl['accessors']
prims=[p for m in gl['meshes'] for p in m['primitives']]
assert all(p.get('mode',4)==4 and 'NORMAL' in p['attributes'] for p in prims)
assert all(im.get('bufferView') is not None and not im.get('uri') for im in gl.get('images',[]))
B=[A[p['attributes']['POSITION']] for p in prims]
mn=[min(a['min'][i] for a in B) for i in range(3)]
mx=[max(a['max'][i] for a in B) for i in range(3)]
dims=[b-a for a,b in zip(mn,mx)]
assert .54<=dims[0]<=.60 and .39<=dims[2]<=.46 and dims[1]<=.46 and abs(mn[1])<1e-6,(mn,mx)
assert abs(mn[0]+mx[0])<.000001 and abs(mn[2]+mx[2])<.000001
count=sum(A[p['indices']]['count']//3 if 'indices' in p else A[p['attributes']['POSITION']]['count']//3 for p in prims)
j=dict(slug='typewriter',bounds_min=mn,bounds_max=mx,dimensions_m=dims,triangles=count,material_count=len(gl['materials']),materials=len(gl['materials']),mesh_count=len(gl['meshes']),lights=[],credits='Original project asset by Dot / 04-typewriter. No third-party asset files. See CREDITS.md.',known_limitations=['Static display only; no moving keys or carriage.','No sheet of paper, story text, or trademark.','No dedicated LOD or collision mesh.'])
(P/'delivery'/'asset.json').write_text(json.dumps(j,indent=2)+'\n',encoding='utf8')
print(json.dumps(j))
