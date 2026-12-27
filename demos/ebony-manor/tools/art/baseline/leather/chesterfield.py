"""Parametric turn-of-the-century Chesterfield salon set, with upholstered swept rails."""
from bench import *
from math import atan2

OX=pigment('682024')
SEAT=pigment('782b25')
PIPE=pigment('481719')
BACK=pigment('5b1c1e')
STUD=pigment('bc8848')
GILT=pigment('93612d')
THREAD=pigment('97673c')
FOOT=pigment('4a2619')

def grain(x,y):
    return .983+.035*sin(47*x+36*y)*sin(19*x+123*y)+.038*sin(22*x-16*y)+.021*sin(307*x+128*y)

def rounded(w,d,r,nlong=30,nshort=22,ncorner=6,back=None):
    # CCW in XZ, starting at right-front round
    a=w/2-r;b=d/2-r
    back=back if back is not None else r
    corners=[(a,b,r),(-a,b,r),(-w*.5+back,-d*.5+back,back),(w*.5-back,-d*.5+back,back)]
    points=[]
    for i,(x,z,r) in enumerate(corners):
        for k in range(ncorner):
            t=(i+k/ncorner)*pi/2
            points.append((x+r*cos(t),z+r*sin(t)))
        nextx,nextz,r2=corners[(i+1)%4]
        t=(i+1)*pi/2
        count=nshort if i%2 else nlong
        for k in range(count):
            points.append((x+(nextx-x)*k/count+(r+(r2-r)*k/count)*cos(t),z+(nextz-z)*k/count+(r+(r2-r)*k/count)*sin(t)))
    return points

def base(s,w):
    cx,cz=0.,.026
    D=.818
    W=w-.169
    loops=[]
    lines=[(.135,.045,.29),(.143,.026,.52),(.157,.01,.78),(.18,.004,.84),(.243,0,.96),
        (.27,.002,.91),(.286,.009,.73),(.299,.035,.59),(.30,.055,.36)]
    for h,shrink,f in lines:
        pts=rounded(W-2*shrink,D-2*shrink,.07,64,25,15,.34-shrink)
        row=[]
        for x,z in pts:
            p=abs(x)*.32+abs(z)
            row.append(s.pt((x,h,cz+z),shade(f*grain(x,z+h),BACK),x+z,h))
        if loops:s.stitch(loops[-1],row,close=True,flip=True)
        else:s.face(0,row)
        loops.append(row)
    s.face(0,loops[-1][::-1])
    for y,r in [(.163,.0054),(.28,.0045)]:
        s.rail([(x,y,z+cz) for x,z in rounded(W-.014,D-.014,.061,16,9,14,.333)],r,PIPE,close=True)
    # Deck rail studs, with walnut moulding below
    count=round((W-.153)/.037)
    for i in range(count+1):
        x=(i/count-.5)*(W-.153)
        s.stud((x,.191,D/2+cz-.001),(0,0,1),.0087,STUD,count=9)
    for y,r in [(.142,.007),(.131,.013)]:
        s.rail([(x,y,z+cz)for x,z in rounded(W-.062,D-.062,.051,10,7,14,.307)],r,FOOT,3,True,8)
    for sign in [-1,1]:
        for end in [-1,1]:
            leg(s,sign*(w/2-(.187 if end>0 else .246)),.337 if end>0 else -.242)

def leg(s,x,z):
    prev=None
    for y,r,c,m in [(0,.029,GILT,2),(.008,.032,GILT,2),(.014,.032,STUD,2),(.019,.038,FOOT,3),(.025,.04,FOOT,3),
        (.034,.028,FOOT,3),(.04,.03,GILT,2),(.045,.042,FOOT,3),(.059,.058,FOOT,3),
        (.076,.069,FOOT,3),(.089,.071,FOOT,3),(.102,.064,FOOT,3),(.109,.052,FOOT,3),
        (.114,.059,GILT,2),(.121,.067,FOOT,3),(.133,.064,FOOT,3),(.142,.074,FOOT,3),(.153,.074,FOOT,3)]:
        curr=[s.pt((x+sin(i*pi/9)*r,y,z+cos(i*pi/9)*r),shade(.848+.128*cos(i*9.133),c))for i in range(18)]
        if prev:s.stitch(prev,curr,m,True)
        else:s.face(2,curr[::-1])
        prev=curr
    s.face(3,prev)


