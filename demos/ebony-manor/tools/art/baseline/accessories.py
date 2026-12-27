import math, bpy, numpy as np
from math import sin,cos,pi
from mathutils import Vector,Matrix
from functools import lru_cache

def color(string):
    return tuple(((int(string[k:k+2],16)/255+.055)/1.055)**2.4 for k in (0,2,4))+(1.,)
def surface(name,c,rough=.55,metal=0.):
    if name in bpy.data.materials:return bpy.data.materials[name]
    m=bpy.data.materials.new(name)
    m.use_nodes=True
    p=m.node_tree.nodes.get('Principled BSDF')
    p.inputs['Base Color'].default_value=color(c)
    p.inputs['Roughness'].default_value=rough
    p.inputs['Metallic'].default_value=metal
    return m
def obj(name,v,f,m):
    mesh=bpy.data.meshes.new(name)
    mesh.from_pydata(v,[],f)
    mesh.update()
    for p in mesh.polygons:p.use_smooth=True
    ob=bpy.data.objects.new(name,mesh)
    bpy.context.collection.objects.link(ob)
    mesh.materials.append(m)
    return ob
def lathe(p,rows,m,res=40,ellipse=1,name='turned'):
    verts=[];faces=[]
    for k,(h,r) in enumerate(rows):
        for i in range(res):
            a=2*pi*i/res
            verts.append((p[0]+cos(a)*r,p[1]+sin(a)*r*ellipse,p[2]+h))
            j=i+res*k
            if k:faces.append((j-res,j-res-i+(i+1)%res,j-i+(i+1)%res,j))
    return obj(name,verts,faces,m)
def gem(p,r,m,elongate=1.):
    return lathe(p,[(r*sin(a)*elongate,r*cos(a))for a in np.linspace(-pi/2,pi/2,12)],m,16)
def thread(pts,rad,m):
    pts=list(map(Vector,pts))
    verts=[];faces=[]
    for i,p in enumerate(pts):
        d=(pts[min(len(pts)-1,i+1)]-pts[max(0,i-1)]).normalized()
        u=d.orthogonal().normalized() if i==0 else d.cross(w).normalized()
        w=u.cross(d).normalized()
        for k in range(8):
            a=math.tau*k/8
            verts.append(tuple(p+rad*(u*cos(a)+w*sin(a))))
            j=i*8+k;q=i*8+(k+1)%8
            if i:faces.append((j-8,j,q,q-8))
    return obj('Fillet',verts,faces,m)

def collar(x,y,z,r,depth,cloth,button,buttons=False):
    lathe((x,y,z),[(-.054,r*1.15),(-.025,r*1.05),(.005,r),(.013,r*.986),(.015,r*.878),(-.005,r*.765),(-.03,.02)],cloth,48,depth/r)
    if buttons:
        for s in [-1,1]:
            ob=gem((x+s*.032,y-depth-.016,z-.026),.026,button)
            for vert in ob.data.vertices:
                p=vert.co;p.x+=.35*(p.x-x-s*.032)
        gem((x,y-depth-.023,z-.03),.019,button)
def gown():
    pearl=surface('Pearl','ffedcf',.22,.16)
    gold=surface('Vermeil','eab669',.22,.83)
    jade=surface('Malachite','258374',.21,.21)
    silk=surface('Velvet Bow','722134',.41)
    collar(-.002,.006,1.61,.067,.078,silk,pearl)
    for n in [0,1]:
        for i in range(39):
            a=i*pi/38
            gem(((.112+n*.005)*cos(a),.018-.145*sin(a),1.56-(.104+n*.017)*sin(a)**2),.0057,pearl)
    gem((0,-.123,1.457),.013,gold,1.21)
    gem((0,-.132,1.452),.009,jade,1.18)
def detective():
    ivory=surface('Poplin','e8d0af',.71)
    scarf=surface('Maroon','611524',.61)
    gold=surface('Antique Gold','e4bd68',.254,.8)
    dark=surface('Enamel','1a3740',.26,.33)
    # Slender asymmetric silk scarf, flared tails and turned edge
    oxblood=surface('Silk','66232b',.55)
    lit=surface('Woven stripe','aa7046',.46)
    lathe((0,.011,1.621),[(-.041,.072),(-.025,.088),(-.012,.091),(.004,.085),(.011,.087),(.019,.078),(.02,.066),(.015,.047)],oxblood,56,1.26)
    def stripe(rows,base):
        coords=[];faces=[]
        for i,(x,y,z,w,tilt) in enumerate(rows):
            for j in range(17):
                a=(j-8)/8
                coords.append((x+a*w,y+a*a*.009+.003*cos(8*a)+.005*sin(i*2),z+a*tilt))
                if i and j:
                    k=i*17+j
                    faces.append((k-18,k-17,k,k-1))
        obj('Neckerchief',coords,faces,base)
        for j in (1,3,14,16):
            thread([(xx,yy-.001,zz) for xx,yy,zz in coords[j::17]],.0012,lit)
    stripe([(.017,-.196,1.228,.024,.012),(.009,-.197,1.269,.028,.001),(.007,-.195,1.306,.032,.001),(-.008,-.168,1.391,.039,.003),(-.015,-.138,1.462,.046,.002),(-.019,-.118,1.529,.048,.001),(-.021,-.112,1.575,.044,.012),(-.038,-.079,1.63,.03,.014)],oxblood)
    stripe([(-.036,-.206,1.353,.022,.013),(-.024,-.193,1.38,.03,0.),(-.004,-.16,1.44,.045,-.01),(.011,-.137,1.501,.042,-.013),(.018,-.122,1.543,.041,-.016),(.012,-.107,1.576,.051,-.013),(.028,-.095,1.632,.032,-.006)],scarf)
    # A pin in the tie, folded burgundy silk cravat and horn-and-brass buttons.
    gem((.006,-.145,1.496),.006,gold)
    for y,z in [(-.184,.95),(-.19,1.078),(-.191,1.205),(-.18,1.332)]:
        for side in [-1,1]:
            gem((side*.076,y+.004,z),.012,dark)
            gem((side*.076,y-.006,z),.004,gold)
    gem((.128,-.135,1.48),.009,gold)
    gem((.13,-.139,1.48),.007,dark)
    for i in range(3):
        thread([(.118,-.138,1.483),(.112+i*.008,-.14,1.495),(.111+i*.011,-.133,1.505)],.002,gold)
