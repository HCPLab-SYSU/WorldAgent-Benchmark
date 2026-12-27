"""The winter reading salon. Closed elements are geometry, not painted facades."""
from craft import *
wood=Finish('Mahogany','d4b698',.325,.02,'dark_wood',1.72)
light=Finish('Oak','ffe4bf',.343,.013,'dark_wood',1.09)
walnut=Finish('Black walnut','d1b9aa',.389,.03,'lacquered_cherry_wood',2)
parquet=Finish('Parquet','c5afa7',.36,0,'herringbone_parquet',2.68,normal=.53)
plaster=Finish('Mineral paint','578483',.85,0,'plaster_grey_04',2.51,normal=.28)
brass=Finish('Ormolu','d89a4b',.32,.71)
oldgold=Finish('Patinated brass','926333',.32,.76)
edge=Finish('Gold leaf','f0bd70',.265,.58)
ivory=Finish('Ivory','e5d6ae',.543,.038)
ebony=Finish('Ebonised oak','201c23',.316,.07)
spruce=Finish('Woodwork','23433e',.459,.09)
ink=Finish('Green enamel','113736',.286,.25)
red=Finish('Oxblood silk','b64c4b',.75)
velvet=Finish('Claret velvet','c9ae9b',.78,.01,'quatrefoil_jacquard_fabric',.67,normal=.52)
carpet=Finish('Indo-Persian Carpet • The Met','ffffff',.94,0,'rug')
pages=Finish('Vellum','cbb487',.71)
rain=Finish('Mullions','2e2424',.4,.16)
glow=Finish('Shade • silk','ffe1a2',.47,0,emit=4.3)
linens=Finish('Parchment','f1dfa9',.78)
def floor():
    piece(0,-.126,.32,11,.25,9.0,parquet,.008)
    for i in range(4):
        w,d=(11,9) if i%2==0 else (9,11)
        with at(0,0,.32,yaw=i*pi/2):
            for off,width,h,c in [(.135,.26,.002,wood),(.274,.025,.003,brass),(.364,.14,.002,ebony),(.448,.023,.003,brass),(.476,.024,.004,ebony)]:
                piece(0,h-.013,-d/2+off,w-2*off+.017,.026,width,c,0)
            for j in range(1,int(w/.246)-3):
                with at(-w/2+.357+j*.246,.004,-d/2+.365,yaw=pi/4):
                    piece(0,0,0,.064,.002,.064,light,0)
    with at(-1.274,.006,-.46,yaw=pi/2):
        a,b=1.7,2.677
        piece(0,.004,0,2*a,.012,2*b,red)
        write([(-a,.012,-b),(-a,.012,b),(a,.012,b),(a,.012,-b)],[[0,1,2,3]],carpet,uv=[(.035,.993),(.035,.017),(.964,.017),(.964,.993)])
        for j in [-1,1]:
            for n in range(220):
                x=(n-110)*.0153
                piece(x,.006,j*(b+.032),.009,.006,R.uniform(.044,.094),pages,0)

def reeds(x,z,h):
    piece(x,h*.5,z,.208,h,.114,wood,.008)
    for s in (-1,1):
        piece(x+s*.087,h*.5,z+.06,.024,h,.04,light)
    for j in range(-2,3):
        piece(x+j*.028,h*.5,z+.061,.013,h-.256,.015,walnut)
    for y,w,d,m in [(.053,.255,.168,walnut),(.144,.24,.151,oldgold),(.232,.213,.132,wood),(h-.25,.244,.168,walnut),(h-.12,.268,.189,brass),(h-.069,.309,.2,wood)]:
        piece(x,y,z,w,.078,d,m)
def panel(x,y,z,w,h,inner=spruce,bright=False):
    piece(x,y,z,w,h,.037,inner)
    for s in (-1,1):
        for t,d,m in [(.016,.036,walnut),(.045,.022,light),(.072,.009,edge if bright else oldgold)]:
            piece(x+s*(w*.5-t),y,z+.023,d,h-2*t+d,.025,m)
            piece(x,y+s*(h*.5-t),z+.023,w-2*t+d,d,.025,m)