def cushion(s,w,x,seed=0):
    d=.644
    z0=.108
    h=.366+.001*cos(seed)
    def curve(u):
        # radial distance from middle to edge
        return rounded((w-.081)*u,(d-.075)*u,.042*u,25,23,5)
    rim=[]
    def point(xx,zz,y,soft=1):
        u=xx/(w*.5);v=zz/(d*.5)
        q=max(abs(u),abs(v))
        wrinkle=.0014*(sin(u*40+v*22+seed)+sin(u*17-v*23+seed))*soft*max(.0,(q-.59)*2)
        crown=.023*(1-u*u)*(1-v*v)*soft+wrinkle+.004*soft*(v*v-.84*u*u)
        return (x+xx,h+y+crown,z0+zz)
    prev=None
    rows=[(.853,-.079,.31),(1.,-.076,.69),(1.066,-.069,.75),(1.117,-.052,.91),
          (1.136,-.014,1.),(1.126,.027,.97),(1.113,.051,1.),(1.069,.066,.923),(1.,.073,.96)]
    rows += [(k/10,.074+(.08-k*.0075)*.059,1+.038*sin(k*1.4)) for k in range(9,0,-1)]
    for i,(u,y,mul) in enumerate(rows):
        coords=curve(u)
        ring=[]
        pts=[]
        for X,Z in coords:
            v=point(X,Z,y,min(1,max(.09,(i-4)*.4)))
            side=(.5+.5*sin(94*X+seed+23*Z))**8
            crease=.15*side*max(0,1-abs(u-1.)*4.7)
            cc=(grain(X,Z+seed)*mul-crease)*(.77+.21*min(1,(w/2-abs(X))/.055))
            ring.append(s.pt(v,shade(cc,SEAT),X+seed+y*.5,Z+y*.55))
            pts.append(v)
        if i in (3,6):rim.append(pts)
        if prev:s.stitch(prev,ring,close=True,flip=True)
        else:s.face(0,ring)
        prev=ring
    s.face(0,prev[::-1])
    for pts in rim:s.rail(pts,.00522,PIPE,close=True)
    # front saddle stitch
    for i in range(25):
        a=(i/24-.5)*(w-.17)
        s.rail([(x+a,.403,z0+d/2-.008),(x+a+.012,.403,z0+d/2-.008)],.00125,THREAD,4,n=4)


def tuft(s,w):
    R=.132
    H=.664
    corner=.259
    front=.404
    rear=-.336
    x0=w/2-R-.018
    length=front-rear-corner
    curve=corner*pi/2
    middle=x0*2-2*corner
    total=length*2+curve*2+middle
    n=max(11,round(total/.185))
    repeat=total/n
    rows=6
    seam_start=.108
    spacing=.098
    topdist=.369+pi*R
    def profile(v):
        if v<0.: return -.078-.027*v,H-.369+v,.0-.97,.0
        if v<.369:
            f=(.369-v)/.369
            # pouches as they approach the deck
            return (-R+.054*f**2,H-.369*f,-1.,.22*f)
        if v<topdist:
            a=pi-(v-.369)/R
            return R*cos(a),H+R*sin(a),cos(a),sin(a)
        t=(v-topdist)/(H-.159)
        return R-.061*sin(t*pi/2)**2,H-(H-.159)*t,1.,-.12*sin(t*pi)
    def path(u):
        # arc-length path in XZ, N outward
        if u<=length:return (-x0,front-u,-1.,0.)
        u-=length
        if u<curve:
            a=u/corner
            return -x0+corner*(1-cos(a)),rear+corner*(1-sin(a)),-cos(a),-sin(a)
        u-=curve
        if u<=middle:return (-x0+corner+u,rear,0.,-1.)
        u-=middle
        if u<curve:
            a=u/corner
            return x0-corner+sin(a)*corner,rear+corner*(1-cos(a)),sin(a),-cos(a)
        return x0,rear+corner+u-curve,1.,0.
    def point(u,v):
        m=u/repeat-.5
        t=(v-seam_start)/spacing
        a=m+t/2;b=m-t/2
        # Pull the dimples into a diamond lattice, then pinch both diagonal seams.
        edge=min(1.,u/.068,(total-u)/.068,max(0,1+t*1.3),max(0,1+(rows-1-t)*1.7))
        edge=max(edge,0)
        trail=(sin(2*pi*m+1.58*t))*.008
        p=abs(sin(pi*(a+trail)))
        q=abs(sin(pi*(b-.007*cos(1.3*t))))
        dx=((a-round(a))+(b-round(b)))*.5*repeat
        dy=((a-round(a))-(b-round(b)))*spacing
        radius=hypot(dx,dy)
        dip=exp(-(radius/.026)**2)
        pocket=(p*q)**.275
        fold=(.007*exp(-(min(p,q)/.178)**2)+.026*dip)
        pleat=.002*sin(atan2(dy,dx)*7+.74*t+1.5)*exp(-(radius/.045)**2)
        disp=edge*(.0175*pocket-fold+pleat)
        o,y,nx,ny=profile(v)
        x,z,sx,sz=path(u)
        offset=o+disp*nx
        p=(x+offset*sx,y+disp*ny,z+offset*sz)
        tone=(.962+edge*(.298*pocket-.54*dip-.246*fold/.03))*grain(u,v)
        tone*=min(1.,.41+max(0,v)*3.78)
        if v>.695:tone*=max(.52,1-(v-.695)*.844)
        return p,(nx*sx,ny,nx*sz),shade(tone,OX)
    steps=20*n
    v_values=[-.14,-.125,-.083,-.04,.0,.045]
    v_values += [seam_start+spacing*k/12 for k in range(-6,(rows-1)*12+10)]
    v_values += [topdist-.079,topdist-.046,topdist-.026,topdist,topdist+.031,topdist+.076,topdist+.138,topdist+.245,topdist+.397,topdist+.465,topdist+.49,topdist+.505]
    prev=None
    ends=[[],[]]
    for v in v_values:
        row=[]
        for i in range(steps+1):
            u=total*i/steps
            p,no,c=point(u,v)
            row.append(s.pt(p,c,u,v))
            if i==0:ends[0].append(p)
            if i==steps:ends[1].append(p)
        if prev:s.stitch(prev,row)
        prev=row
    for i in range(rows):
        for j in range(n):
            u=(j+(.5 if i%2==0 else 1.0))*repeat
            if not .048<u<total-.048:continue
            p,normal,c=point(u,seam_start+spacing*i)
            s.stud(tuple(a+b*.0065 for a,b in zip(p,normal)),normal,.0119,shade(.79,OX),1,10,1.30)
    # Contrast cord and folded underside follow the same rolled shell.
    for v in [topdist+.026,topdist+.448]:
        rail=[point(i*total/180,v)[0] for i in range(181)]
        s.rail(rail,.0046,PIPE)
    for side,pts in zip([-1,1],ends):
        endpanel(s,side,x0,pts,H,R)


