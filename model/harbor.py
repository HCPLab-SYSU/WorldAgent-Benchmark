"""Mist Harbor architectural study. Run with Blender 4.3 in background."""
import bpy, math, random, sys, os
from math import sin,cos,pi,sqrt,atan2
from mathutils import Vector, Euler
from bpy_extras.object_utils import world_to_camera_view
from collections import defaultdict
bpy.ops.wm.read_factory_settings(use_empty=True)
s=bpy.context.scene
random.seed(702)
rand=random.uniform
pick=random.choice
def color(h):
    return [((int(h[i:i+2],16)/255+.055)/1.055)**2.4 for i in (0,2,4)]+[1]
def mat(h,rough=.55,metal=0):
    m=bpy.data.materials.new(h)
    m.diffuse_color=color(h)
    m.use_nodes=True
    sh=m.node_tree.nodes.get('Principled BSDF')
    sh.inputs['Base Color'].default_value=m.diffuse_color
    sh.inputs['Roughness'].default_value=rough
    sh.inputs['Metallic'].default_value=metal
    return m
white=mat('fcfaf3')
cream=mat('eaeceb')
tile=mat('e1e5ea')
stone=mat('c2ccdb')
metal=mat('8492a4',.26,.5)
blue=mat('1347f8',.32,.08)
ultra=mat('0c31b8',.31)
sky=mat('5c9fff',.3)
navy=mat('142359')
dark=mat('253353')
glass=mat('244893',.14,.33)
sand=mat('e5e3d2')
lamp=mat('ffbf48',.19)
orange=mat('ff5629')
# Shapes merged per material and edge treatment
part="port"
batches=defaultdict(lambda:([],[]))
def mesh(m,v,f,b=0):
    verts,faces=batches[part,m,b]
    n=len(verts)
    verts.extend(v)
    faces.extend([tuple(n+i for i in face) for face in f])
def build():
    for (key,m,b),(v,f) in batches.items():
        me=bpy.data.meshes.new(m.name)
        me.from_pydata(v,[],f)
        me.materials.append(m)
        ob=bpy.data.objects.new(m.name,me)
        ob['assembly']=key
        s.collection.objects.link(ob)
        if b:
            mod=ob.modifiers.new('Edge','BEVEL');mod.width=b;mod.segments=2;mod.harden_normals=True
            ob.modifiers.new('Surface','WEIGHTED_NORMAL')
def prism(m,base,top,b=0):
    n=len(base)
    mesh(m,base+top,[tuple(reversed(range(n))),tuple(range(n,2*n))]+[(i,(i+1)%n,(i+1)%n+n,i+n) for i in range(n)],b)
def box(x,y,z,w,d,h,m=white,b=.015,r=0):
    a=[(x+i*cos(r)-j*sin(r),y+i*sin(r)+j*cos(r)) for i,j in [(-w/2,-d/2),(w/2,-d/2),(w/2,d/2),(-w/2,d/2)]]
    prism(m,[(i,j,z-h/2) for i,j in a],[(i,j,z+h/2) for i,j in a],b)
def poly(points,z,t,m,b=.02):
    prism(m,[(x,y,z) for x,y in points],[(x,y,t) for x,y in points],b)
def cyl(x,y,z,a,d,h,m=white,n=32,b=.009):
    def ring(rad,t): return [(x+rad*cos(i*2*pi/n),y+rad*sin(i*2*pi/n),t) for i in range(n)]
    prism(m,ring(a,z),ring(d,z+h),b)
def rod(p,q,r,m=metal,n=7):
    p=Vector(p);q=Vector(q)
    u=(q-p).normalized().orthogonal().normalized()
    v=(q-p).normalized().cross(u)
    a=[(cos(i*2*pi/n)*u+sin(i*2*pi/n)*v)*r for i in range(n)]
    prism(m,[tuple(i+p) for i in a],[tuple(i+q) for i in a])
def rail(p,q,num,m=white,h=.26):
    p=Vector(p);q=Vector(q);u=Vector((0,0,h))
    for j in range(num+1):
        c=p+(q-p)*j/num
        rod(c,c+u,.014,m)
    for j in [.48,1]:rod(p+j*u,q+j*u,.014,m)