def baseboard(w):
    for y,d,h,c in [(.055,.173,.11,ebony),(.164,.136,.132,walnut),(.236,.141,.019,oldgold),(.588,.077,.711,wood),(.931,.083,.069,walnut),(.97,.119,.032,light),(1.005,.161,.046,wood),(1.045,.165,.017,brass),(4.22,.096,.06,gold),(4.283,.137,.062,wood),(4.358,.215,.087,walnut),(4.463,.335,.106,wood)]:
        piece(0,y,d/2,w,h,d,c)
    n=round(w/.935)
    for i in range(n):
        x=(i+.5)*w/n-w/2
        panel(x,.586,.096,w/n-.078,.601,walnut)
def wall():
    piece(0,2.321,-4.236,11.05,4.654,.235,plaster)
    with at(0,0,-4.12):baseboard(11)
    with at(0,0,-3.974):
        panel(0,2.474,.036,3.554,3.792,plaster,True)
        for j in (-1,1):
            reeds(j*1.665,.143,4.186)
            for k in range(3):
                piece(j*1.329,2.811,.083+k*.005,.012+k*.005,2.441-k*.023,.018,brass)
        for y in (1.625,3.906):piece(0,y,.088,2.679,.031,.032,brass)
        for x in (-1.226,1.226):
            loop(x,3.801,.102,.114,.114,.012,edge)
            loop(x,1.731,.102,.114,.114,.012,edge)
def columns(x):
    with at(x,0,-4.036):
        piece(0,1.936,.091,3.106,3.85,.183,walnut)
        piece(0,.419,.401,3.221,.838,.766,wood)
        for h,w,d,c in [(.04,3.354,.81,walnut),(.126,3.318,.82,light),(.817,3.282,.818,oldgold),(.891,3.367,.875,wood),(.95,3.386,.89,light),(3.743,3.411,.635,walnut),(3.815,3.398,.696,wood),(3.873,3.46,.709,brass),(3.954,3.509,.795,wood)]:
            piece(0,h,d*.473,w,.066,d,c,.007)
        for j in range(4):
            u=(j-1.5)*.782
            panel(u,.474,.813,.724,.596,wood)
            bead(u+(.230 if j%2==0 else -.23),.5,.886,.032,brass)
        for k in (-1,1):
            reeds(1.532*k,.543,3.81)
            piece(k*1.53,2.367,.34,.207,2.742,.527,wood,.009)
        piece(0,2.358,.359,.097,2.732,.468,wood)
        piece(0,2.367,.606,.126,2.736,.043,light)
        for i in range(7):
            y=1.023+i*.384
            if i>0:piece(0,y-.033,.364,2.962,.056,.441,wood)
            piece(0,y-.019,.583,2.99,.019,.027,oldgold)
            for j in [-1,1]:shelf(i,j*.768,y,.433,x<0)
        for j in range(27):piece((j-13)*.124,3.689,.608,.071,.083,.058,light)
        with at(0,3.938,.539):
            for i in range(-5,6):
                with at(.075*i,-.0025*i*i,.121,roll=-i*.105):
                    piece(0,.029,.006,.046,.088,.06,brass)
books=[Finish('Morocco'+str(i),c,.54) for i,c in enumerate(['2f3b48','41292a','394233','783632','7c5338','162939','285246','71432e','724132','7a2831','573535','414c48','803d31','4a3249'])]
def folio(x,y,z,w,h,d,c,bars):
    # Leather case, rounded raised bands, page edges and a gold tooling label
    piece(x,y+.5*h,z,w,h,d,c,.004)
    piece(x,y+h+.001,z-.011,w-.012,.003,d-.028,pages,0)
    for t in (0.089,.814,.902) if bars else (.089,.912):
        piece(x,y+h*t,z+d*.5,w*.963,.006,.004,brass,0)
    if bars:
        piece(x,y+h*.603,z+d*.502,w*.78,.056,.004,ebony,0)
        for off in (-.016,0,.014):piece(x,y+h*.603+off,z+d*.514,.46*w,.005,.003,oldgold,0)