def endpanel(s,side,x0,points,H,R):
    x0*=side
    center=np.array((x0,.482,.484))
    p=np.array(points)
    last=None
    for amt,dz,m in [(1.,.0,.58),(.999,.027,.737),(.962,.05,.9),(.913,.056,.97),(.847,.064,.8),(.749,.068,.942),(.493,.074,1.),(.34,.077,1.)]:
        pts=center+(p-center)*amt
        pts[:,2]=.405+dz
        row=[s.pt(xyz,shade(m*grain(xyz[0],xyz[1]),BACK),xyz[0],xyz[1]) for xyz in pts]
        if last:s.stitch(last,row,mat=0,close=True,flip=side>0)
        if amt==.913:s.rail(pts,.0045,PIPE,close=True)
        if amt==.847:
            dists=np.r_[0,np.cumsum(np.linalg.norm(np.diff(pts,axis=0),axis=1))]
            for d in np.arange(.011,dists[-1],.0245):
                i=min(len(dists)-2,np.searchsorted(dists,d)-1)
                pos=pts[i]+(pts[i+1]-pts[i])*(d-dists[i])/(dists[i+1]-dists[i])
                if pos[1]<.22: continue
                s.stud(pos,(0,0,1.),.00815,STUD,2,count=8)
        last=row
    k=s.pt(center,BACK,x0,.482)
    for i in range(len(p)):s.face(0,(last[i],last[(i+1)%len(p)],k),flip=side>0)
    for i in range(5):
        s.stud((x0+(i-2)*.024,.199,.471),(0,0,1),.007,STUD)
    # curved brass scroll set just inside the end panel
    path=[]
    for i in range(28):
        a=(i/27)*pi*1.41
        r=.065-.038*(i/27)
        path.append((x0+side*r*sin(a),.61-r*cos(a),.482))
    s.rail(path,.0037,PIPE,n=6)
    for i in range(1,len(path),3):s.stud(path[i],(0,0,1),.0056,STUD)


def build(s,w,count):
    base(s,w)
    tuft(s,w)
    width=(w-.565)/count
    for i in range(count):
        cushion(s,width,(i-(count-1)/2)*width,i*.63)


if __name__=='__main__':
    export('sofa',lambda s:build(s,2.25,3))
    export('armchair',lambda s:build(s,1.11,1))