def rock(x,y,z,size,high):
    n=pick([5,6,7])
    a=rand(0,2*pi)
    r=[rand(.77,1.14)*size for i in range(n)]
    def layer(h,scale):
        return [(x+cos(i*2*pi/n+a)*k*scale,y+sin(i*2*pi/n+a)*k*scale,z+h*high+rand(-.1,.11)*high) for i,k in enumerate(r)]
    low=layer(-.2,1);mid=layer(.5,rand(.75,1.07));top=layer(1,rand(.15,.73))
    m=pick([stone,cream,tile,cream])
    for i in range(n):
        j=(i+1)%n
        for base,t in [(low,mid),(mid,top)]:mesh(m,[base[i],base[j],t[j],t[i]],[(0,1,2),(0,2,3)])
    mesh(m,top,[tuple(range(n))])
def pine(x,y,z,h,m=None):
    if m==None:m=pick([cream,tile,white,stone,stone,white])
    cyl(x,y,z,.04,.026,h*.44,metal,8,0)
    for i in range(3):
        cyl(x,y,z+h*(.15+.185*i),(.205-.035*i)*h,.004,h*(.48-.02*i),m,11,.004)
def tree(x,y,z,h):
    cyl(x,y,z,.05,.03,h*.65,stone,8,0)
    for i in range(4):
        a=i*2*pi/3
        rock(x+.13*h*cos(a),y+.13*h*sin(a),z+h*(.24+.09*i),.245*h,.49*h)
def house(x,y,z,w,d,h,roof=blue,hospital=False):
    box(x,y,z+h*.5,w,d,h,white,.034)
    box(x,y,z+.06,w+.07,d+.07,.12,stone)
    peak=w*.34
    tri=[(x-w*.56,y+d*.55,z+h),(x+w*.56,y+d*.55,z+h),(x,y+d*.55,z+h+peak)]
    prism(roof,[(i,y-d*.55,k) for i,j,k in tri],tri,.015)
    for i in range(1,11):
        for sign in [-1,1]:
            rod((x,y+d*(i/10-.55),z+h+peak+.003),(x+sign*w*.56,y+d*(i/10-.55),z+h),.009,roof)
    box(x+w*.24,y+d*.18,z+h+peak*.7,.16,.15,.52,cream)
    box(x+w*.24,y+d*.18,z+h+peak*.7+.28,.2,.2,.06,roof)
    levels=2 if h>1.1 else 1
    for l in range(levels):
        for i in range(3):
            u=x+(i-1)*w*.307
            v=z+h*(l+.52)/levels
            if i==1 and l==0:
                box(u,y-d*.5,z+.27,.25,.06,.54,blue)
                box(u,y-d*.5-.04,z+.56,.33,.14,.046,white)
            else:
                box(u,y-d*.5,v,.172,.03,.24,glass,.005)
                box(u,y-d*.5-.02,v-.13,.21,.045,.03,white)
        for i in range(4):
            for side in [-1,1]:
                box(x+side*w*.5,y+d*((i+.5)/4-.5),v,.03,.13,.234,glass,.005)
    if hospital:
        for w1,h1 in [(.6,.2),(.2,.6)]:box(x-.2,y-.5,z+h+.405,w1,h1,.085,blue)
        box(x,y-d*.553,z+h+.22,.13,.031,.36,white)
        box(x,y-d*.553,z+h+.22,.36,.031,.13,white)
def pier(x,y,z,w,d):
    count=int(d/.146)
    for j in range(count):box(x,y-d*.5+d*(j+.5)/count,z,w,d/count-.008,.11,sand,.006)
    for i in [-1,1]:
        for j in range(4):
            u=x+i*w*.43;v=y-d*.45+j*d*.3
            cyl(u,v,-.1,.06,.06,z+.28,dark,12)
            cyl(u,v,z+.18,.07,.07,.046,cream,12)
