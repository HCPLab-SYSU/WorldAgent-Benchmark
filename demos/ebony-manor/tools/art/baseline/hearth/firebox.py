"""The extinguished fireplace is dark inside; the coals share two emissive finishes."""
from workshop import *
from random import Random
rng=Random(4241)
def wood(a,b,r,tint):
    u=Vector(a);v=Vector(b)
    axis=(v-u).normalized()
    k=axis.cross(Vector((0,1,0))).normalized()
    m=k.cross(axis).normalized()
    angles=np.linspace(0,tau,13,endpoint=False)
    radius=[r*rng.uniform(.92,1.1)for _ in angles]
    def loc(t,angle,f):
        return u.lerp(v,t)+(m*cos(angle)+k*sin(angle))*f
    profiles=[]
    for t in [0,.07,.42,.88,.97,1.]:
        profiles.append([loc(t,ang,rad*rng.uniform(.94,1.08))for ang,rad in zip(angles,radius)])
    sweep(tint,profiles)
    for i,ang in enumerate(angles):
        j=(i+1)%len(angles)
        if i%3!=0:
            pts=[loc(.05+q*.912,rng.uniform(-.015,.015)+ang,radius[i]*1.018)for q in np.linspace(0,1,7)]
            tube('metal' if i%2 else 'coal',pts,.003,4)
        if i%3==0:
            knots=[.01,.07,.106,.143,.23,.42,.51]
            start=rng.random()*.45
            pts=[loc(start+t,ang+.13*sin(42*t),radius[i]*1.056)for t in knots]
            tube('coals' if i%2 else 'crack',pts,[.002,.003,.006,.003,.005,.002,.0004],4)
    for t in [0,1]:
        for fs in [.86,.54,.3]:
            path=[loc(t+(1 if t else -1)*.0017,ang,r*fs)for ang in np.linspace(0,tau,13)]
            tube('ash',path,.0018,4)
        if rng.random()>.32:
            ang=rng.random()*tau
            tube('coals',[loc(t,ang,r),loc(t+(1 if t else -1)*.0032,ang+.4,r*.42),loc(t,ang,0)],.003,4)

def lump(x,y,z,w,mat):
    # Irregular cracked nuggets. Profile is deliberately low and broken.
    n=rng.randrange(5,9)
    edge=[(rng.uniform(.7,1.14)*cos(i*tau/n),rng.uniform(.65,1.08)*sin(i*tau/n))for i in range(n)]
    layers=[]
    for h,scale in [(-.42,.51),(-.12,1.),(.18,.913),(.48,.64),(.61,.307)]:
        layers.append([(x+dx*scale*w,y+w*(h+rng.uniform(-.093,.093)),z+dz*scale*w*.831) for dx,dz in edge])
    sweep(mat,layers)

def charred(a,b,r):
    # Bark mosaics broken into irregular flakes, leaving lines of incandescent sap.
    u=Vector(a);v=Vector(b);axis=(v-u).normalized()
    k=axis.cross(Vector((0,1,0))).normalized()
    m=k.cross(axis).normalized()
    def pos(t,angle,rad):
        return u.lerp(v,t)+(m*cos(angle)+k*sin(angle))*rad
    n=17
    rows=[]
    for t in [0.,.03,.96,1.]:
        rows.append([pos(t,i*tau/n,r*.873)for i in range(n)])
    sweep('smoulder',rows)
    for k0 in range(n):
        a0=tau*k0/n
        a1=tau*(k0+1)/n
        t=0.
        while t<.99:
            f=rng.uniform(.062,.287)
            t1=min(1.,t+f)
            if 1.-t1<.07:t1=1.
            h=r*rng.uniform(.923,1.031)
            gap=rng.uniform(.008,.024)
            knot=rng.uniform(-.006,.018)
            chip=[pos(t+knot,a0+gap,h*.98),pos(t-knot,a1-gap,h),pos(t1-.003,a1-gap,h),pos(t1+knot,a0+gap,h*.97)]
            inner=[pos(t+knot,a0+gap,r*.82),pos(t-knot,a1-gap,r*.82),pos(t1-.003,a1-gap,r*.82),pos(t1+knot,a0+gap,r*.82)]
            sweep(rng.choice(['coal','ash','carbon','carbon','carbon','cinders','oak','coal','coal','carbon']),[inner,chip])
            if rng.random()>.51:
                line=[pos(t+p*(t1-t),a0+sin(23*p)*.017,r*.999) for p in (.03,.27,.52,.61,.96)]
                tube(rng.choice(['coals','crack','coals']),line,[.0009,.0031,.002,.0018,.0004],4)
            if rng.random()>.70:
                line=[pos(t+p*(t1-t),a1-.08,r*.99)for p in (.02,.29,.34,.71)]
                tube('ash',line,.0016,4)
            t=t1+.007
    for t in [-.006,1.006]:
        tube('coal',[pos(t-.002,0,0),pos(t+.002,0,0)],r*.901,16)
        for i in range(4):
            radius=r*(.237+i*.188)
            path=[pos(t+(-.0025 if t<0 else .0025),ang,radius*rng.uniform(.93,1.03))for ang in np.linspace(0,tau,21)]
            tube('coals' if i==3 else 'carbon',path,.0021,4)
        for j in range(5):
            ang=j*tau/5+.264
            f=t+(-.0025 if t<0 else .0025)
            tube('ash' if j%2 else 'coals',[pos(f,ang,r*.837),pos(f,ang+.142,r*.516),pos(f,ang+.168,r*.38)],.0015,4)

