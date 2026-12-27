"""Original tea service, books, flowers, table lamps and salon furniture."""
from random import Random
from atelier import box, circ, disk, export, frame, grid, lathe, patch, wire, cos, sin, tau, pi

gold, brass, ink, wood = "Parcel gilt", "Old brass", "Ebonised", "Rosewood"
rng = Random(1904)


def book(x,y,z,yaw,cover):
    with frame((x,y,z),yaw):
        box("Laid paper",0,.027,0,.213,.042,.294)
        for h in [.004,.05]:
            box(cover,0,h,0,.224,.008,.307,.003)
        wire(cover,(-.111,.027,-.154),(-.111,.027,.154),.026,10)
        for k in [-.11,-.084,.084,.11]:
            wire(gold,(-.111,.027,k-.003),(-.111,.027,k+.003),.0267,10)
        for s in [-1,1]:
            for offset in [0,.006]:
                box(gold,0,.0548,(.137-offset)*s,.185-offset*2,.001,.002)
                box(gold,(.092-offset)*s,.0548,0,.002,.001,.276-2*offset)
        with frame((0,.055,0),45):
            box(gold,0,0,0,.062,.001,.062)
            box(cover,0,.001,0,.052,.001,.052)
            disk(gold,0,.002,0,.018,.002,8)


def cup(x,y,z,yaw):
    with frame((x,y,z),yaw):
        lathe("Ivory",0,0,0,[(0,.036),(.005,.043),(.013,.082),(.016,.087),(.02,.086),(.009,.042)],24)
        circ(gold,0,.019,0,.083,.002,24)
        lathe("Ivory",0,.01,0,[(0,.024),(.007,.025),(.012,.02),(.031,.04),(.064,.051),(.07,.053),
                                (.069,.049),(.062,.047),(.024,.028)],24)
        disk("Sable",0,.073,0,.047,.002)
        for h,r in [(.079,.053),(.063,.048),(.017,.026)]:
            disk(gold,0,h,0,r,.003)
        with frame((.051,.054,0),tilt=90):
            circ(gold,0,0,0,.019,.0035,16,1.18)


def teapot(x,y,z):
    with frame((x,y,z),yaw=21):
        lathe("Ivory",0,0,0,[(0,.057),(.009,.064),(.02,.055),(.038,.077),(.085,.108),(.111,.11),
                               (.129,.103),(.151,.084),(.167,.061),(.18,.063)],28)
        for h,r in [(.017,.059),(.17,.063),(.18,.064),(.132,.102)]:
            disk(gold,0,h,0,r,.005)
        with frame((.112,.11,0),tilt=90):
            circ(gold,0,0,0,.051,.008,20,1.16)
        lathe("Peacock",0,.18,0,[(0,.064),(.009,.061),(.021,.049),(.027,.021)],24)
        lathe(gold,0,.205,0,[(0,.013),(.011,.009),(.022,.017),(.026,.011)],14)
        grid("Ivory",[[(x+cos(i*tau/14)*r,h,sin(i*tau/14)*r) for i in range(14)]
                      for x,h,r in [(-.079,.068,.034),(-.125,.082,.032),(-.152,.116,.019),(-.161,.147,.015),(-.185,.175,.019)]],True)
        disk(gold,-.185,.175,0,.019,.003,14)


def tea():
    with frame((-3.558,.014,-3.158),yaw=11):
        for x in (-.539,.539):
            for z in (-.299,.299):
                lathe(ink,x,0,z,[(0,.035),(.04,.049),(.064,.032),(.107,.024),(.268,.054),(.29,.043),
                              (.313,.057),(.362,.043),(.41,.059)],14)
                for h,r in [(.052,.045),(.299,.056),(.368,.052)]:
                    disk(gold,x,h,z,r,.009,12)
        for h,w,d,c in [(.392,1.19,.687,ink),(.444,1.29,.754,brass),(.469,1.334,.792,wood)]:
            box(c,0,h,0,w,.094 if h<.4 else .029,d,.061,.006)
        for s in [-1,1]:
            box(gold,0,.485,.356*s,1.239,.002,.004)
            box(gold,.62*s,.485,0,.004,.002,.712)
            box(gold,0,.399,.346*s,1.023,.007,.005)
        disk(ink,.142,.492,-.038,.368,.014,40,.705)
        circ(gold,.142,.506,-.038,.365,.008,40,.705)
        teapot(.161,.499,-.103)
        cup(.273,.499,.068,23)
        cup(.002,.499,.058,-152)
        book(-.405,.484,.062,-17,"Peacock")
        book(-.427,.538,.073,3,"Cordovan")


def carpet():
    with frame((-3.82,0,-3.48)):
        w,d = 1.86,1.765
        box("Laid paper",0,.006,0,2*w,.012,2*d)
        patch("Carpet",[(-w,.013,-d),(-w,.013,d),(w,.013,d),(w,.013,-d)],[(0,1),(0,0),(1,0),(1,1)])
        for s in (-1,1):
            for i in range(283):
                z=-d+.01+i*.0124
                tip=w+rng.uniform(.034,.058)
                patch("Laid paper",[(s*w,.009,z),(s*w,.009,z+.009),(s*tip,.004,z+.012),(s*tip,.004,z+.006)])


