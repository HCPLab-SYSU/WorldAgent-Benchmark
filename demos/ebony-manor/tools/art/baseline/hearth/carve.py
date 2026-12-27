"""Original neoclassical carving, shells, rosettes and paired fluted pilasters."""
from workshop import *

def stem(m,x,y,z,w,h,r,s,tilt=0,n=10):
    # Acanthus leaf with carved central ridge and curled tip
    rows=[]
    for t in np.linspace(0.,1,n):
        width=r*(sin(t*pi)**.75+.016)
        dx=s*w*(1-(1-t)**1.4)+tilt*t
        dy=h*t
        axis=atan2(dy if abs(dy)>.001 else h*.005,dx if abs(dx)>.001 else w*.005)
        xx=x+dx; yy=y+dy
        zz=z+sin(t*pi)*r*.68+t**4*r*.29
        u,v=sin(axis)*width,-cos(axis)*width
        rows.append([(xx-u,yy-v,zz),(xx-u*.5,yy-v*.5,zz+width*.27),(xx,yy,zz+width*.76),(xx+u*.5,yy+v*.5,zz+width*.27),(xx+u,yy+v,zz),(xx,yy,zz-width*.32)])
    sweep(m,rows)

def rosette(x,y,z,r,primary='cornice',secondary='honey',petals=8):
    turn(secondary,(x,y,z),[(0,r),(.009,r),(.016,.92*r),(.018,.71*r)],28,'z')
    ring(primary,(x,y,z+.017),.87*r,.057*r,26)
    for k in range(petals):
        a=(k+.5)*tau/petals
        rows=[]
        for t in [.04,.28,.57,.8,.96,1.]:
            u=(.067+t*.754)*r
            v=r*(.013+.234*sin(t*pi*.995))
            xx=x+u*cos(a);yy=y+u*sin(a)
            rows.append([(xx-sin(a)*f*v,yy+cos(a)*f*v,z+.02+r*(sin(pi*t)*.21+f2*.144)) for f,f2 in [(1,.01),(.5,.55),(0,1),(-.5,.55),(-1,.01),(0,-1)]])
        sweep(primary,rows)
    oval('gold',(x,y,z+.019+r*.17),r*.175,r*.175,r*.116,12)

def plume(x,y,z,s):
    # Volute sweeps into a frond around the shell on the front panel.
    ps=[]
    for t in np.linspace(0,1,33):
        a=-2.44+t*tau*1.26
        radius=.084*(1-.96*t)
        ps.append((x+s*(.363+radius*cos(a)),y+.02+radius*sin(a),z+.016))
    tube('honey',ps,.011,8)
    tube('cornice',[(a,b,c+.005)for a,b,c in ps],.007,7)
    bez('cornice',[(x+s*.096,y-.052,z+.015),(x+s*.204,y+.091,z+.008),(x+s*.224,y-.016,z+.012),ps[0]],.011)
    for k in range(4):
        stem('cornice',x+s*(.128+k*.034),y-.029+.008*k,z+.023,.08,.108-.019*k,.016,s)
    bez('cornice',[(x+s*.358,y+.079,z+.011),(x+s*.492,y+.088,z+.017),(x+s*.50,y-.116,z+.012),(x+s*.742,y-.02,z+.021)],.012)
    for k in range(4):
        stem('cornice',x+s*(.47+k*.057),y+.009-.042*sin(k*.79),z+.018,.062,.074+.025*(k%2),.017,s)
    stem('cornice',x+s*.502,y-.013,z+.018,.121,-.067,.021,-s)
    oval('gold',(x+s*.734,y-.019,z+.026),.021,.024,.012)
    for k in range(3):
        oval('gold',(x+s*(.301+.029*k),y-.076-.007*(k%2),z+.02),.011,.011,.01,8,5)

def shell():
    x=0.;y=1.126;z=.388
    for s in (-1,1):plume(x,y+.042,z,s)
    # Scallop cartouche with flutes
    for i in range(-5,6):
        a=i*.185
        rows=[]
        for t in np.linspace(.03,1,11):
            length=(.198-.024*abs(i)/5)*t;w=.002+.0215*t
            xx=length*sin(a);yy=1.077+length*cos(a)
            zz=.431+.037*sin(pi*t)
            rows.append([(xx+w*cos(a)*cos(u),yy-w*sin(a)*cos(u),zz+.53*w*sin(u))for u in np.linspace(0,tau,8,endpoint=False)])
        sweep('cornice',rows)
        oval('cornice',(xx,yy,zz),w,w,w*.46,8,5)
    rosette(0,1.098,.444,.044,'cornice','bronze',7)
    for s in (-1,1):
        bez('honey',[(s*.012,1.069,.412),(s*.103,1.07,.448),(s*.131,1.096,.439),(s*.191,1.156,.423)],.016,12)
        stem('cornice',s*.049,1.093,.434,.074,.056,.022,s)