def coals():
    box('black',0,.535,.015,1.241,.99,.026)
    for layer in range(10):
        for n in range(5):
            w=.237
            x=.24*n-.48
            if layer%2:
                x+=.119
            if abs(x)>.547:
                w=.107
                x=.541
            box('darkred' if rng.random()>.63 else 'coal',x,.112+layer*.093,.034,w,.089,.021,.004)
        if layer%2:box('coal',-.541,.112+layer*.093,.034,.107,.089,.021,.004)
    box('coals',0,.107,.21,.931,.03,.22,.004)
    for k in range(80):
        x=rng.uniform(-.474,.474);z=rng.uniform(.102,.369)
        y=.093+rng.random()*.039
        sz=rng.uniform(.012,.056)
        lump(x,y,z,sz,rng.choice(['coal','coals','coals','coal','ash','crack']))
    for x in np.linspace(-.5,.5,8):
        tube('metal',[(x,.121,.079),(x,.145,.241),(x,.177,.354)],.015)
    charred((-.492,.218,.256),(.436,.23,.277),.072)
    wood((-.371,.233,.101),(.341,.272,.12),.065,'coal')
    charred((-.401,.289,.32),(.182,.367,.09),.068)
    charred((.18,.197,.364),(.463,.294,.096),.05)
    charred((-.099,.32,.117),(.223,.342,.33),.051)
    for x in np.linspace(-.39,.39,19):
        x+=rng.uniform(-.027,.027)
        z=rng.uniform(.113,.224)
        lump(x,.278+rng.random()*.027,z,.027,rng.choice(['smoulder','coals','crack']))
    for k in range(115):
        x=rng.uniform(-.46,.46);z=rng.uniform(.317,.391)
        lump(x,rng.uniform(.108,.158),z,rng.uniform(.011,.042),rng.choice(['coal','ash','carbon','coal','crack','coals']))
    for k in range(17):
        x=rng.uniform(-.484,.475);z=rng.uniform(.405,.478)
        lump(x,.063,z,rng.uniform(.006,.024),rng.choice(['coal','ash','carbon']))

def grille():
    # Fretwork rail, andirons with polished ball finials and turned feet
    for h,r,key in [(.106,.017,'bronze'),(.128,.009,'gold'),(.26,.012,'bronze'),(.282,.007,'gold')]:
        tube(key,[(-.53,h,.431),(.53,h,.431)],r,10)
    for side in (-1,1):
        x=.521*side
        turn('bronze',(x,.062,.431),[(0,.055),(.024,.055),(.034,.038),(.07,.025),(.084,.034),(.101,.036),(.15,.021),(.18,.015),(.194,.031),(.218,.036),(.239,.026),(.266,.017),(.278,.031),(.288,.039)],16)
        oval('gold',(x,.382,.431),.047,.051,.047,16,11)
        turn('gold',(x,.414,.431),[(0,.024),(.028,.017),(.039,.007)],14)
        for y in [.171,.306,.35]:
            ring('gold',(x,y,.431),.033,.006,17,'y')
        for s in (-1,1):
            bez('bronze',[(x,.163,.424),(x+s*.08,.124,.427),(x+s*.086,.112,.451),(x+s*.089,.067,.471)],.011,8)
            oval('bronze',(x+s*.088,.071,.469),.025,.012,.021,9,5)
        tube('metal',[(x,.146,.426),(x,.146,.053)],.016)
    for i in range(-4,5):
        x=i*.1055
        for s in (-1,1):
            bez('bronze',[(x,.13,.432),(x+s*.012,.167,.433),(x+s*.087,.21,.433),(x+s*.039,.249,.433),(x,.262,.433)],.005,10,6)
        oval('gold',(x,.194,.44),.011,.016,.009,8,5)
        box('bronze',x,.189,.429,.007,.123,.007)
    for i in range(-5,6):
        oval('gold',(i*.086,.104,.447),.0068,.0068,.0026,7,4)