def pedestal():
    lathe(wood,0,0,0,[(0,.174),(.026,.195),(.053,.198),(.069,.174),(.081,.126),(.103,.129),
                      (.118,.092),(.158,.088),(.173,.094),(.214,.067),(.258,.105),(.289,.112),
                      (.32,.098),(.395,.059),(.476,.051),(.506,.079),(.552,.081),(.607,.138),(.631,.291)],24)
    for h,r in [(.074,.16),(.164,.096),(.208,.076),(.505,.079),(.561,.094),(.631,.325)]:
        disk(gold,0,h,0,r,.015)
    lathe(wood,0,.631,0,[(0,.318),(.023,.365),(.044,.392),(.069,.393),(.079,.385)],40)
    for r in [.375,.342]:
        circ(gold,0,.71,0,r,.003,36)
    disk("Peacock",0,.712,0,.32,.003,40)
    for i in range(24):
        with frame(yaw=i*15):
            with frame((.302,.715,0),yaw=45):
                box(gold,0,0,0,.016,.002,.016)


def lamp():
    lathe(gold,0,0,0,[(0,.117),(.017,.123),(.026,.12),(.041,.102),(.057,.066),(.072,.039),
                      (.125,.033),(.176,.016),(.351,.015),(.36,.049)],20)
    lathe("Peacock",0,.071,0,[(0,.033),(.024,.061),(.064,.079),(.093,.074),(.143,.046),(.164,.026),(.18,.023)],24)
    for h,r in [(.095,.061),(.159,.077),(.234,.027),(.305,.031)]:
        disk(gold,0,h,0,r,.006)
    for i in range(10):
        with frame(yaw=i*36):
            wire(gold,(.055,.095,0),(.081,.146,0),.0025,5)
            wire(gold,(.081,.146,0),(.027,.235,0),.0025,5)
    profile=[(.295,.234),(.309,.236),(.423,.168),(.555,.133),(.577,.137)]
    grid("Silk", [[((r+.009*(i%2))*cos(i*tau/96),h,(r+.009*(i%2))*sin(i*tau/96)) for i in range(96)]
                  for h,r in profile],True,False)
    for h,r in [(.301,.242),(.577,.143)]:
        circ(brass,0,h,0,r,.007,40)
    for i in range(24):
        with frame(yaw=i*15):
            wire(gold,(.24,.299,0),(.24,.268,0),.002,4)
            disk(gold,.24,.268,0,.006,.011,5)
    wire(gold,(.097,.33,0),(.097,.198,0),.002)
    disk(gold,.097,.196,0,.008,.018,8)


def bouquet():
    for i in range(19):
        a=i*137.51
        length=.297*(i/18)**.61
        h=.464-.12*length/.297+rng.uniform(-.052,.03)
        color=["Camellia","Blush","Ivory","Camellia","Salmon"][i%5]
        with frame(yaw=a):
            wire("Leaves",(0,-.09,0),(0,h,length),.004,5)
            with frame((0,h,length),tilt=i*3.9,scale=rng.uniform(.77,1.15)):
                disk("Canary",0,.022,0,.014,.016,7)
                for j in range(13):
                    with frame(yaw=j*137.5):
                        r=.011+.004*j
                        # Petal rims curve down at their tips, rising into the corolla.
                        rows=[]
                        for t in [0,.45,.85,1]:
                            rows.append([(u*(.014+r*.38)*(1-1.86*(t-.61)**2),
                                        t*(.054-r*.4)-.013*u*u*t, t*r*(1-.18*u*u)) for u in [-1,-.47,0,.47,1]])
                        grid(color if j>3 else "Canary",rows)
    for i in range(24):
        with frame(yaw=i*137.5,tilt=rng.uniform(21,65)):
            l=rng.uniform(.284,.417)
            grid(["Leaves","Spring","Jade"][i%3],
                 [[(u*.058*sin(pi*t*.96),l*t-.019*abs(u),.143*t*t-.026*abs(u)) for u in [-1,0,1]]
                  for t in [.04,.2,.4,.63,.85,1]])


def fern():
    lathe("Peacock",0,0,0,[(0,.129),(.033,.144),(.061,.124),(.107,.16),(.22,.215),(.261,.214),
                       (.336,.187),(.346,.204),(.387,.212),(.386,.184)],24)
    disk("Sable",0,.367,0,.197,.012)
    for h,r in [(.037,.148),(.302,.208),(.355,.211),(.388,.209)]:
        disk(gold,0,h,0,r,.012)
    for i in range(21):
        with frame((0,.354,0),yaw=i*137.51,tilt=6+3*i):
            l=rng.uniform(.63,.89)
            col=["Leaves","Spring","Jade","Leaves"][i%4]
            p=(0,0,0)
            for k in range(1,10):
                t=k/9
                q=(.041*t*t,t*l,.216*t*t)
                wire(col,p,q,.005*(1-t*.7),4)
                if k>1:
                    for s in [-1,1]:
                        offset=s*.235*(.19+sin(t*2.97))*(1-.47*t)
                        grid(col,[[(p[0]+offset*u,p[1]+.126*u+.041*v*(1-.95*u),p[2]+.117*u*u+.013*abs(v))
                                   for v in [-1,0,1]] for u in [0,.55,1]])
                p=q


if __name__ == "__main__":
    carpet()
    tea()
    for pos in [(-2.103,.014,-4.127),(5.49,0,2.168)]:
        with frame(pos):
            pedestal()
            with frame((0,.715,0)):
                lamp()
    with frame((-5.206,0,1.652)):
        pedestal()
        with frame((0,1.096,0)):
            bouquet()
    with frame((4.596,0,4.509),scale=.86):
        pedestal()
        book(.01,.716,.024,-8,"Cordovan")
        book(0,.77,.021,16,"Peacock")
    for x,z,s in [(-5.549,-4.913,1.12),(5.511,5.031,.94)]:
        with frame((x,.014 if x<0 else 0,z),scale=s):
            fern()
    export("salotto")