def pier(side):
    x=side*.989
    box('marble',x,.702,.183,.397,1.254,.366,.009)
    # Return the vertical reveal behind the chequered entablature.
    box('marble',x,1.166,.352,.381,.279,.094,.005)
    box('marble',x+.19*side,1.161,.354,.119,.186,.075,.007)
    for sign in (-1,1):
        box('honey',x+sign*.178,.628,.365,.027,.846,.052,.004)
        box('cornice',x+sign*.18,.628,.39,.008,.852,.009,.002)
    # Two-stage foot and fluted pilaster
    for y,w,h,d,key,edge in [
        (.123,.468,.146,.45,'marble',.012),
        (.208,.448,.034,.432,'honey',.007),
        (.241,.378,.052,.423,'cornice',.011),
        (.273,.358,.026,.392,'honey',.006),
        (.86,.341,.029,.396,'cornice',.006),
        (.888,.366,.029,.41,'honey',.007),
        (.927,.398,.053,.437,'marble',.011),
        (.969,.431,.039,.454,'cornice',.006),
        (1.012,.444,.056,.464,'marble',.008),
        (1.062,.411,.048,.42,'honey',.011),
        (1.172,.397,.203,.421,'marble',.008),
        (1.283,.44,.031,.441,'cornice',.006)]:
        box(key,x,y,d/2,w,h,d,edge)
    box('marble',x,.58,.305,.308,.588,.166,.004)
    for i in range(-3,4):
        xx=x+i*.04
        turn('cornice',(xx,0,.384),[(.285,.012),(.316,.018),(.806,.018),(.845,.011)],10)
        turn('honey',(xx+.0198,0,.382),[(.314,.003),(.325,.005),(.812,.005),(.829,.002)],7)
        oval('cornice',(xx,.303,.399),.013,.026,.009,8,6)
    for sign in (-1,1):
        xx=x+.115*sign
        oval('honey',(xx,.919,.43),.053,.046,.028)
        pts=[]
        for t in np.linspace(0,1,22):
            a=t*tau*1.6
            r=.047*(1-.95*t)
            pts.append((xx+sign*r*cos(a),.92+r*sin(a),.456))
        tube('cornice',pts,.006,6)
    for j in range(-1,2):
        stem('cornice',x+j*.029,.888,.426,.011,.074,.015,(-1 if j<0 else 1),n=6)
    rosette(x,1.174,.427,.088,'cornice','honey',10)

def arch():
    # Recessed coal black cast-iron surround and five concentric mouldings
    for s in (-1,1):
        box('onyx',.699*s,.532,.156,.185,.953,.312,.007)
        box('bronze',.763*s,.554,.315,.009,.947,.015,.002)
        box('agate',.641*s,.551,.316,.045,.944,.032,.007)
        for i in range(5):
            y=.18+i*.152
            box('bronze',s*.705,y,.312,.038,.038,.013,.003,pi*.25)
    r=.608
    z=.313
    # elliptical segment up to the frieze. stone volume, varying thickness
    for i in range(36):
        a=pi*i/36; b=pi*(i+1)/36
        pts=[(r*cos(a),.689+.266*sin(a)),(r*cos(b),.689+.266*sin(b)),(r*cos(b),1.063),(r*cos(a),1.063)]
        poly('onyx',pts,.153,.304)
    for dx,dy,rad,material in [(0,.0,.022,'bronze'),(.029,.026,.014,'agate'),(.039,.037,.009,'gold'),(.069,.057,.013,'metal')]:
        pts=[((r+dx)*cos(a),.689+(.266+dy)*sin(a),z) for a in np.linspace(0,pi,45)]
        tube(material,pts,rad,7)
        for s in (-1,1):tube(material,[(s*(r+dx),.69,z),(s*(r+dx),.062,z)],rad,7)
    for i in range(1,28):
        a=pi*i/28
        oval('gold',((r+.021)*cos(a),.689+.288*sin(a),z+.014),.008,.008,.008,7,4)
    for s in (-1,1):
        rosette(s*.559,.924,.319,.057,'gold','bronze',7)
        box('gold',s*.652,.679,.339,.101,.014,.028,.003)

def sculpt():
    # Broad polished hearth and setback plinth
    box('marble',0,.024,.257,2.61,.048,.514,.007)
    box('onyx',0,.054,.256,1.641,.016,.512,.003)
    box('honey',0,.012,.517,2.609,.011,.006,.002)
    for s in [-1,1]:
        pier(s)
        box('marble',1.193*s,.678,.161,.106,1.272,.322,.006)
        box('honey',1.163*s,1.152,.318,.18,.296,.031,.005)
        box('marble',1.193*s,.095,.211,.126,.093,.422,.006)
        box('marble',1.195*s,1.249,.212,.118,.097,.424,.006)
        for y in [.115,.96,1.237]:
            box('marble',1.23*s,y,.188,.085,.07,.372,.005)
    arch()
    # Recessed frieze. Layered edges pick up side lighting.
    box('marble',0,1.168,.181,1.584,.256,.362,.009)
    box('honey',0,1.176,.363,1.571,.201,.029,.006)
    box('marble',0,1.173,.378,1.529,.176,.013,.004)
    for y in [1.069,1.286]:box('cornice',0,y,.374,1.572,.024,.038,.006)
    for y,w,h,d,material,b in [
        (1.31,2.45,.04,.431,'marble',.006),
        (1.333,2.495,.022,.453,'honey',.005),
        (1.359,2.56,.033,.475,'cornice',.009),
        (1.378,2.609,.017,.489,'onyx',.003),
        (1.401,2.65,.038,.52,'marble',.009)]:
        box(material,0,y,d/2,w,h,d,b)
    for i in range(-17,18):
        box('cornice',i*.069,1.312,.435,.036,.025,.029,.003)
    shell()