def steps(x,y,z,width,h,n):
    for i in range(n):
        box(x,y+(i+.5)*.14,z+(i+1)*h/(2*n),width,.146,h*(i+1)/n,white,.006)
    for a in [-1,1]:
        u=x+.46*a*width
        rail((u,y,z+.06),(u,y+n*.14,z+h+.06),max(1,n//4),metal,.29)
# Water slab and fine directional swell
water=mat('127bff',.205,.22)
deep=mat('0c48d5',.24,.18)
for m in [water,deep]:
    sh=m.node_tree.nodes.get('Principled BSDF')
    sh.inputs['Coat Weight'].default_value=.4
    sh.inputs['Coat Roughness'].default_value=.13
    nt=m.node_tree
    pos=nt.nodes.new('ShaderNodeNewGeometry')
    sep=nt.nodes.new('ShaderNodeSeparateXYZ');nt.links.new(pos.outputs['Position'],sep.inputs[0])
    mul=nt.nodes.new('ShaderNodeVectorMath');mul.operation='MULTIPLY';mul.inputs[1].default_value=(.9,1.8,1)
    nt.links.new(pos.outputs['Position'],mul.inputs[0])
    noise=nt.nodes.new('ShaderNodeTexNoise');noise.inputs['Scale'].default_value=4.4;noise.inputs['Detail'].default_value=3
    nt.links.new(mul.outputs[0],noise.inputs[0])
    if m==water:
        bump=nt.nodes.new('ShaderNodeBump');bump.inputs['Strength'].default_value=.39;bump.inputs['Distance'].default_value=.058
        nt.links.new(noise.outputs['Fac'],bump.inputs['Height']);nt.links.new(bump.outputs[0],sh.inputs['Normal'])
    r=nt.nodes.new('ShaderNodeMapRange')
    nt.links.new(sep.outputs['Z' if m==deep else 'Y'],r.inputs[0]);r.inputs[1].default_value=-1.25 if m==deep else -6;r.inputs[2].default_value=.02 if m==deep else 4
    ramp=nt.nodes.new('ShaderNodeValToRGB')
    ramp.color_ramp.elements[0].color=color('0a2491' if m==deep else '145bf1')
    ramp.color_ramp.elements[1].color=color('2783fa' if m==deep else '4bcffa')
    nt.links.new(r.outputs[0],ramp.inputs[0]);nt.links.new(ramp.outputs[0],sh.inputs['Base Color'])
box(0,0,-.63,14,12,1.22,deep,.055)
box(0,0,-.038,14,12,.087,water,.035)
# stone quay & residential terrace
poly([(-7,-1.45),(-5.3,-1.45),(-5.3,-2.15),(-3,-2.15),(-3,5.98),(-7,5.98)],-.08,.46,cream)
box(-5.26,3.59,.97,3.47,4.79,1.09,tile,.04)
box(-5.25,3.59,1.525,3.48,4.79,.12,white)
house(-5.9,-.36,.46,1.36,1.4,1.06,stone)
house(-4.18,-.76,.46,1.12,1.61,.84,blue)
house(-4.53,2.45,1.58,1.28,1.35,1.17,white)
house(-6.12,2.56,1.58,1.28,1.5,1.65,blue)
house(-5.96,4.74,1.58,1.55,1.47,1,stone)
steps(-3.97,.12,.46,.58,1.12,8)
for i in range(13):
    x=rand(-6.72,-3.91)
    pine(x,5.7,1.57,rand(.74,1.56))
for i in range(27):
    rock(rand(-6.71,-5.1),rand(-2.16,-1.46),-.04,rand(.14,.465),rand(.25,.75))
for i in range(6):pine(-6.8,rand(-1.08,1.44),.44,rand(.8,1.65))
pier(-4.05,-3,.36,.62,1.8)
rail((-6.8,-1.38,.47),(-5.31,-1.38,.47),5,metal)
# radio truss
x=-4.24;y=4.52
box(x,y,1.89,.84,.88,.62,cream)
for i in range(4):
    a=i*pi*.5+.785
    def tr(a,k):
        rad=.465-.066*k
        return (x+cos(a)*rad,y+sin(a)*rad,2.18+.46*k)
    rod(tr(a,0),tr(a,6),.031,metal)
    for k in range(6):
        rod(tr(a,k),tr(a+pi*.5,k+1),.017,blue if k%2 else white)
        rod(tr(a,k),tr(a+pi*.5,k),.019,metal)
rod((x,y,4.87),(x,y,5.63),.03,blue)
cyl(x,y,5.63,.057,.057,.11,orange)
# rocky headland with hospital, lighthouse
poly([(-.15,-1.95),(1.62,-1.95),(1.62,-1.54),(5,-1.54),(6.99,.03),(6.99,5.99),(-.15,5.99)],-.07,.51,cream)
poly([(1.2,.08),(4.82,-.48),(6.35,1.06),(6.35,5.97),(1.2,5.97)],.42,2.07,tile)
poly([(1.2,.08),(4.82,-.48),(6.35,1.06),(6.35,5.97),(1.2,5.97)],2.05,2.2,white)
for i in range(78):
    x=rand(1.77,6.31)
    y= -2.3+.28*(x-3)**2
    rock(x,y+rand(-.54,.52),-.16,rand(.26,.67),rand(.41,1.19))
    rock(x,y+.93+rand(.05,.45),.2,rand(.43,.75),rand(.82,1.95))
for i in range(27):
    y=rand(1,5.59)
    rock(6.52,y,0,rand(.27,.48),rand(1.72,2.4))
for i in range(19):
    x=rand(4.7,6.08);y=rand(1.55,5.74)
    pine(x,y,2.19,rand(.84,2.36))
for i in range(11):
    pine(rand(1.48,4.32),rand(5.34,5.73),2.19,rand(.9,1.9))
for i in range(6):pine(rand(1.56,2.75),rand(.49,1.63),2.2,rand(.63,1.65))
house(2.86,3.86,2.2,2.19,2.5,1.22,stone,True)
# clinic cross on west face
box(1.747,3.86,3.22,.09,.93,.9,white)
box(1.68,3.86,3.22,.05,.65,.23,blue)
box(1.68,3.86,3.22,.05,.23,.65,blue)
for i in range(10):rock(rand(3.51,5.69),rand(-3.3,-2.51),-.08,rand(.09,.39),rand(.12,.48))
steps(1.38,-1.82,.5,.62,1.70,14)
rail((1.25,.55,2.22),(1.25,4.89,2.22),13,metal)
pier(.45,-2.87,.35,.87,2.12)
# lighthouse, turning gallery, rail and glazed lantern
x,y,z=4.1,.93,2.2
for a,d,h,m in [(1.05,1.05,.18,cream),(.89,.84,.26,stone),(.77,.694,.74,white),(.695,.614,.8,blue),(.615,.541,.74,white),(.542,.461,.79,blue),(.461,.417,.44,white),(.435,.68,.21,white),(.738,.738,.087,navy),(.703,.703,.085,white),(.459,.459,.13,navy),(.42,.42,.61,glass),(.52,.52,.08,white),(.56,.17,.32,blue),(.14,.08,.13,navy),(.035,.026,.245,metal)]:
    cyl(x,y,z,a,d,h,m,56,.012);z+=h
for i in range(20):
    def pos(i,r,h):return (x+r*cos(i*pi/10),y+r*sin(i*pi/10),h)
    rod(pos(i,.66,6.49),pos(i,.66,6.84),.016,navy)
    for v in [6.66,6.84]:rod(pos(i,.66,v),pos(i+1,.66,v),.015,navy)
    if i%2==0:rod(pos(i,.43,6.6),pos(i,.43,7.2),.026,white)
box(x,y-.725,2.99,.34,.14,.72,navy,.04)
for i in range(4):
    box(x,y-.71+i*.081,3.55+i*.68,.13,.061,.25,navy,.025)
# inner and outer lock gates
for j,key in [(-1.11,"east"),(3.45,"west")]:
    part="port"
    for x in [-3,-.15]:
        box(x,j,.53,.48,.55,1.1,stone)
        box(x,j,1.06,.54,.65,.18,white)
        box(x,j,1.35,.29,.38,.54,blue)
        box(x,j,1.64,.34,.44,.08,white)
        for a in [-1,1]:
            box(x+.17*a,j-.215,1.17,.056,.06,1.34,navy,.008)
        rod((x-.19,j-.232,1.74),(x+.19,j-.232,1.74),.105,metal,16)
        box(x,j,1.88,.43,.61,.072,blue)
        part=key+'Signal'
        cyl(x,j,1.93,.072,.072,.12,orange,12)
        part=key+'Balance'
        box(x,j-.25,.42,.26,.082,.37,blue)
        part='port'
        for a in [-1,1]:rod((x+.07*a,j-.29,.31),(x+.07*a,j-.29,1.75),.013,metal)
        box(x,j+.02,.345,.39,.59,.68,stone)
        # Numbered enamel signs mounted on the approach faces
        for d in [-1,1]:
            box(x,j+d*.321,1.3,.29,.04,.37,navy,.01)
            for z0 in ([1.19,1.30,1.41] if key=='east' else [1.19]):
                box(x,j+d*.345,z0,.148,.014,.025,white,0)
            if key=='west':
                box(x,j+d*.345,1.31,.024,.014,.22,white,0)
            else:
                for sign in [-1,1]:
                    box(x+sign*.063,j+d*.345,1.30+sign*.056,.024,.014,.11,white,0)
    part=key
    for a in [-2.26,-.89]:
        box(a,j,.24,1.37,.18,1.15,ultra)
        for z in [.12,.8]:
            box(a,j,z,1.36,.25,.075,metal)
        for r in [1,-1]:rod((a-.62,j-.117,.46-.31*r),(a+.62,j-.117,.46+.31*r),.037,sky)
        rail((a-.62,j-.12,.855),(a+.62,j-.12,.855),4,white,.22)
    for i in range(9):
        box(-2.91+i*.334,j-.125,.395,.044,.06,.775,sky,.005)
part="port"
for x in [-3.06,-.05]:
    for i in range(14):box(x,-1.71+.56*i,.24,.21,.515,.61,tile,.016)
    for j in [.3,1,1.7,2.4]:
        cyl(x,j,.55,.084,.084,.135,navy,12)
        cyl(x,j,.68,.11,.11,.05,blue,12)
    for j in [-1.8,4.2]:
        rail((x,j,.52),(x,j+.4,.52),2,metal)
for i in range(3):
    box(.59,1.5+i*.91,.75,.6,.56,.54,white)
    cyl(.59,1.5+i*.91,1,.22,.22,.12,blue)
rail((-.01,.02,.52),(-.01,2.85,.52),7,white)
# rescue boat
def boat(x,y,f):
    def ring(z,r):
        return [(x+a*r*f,y+b*r*f,z*f) for a,b in [(-1.62,-.57),(.78,-.57),(1.28,-.42),(1.77,0),(1.28,.42),(.78,.57),(-1.62,.57)]]
    # Form the hull around transverse frames with a rising sheer at the bow.
    def shell(height,beam):
        frames=[(-1.61,.47),(-1.49,.55),(-1.18,.57),(.4,.57),(.75,.55),(1.04,.49),(1.32,.36),(1.6,.163),(1.76,.017)]
        return [(x+u*f*(.78+.22*beam),y+side*width*f*beam,(height+.109*max(0,u/1.76)**3)*f) for side,row in [(-1,frames),(1,reversed(frames))] for u,width in row]
    for m,z,h,r,k in [(navy,-.26,.067,.48,.88),(blue,.067,.154,.88,.94),(navy,.154,.40,.94,1),(white,.4,.46,1,1),(blue,.46,.505,1,1),(tile,.505,.51,.97,.95)]:
        prism(m,shell(z,r),shell(h,k),.006)
    def B(a,b,c,w,d,h,m):box(x+a*f,y+b*f,c*f,w*f,d*f,h*f,m)
    B(.07,0,.69,1.64,.88,.39,white)
    B(.16,0,.99,1.46,.84,.29,glass)
    B(.16,0,1.165,1.63,1,.096,white)
    B(.16,0,1.236,1.51,.92,.076,blue)
    for a in [-.55,-.2,.15,.5,.86]:
        for i in [-1,1]: B(a,i*.42,.98,.049,.057,.32,white)
    for a in [-1.28,-.83,-.36,.13,.56,.98]:
        rod((x+a*f,y-.52*f,.36*f),(x+a*f,y-.617*f,.36*f),.104*f,navy,14)
    B(-.92,.14,1.01,.26,.32,1.16,navy)
    B(-.92,.14,1.39,.28,.34,.15,white)
    B(.24,0,1.72,.042,.042,.95,metal)
    B(.24,0,1.86,.56,.055,.053,white)
    B(.08,0,2.09,.32,.022,.18,orange)
    B(-1.27,-.19,.655,.42,.39,.29,sand)
    p=ring(.49,.97)
    for i in range(1,5):rail(p[i],p[i+1],3,white,.23*f)
    for i in [-1,1]:rail((x-1.55*f,y+.54*f*i,.5*f),(x+.74*f,y+.54*f*i,.5*f),7,white,.2*f)
part='launch'
boat(-1.65,-3.91,.967)
part='port'
box(.59,1.94,1.53,.99,2.62,.116,blue)
for a in [-1,1]:
    for j in [.77,3.12]: box(.59+.43*a,j,1.02,.07,.07,1.0,white)
    for j in [1.42,2.43]:
        rod((.59,j,.72),(.07,j,.72),.085,blue)
        rod((.07,j,.72),(.07,j,.03),.085,blue)
# Tide gauge
box(-2.95,.28,.633,.069,.19,1.28,white)
for j in range(11):
    box(-2.90,.28,.08+j*.11,.018,.158 if j%2 else .083,.036,blue)
part='chamber'
box(-1.577,1.17,-.276,2.863,4.55,.542,water,.005)
part='port'

for x,y in [(2.47,-4.38),(5.63,-1.7),(-5.6,-4.51)]:
    cyl(x,y,0,.134,.11,.15,blue,18)
    cyl(x,y,.15,.053,.044,.29,white,14)
    cyl(x,y,.44,.055,.045,.115,orange,14)
for i in range(52):
    a=rand(-6.7,5.97);v=rand(-5.81,-2.5)
    if (a<2 and a>-3.55) or v<-4.77:
        box(a,v,.012,rand(.035,.22),.026,.012,pick([white,sky,sky]),0,.09)
build()
s.world=bpy.data.worlds.new("Porcelain")
s.world.use_nodes=True
s.world.node_tree.nodes['Background'].inputs[0].default_value=(.73,.829,1,1)
s.world.node_tree.nodes['Background'].inputs[1].default_value=.57
def area(p,power,diameter,c):
    l=bpy.data.lights.new("soft",type='AREA')
    l.energy=power;l.shape='DISK';l.size=diameter;l.color=c
    ob=bpy.data.objects.new("studio light",l)
    s.collection.objects.link(ob);ob.location=p
    ob.rotation_euler=(-Vector(p)).to_track_quat('-Z','Y').to_euler()
area((-8,-7,14),3050,6.5,(1,.946,.884))
area((4,7,10),1550,6,(.85,.93,1))
s.camera=bpy.data.objects.new('Camera',bpy.data.cameras.new('Lens'));s.collection.objects.link(s.camera)
cam=s.camera
s.render.engine='CYCLES'
s.cycles.max_bounces=4;s.cycles.use_denoising=False
s.cycles.use_adaptive_sampling=True
s.render.film_transparent=True
s.render.image_settings.file_format='PNG'
s.render.image_settings.color_mode='RGBA'
s.view_settings.view_transform='AgX'
s.view_settings.look='AgX - Medium High Contrast'
s.view_settings.exposure=-.19
def shot(a,alt,scale,look):
    cam.data.type='ORTHO';cam.data.ortho_scale=scale
    theta=math.radians(a);el=math.radians(alt)
    vec=Vector((sin(theta)*cos(el),-cos(theta)*cos(el),sin(el)))
    cam.location=Vector(look)+vec*35
    cam.rotation_euler=(-vec).to_track_quat('-Z','Y').to_euler()
    bpy.context.view_layer.update()
shots=[
    (34,30,19.45,(0,0,1.14)),(-27,44,19.85,(0,0,.79)),(111,27,20,(0,0,1.7)),
    (19,53,11.1,(-1,0,.9)),(-56,29,10.85,(3.2,1.3,3.4)),(32,24,11.4,(-3.5,1.45,2.35))]
if __name__=='__main__' and '--' in sys.argv and 'bake' not in sys.argv:
    args=sys.argv[sys.argv.index('--')+1:]
    w=int(args[0]);s.cycles.samples=int(args[1])
    for j in args[2:]:
        index=int(j)
        s.render.resolution_x=w;s.render.resolution_y=int(w*(.86 if index<3 else .815))
        shot(*shots[index])
        # The offline overview uses the same heading and initial level as the viewer.
        for ob in s.objects:
            if ob.get('assembly')=='launch':
                ob.rotation_euler.z=-pi/2
                ob.location=(2.335,-.48,.27)
            if ob.get('assembly')=='chamber':
                ob.location.z=.27
        for label,p in [('radio',(-4.24,4.52,4.45)),('boat',(-1.575,1.17,1.27)),('hospital',(2.86,3.86,3.8)),('lock',(-1.58,-1.11,.92)),('lighthouse',(4.1,.93,6.92))]:
            coord=world_to_camera_view(s,cam,Vector(p))
            print('SPOT',index,label,round(coord.x*100,2),round((1-coord.y)*100,2))
        s.render.filepath=os.path.abspath('view%d-%d.png'%(index,w))
        bpy.ops.render.render(write_still=True)

# Bake contact shading and pack indexed triangles. Z is up in the browser too.
def bake():
    import gzip,json,struct
    from mathutils.bvhtree import BVHTree
    from pathlib import Path
    dg=bpy.context.evaluated_depsgraph_get()
    groups=defaultdict(list)
    verts=[];faces=[]
    objects=[]
    for obj in s.objects:
        if obj.type!='MESH':continue
        # Use the original geometry for small details.
        me=obj.evaluated_get(dg).data if len(obj.modifiers) and obj.modifiers[0].width>.019 and len(obj.data.vertices)<1600 else obj.data
        me.calc_loop_triangles()
        key=obj['assembly']
        material=me.materials[0]
        if material.name==water.name and key=='port':key='sea'
        if material.name==deep.name:key='base'
        objects.append((key,me,material))
        if key=='port':
            start=len(verts)
            verts.extend([v.co.copy() for v in me.vertices])
            faces.extend([tuple(start+k for k in t.vertices) for t in me.loop_triangles])
    tree=BVHTree.FromPolygons(verts,faces,all_triangles=True)
    # Fibonacci distribution over unit sphere
    rays=[]
    for k in range(36):
        h=2*(k+.5)/36-1
        rays.append(Vector((cos(k*2.399963)*sqrt(1-h*h),sin(k*2.399963)*sqrt(1-h*h),h)))
    def shade(p,n):
        occluded=total=0
        source=p+n*.023
        for d in rays:
            q=n.dot(d)
            if q<=0:continue
            total+=q
            hit=tree.ray_cast(source,d,1.37)[-1]
            if hit is not None:occluded+=q*(1-hit/1.37)
        return max(.22,1-.93*occluded/max(.01,total))
    pack=defaultdict(lambda: [bytearray(),[],{}])
    count=0
    for key,me,m in objects:
        buf,indices,table=pack[key]
        tint=m.diffuse_color[:3]
        if key=='base':tint=[1]*3
        ao=[]
        for v in me.vertices:
            ao.append(shade(v.co,v.normal) if key=='port' else .93)
        for t in me.loop_triangles:
            n=t.normal
            for i in t.vertices:
                p=me.vertices[i].co
                data=struct.pack('<hhhbbbBBB',*[round(q*3800) for q in p],*[round(q*127) for q in n],*[round((min(1,c*ao[i]))**(1/2.2)*255) for c in tint])
                if data not in table:
                    table[data]=len(table);buf.extend(data)
                indices.append(table[data])
        count+=len(me.loop_triangles)
    header=[];body=bytearray()
    for key,(buf,indices,table) in pack.items():
        header.append([key,len(table),len(indices)])
        body.extend(buf)
        body.extend(struct.pack('<%dI'%len(indices),*indices))
    dest=Path(__file__).resolve().parent.parent/'assets'/'mist.mesh'
    with gzip.GzipFile(str(dest),'wb',mtime=0) as out:
        out.write((json.dumps(header)+'\n').encode());out.write(body)
    # A file:// preview cannot fetch the binary mesh in most browsers.
    import base64
    offline = base64.b64encode(dest.read_bytes()).decode('ascii')
    dest.with_name('mesh-local.js').write_text(f'window.harborMesh = "{offline}";\n',encoding='ascii')
    print(count,'triangles',header)
if 'bake' in sys.argv:bake()