def service():
    pearl=surface('Starched linen','fff9f0',.74)
    gold=surface('Gold rim','eeb666',.19,.91)
    velvet=surface('Ink','1d1a25',.47)
    tea=surface('Tea','471901',.14)
    glaze=surface('Earthenware','fff4dd',.19)
    # Separate starched wing collar over the actual shirt.
    for z in (1.445,1.396,1.347):gem((.133,.055,z),.009,gold)
    for x in [-.405,-.247]:
        p=(x,-.187,1.369)
        lathe(p,[(0,.002),(.001,.041),(.01,.079),(.014,.078),(.009,.057),(.006,.002)],glaze)
        lathe(p,[(.011,.077),(.013,.078),(.015,.072)],gold)
        lathe(p,[(.004,.016),(.009,.022),(.017,.029),(.026,.037),(.059,.046),(.061,.043),(.04,.039),(.035,0)],glaze)
        lathe(p,[(.06,.0455),(.062,.0465),(.0625,.042)],gold)
        lathe(p,[(.055,.043),(.054,.042),(.054,0)],tea)
        thread([(x+.04+.018*cos(a),p[1],1.404+.014*sin(a)) for a in np.linspace(-2.,1.62,18)],.0033,glaze)
def dispatch_case():
    brass=surface('Buckle','d0984c',.32,.67)
    edge=surface('Burnished edge','2d1915',.41)
    leather=surface('Grain','5e2e1f',.49)
    threadcolor=surface('Thread','b77e47',.5)
    def bar(p,d,b,mat):
        bpy.ops.mesh.primitive_cube_add(size=1,location=p)
        box=bpy.context.object
        for v in box.data.vertices:v.co*=Vector(d)
        box.data.materials.append(mat)
        rounded=box.modifiers.new('Turned edge','BEVEL')
        rounded.width=b;rounded.segments=3
        bpy.ops.object.modifier_apply(modifier=rounded.name)
        return box
    x,y,z=-.291,-.183,.562
    bar((x,y,z),(.137,.475,.336),.019,edge)
    bar((x-.003,y,z),(.139,.457,.32),.009,leather)
    bar((x-.072,y,z+.081),(.017,.463,.144),.008,leather)
    bar((x-.084,y,z+.015),(.009,.461,.012),.003,edge)
    for s in [-1,1]:
        u=y+.147*s
        bar((x-.083,u,z),(.013,.032,.332),.004,edge)
        bar((x,u,z+.164),(.154,.033,.014),.003,edge)
        bar((x-.092,u,z+.029),(.01,.038,.053),.003,brass)
        bar((x-.097,u,z+.029),(.009,.025,.034),.003,leather)
        gem((x-.102,u,z+.026),.004,brass)
        for t in [-1,1]:
            bar((x-.081,u+t*.012,z-.079),(.004,.0018,.139),.0008,threadcolor)
            bar((x,y+.221*s,z+.151*t),(.151,.036,.034),.008,brass)
        bar((x,y+s*.081,.742),(.039,.022,.024),.005,brass)
    thread([(x,y-.082,.751),(x,y-.077,.806),(x+.003,y-.063,.824),(x+.004,y+.061,.824),(x,y+.078,.805),(x,y+.081,.751)],.013,edge)
    bar((x-.086,y,.636),(.004,.081,.045),.002,brass)
    bar((x-.091,y,.636),(.005,.073,.033),.002,edge)
    for i in [-1,0,1]: gem((x-.095,y+.021*i,.636),.0034,brass)
def shape(body,index):
    # Small corrections to the garment and posture in a single static tableau.
    q=body.data
    for vert in q.vertices:
        x,y,z=vert.co
        if index in (0,1,7):
            k=max(.0,min(1.,(1.37-z)/.62))
            k=k*k*(3.-2.*k)
            seat=min(1,max(0,(1.08-z)*3.))
            vert.co.x+=.023*math.sin(z*2.8)*k
            vert.co.y+=.076*seat*math.tanh(21*x)
            if x<0:
                arm=np.clip((-x-.18)/.075,0.,1.)
                vert.co.y-=arm*k*.09
                vert.co.x-=.019*k*arm
            if x>0:
                arm=np.clip((x-.18)/.069,0.,1.)
                vert.co.x+=.035*k*arm
                vert.co.y-=.014*k*arm
        elif index==2:
            k=max(0,min(1,(1.11-z)/.9))
            vert.co.x+=.058*k
            if z<.71:
                vert.co.y+=sin(24*x+1.4*z)*.012*k
    q.update()
def props(body,index):
    shape(body,index)
    if index==0:dispatch_case()
    if index in (0,1,7):detective()
    if index==5:service()
    if index==2:gown()