def shelf(row,x,y,z,left):
    i=0
    cur=x-.658
    while cur<x+.602:
        w=R.uniform(.038,.074)
        d=R.uniform(.171,.226)
        h=min(.313,R.uniform(.217,.309)+.024*sin(i*.36))
        if row%3==0 and i==0:
            with at(cur+.136,y,z):
                for b in range(4):
                    with at(0,.031+b*.062,0,yaw=R.uniform(-.07,.07),roll=pi/2):
                        folio(0,-.136,0,.061,.272,.216,books[R.randrange(len(books))],b%2)
            cur+=.316
        if i==8 and row%2:
            with at(cur+.036,y+.004,z,roll=-.284):
                folio(0,0,0,.061,h,.239,books[9],True)
            cur+=.159
        if cur+w>x+.681:break
        folio(cur+w*.5,y,z+R.uniform(-.018,.019),w,h,d,books[R.randrange(len(books))],R.random()>.21)
        cur+=w+.003;i+=1
def drape(x,side):
    pts=[];f=[];uv=[]
    levels=49;cols=49
    for j in range(levels):
        t=j/(levels-1)
        width=.998-.59*math.exp(-((t-.284)*4.5)**2)+.115*cos(t*4)
        for i in range(cols):
            k=i/(cols-1)
            theta=k*pi*11+t*.7
            a=t*3.91+.046+.052*cos(k*11)*(1-t)**5
            b=(.62-.6*width)+width*(k-.5)+.098*cos(5*t)
            z=.317+(.094+.026*cos(6*t))*sin(theta)+.083*sin(5*t)+.138*math.exp(-((t-.381)*12)**2)
            pts.append((x+side*b,a,z))
            if i and j:
                q=j*cols+i
                f.append([q-cols-1,q-cols,q,q-1] if side==1 else [q-1,q,q-cols,q-cols-1])
    for face in f:
        for j in face:uv.append((j%cols/cols*1.3,math.floor(j/cols)/levels*4.6))
    write(pts,f,velvet,0,True,uv)
    for k in [0,3]:tube([pts[j*cols+k] for j in range(levels)],.009,edge)
    tube([(x+side*.42+.263*cos(i*pi/20),1.166,.468+.202*sin(i*pi/20))for i in range(21)],.028,brass,12)
    tube([(x+side*.31,1.157,.667),(x+side*.276,1.08,.693),(x+side*.26,.926,.718)],.012,edge)
    lathe(x+side*.26,.765,.718,[(0,.048),(.042,.035),(.106,.019),(.121,.033),(.147,.013),(.164,.026),(.183,.002)],brass)
gold=brass
def fenestration():
    with at(-5.48,0,.355,yaw=pi/2):
        piece(0,.347,-.114,9.024,.69,.244,wood)
        piece(0,4.229,-.108,9.024,.816,.24,plaster)
        for i in [-1,1]:piece(4.22*i,2.3,-.135,.574,4.61,.29,wood)
        for j in range(4):
            x=-4.08+j*2.72
            piece(x,2.239,-.118,.487,4.477,.394,walnut)
            reeds(x,.155,4.482)
        for c in [-2.72,0,2.72]:
            with at(c,0,0):
                for x in (-1.121,-.374,.374,1.121):
                    piece(x,2.276,.037,.067,3.251,.127,wood)
                    piece(x,2.276,.108,.022,3.247,.018,bronze)
                for h in (.734,1.386,2.036,2.688,3.373,3.823):
                    piece(0,h,.008,2.29,.043,.074,walnut)
                for i in range(3):loop((i-1)*.749,3.609,.057,.318,.193,.016,brass)
                piece(0,.743,.074,2.47,.114,.463,light,.016)
                piece(0,.652,.056,2.36,.062,.341,oldgold)
                for j in [-1,1]:panel(j*.534,.34,.049,.987,.55,wood)
                for s in (-1,1):
                    drape(.951*s,s)
                    bead(1.187*s,3.976,.34,.092,gold)
                piece(0,3.98,.34,2.731,.044,.054,brass)
                for q in range(3):
                    tube([(-1.1+2.2*t/48,3.96-((.246+q*.059)*sin(pi*t/48)),.41+q*.042) for t in range(49)],.049 if q<2 else .02,red if q<2 else brass)
def create():
    batch('FLOOR')
    floor()
    batch('NORTH')
    wall()
    for x in [-3.548,3.548]:columns(x)
    batch('WEST')
    fenestration()
    output("salon")
bronze=oldgold
if __name__=='__main__':create()

