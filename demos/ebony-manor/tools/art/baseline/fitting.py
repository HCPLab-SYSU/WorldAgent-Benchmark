"""Fine finish at conversational distance."""
from accessories import *
def spectacles():
    rim=surface('Oxidized rim','63431d',.29,.59)
    gold=surface('Hinge','d89e50',.27,.84)
    glass=surface('Glass','bacfca',.17)
    # The original mesh eye centres after the rotation applied in portrait.py.
    def head(x,y,z):
        s=sin(.14);c=cos(.14)
        return (x*c-(y+.03)*s,x*s+(y+.03)*c-.034,z-.007)
    for side in (-1,1):
        thread([head(.0368*side+.0289*cos(i*math.tau/48),-.127+.006*side*cos(i*math.tau/48),1.790+.0231*sin(i*math.tau/48))for i in range(49)],.00163,rim)
        thread([head(.0368*side+.0289*cos(i*math.tau/48),-.128+.006*side*cos(i*math.tau/48),1.790+.0231*sin(i*math.tau/48))for i in range(8,17)],.00084,gold)
        thread([head(side*x,y,z)for x,y,z in [(.064,-.121,1.797),(.076,-.115,1.799),(.088,-.062,1.796),(.094,-.02,1.795),(.093,.003,1.781)]],.00194,rim)
        gem(head(side*.071,-.118,1.799),.0034,gold)
    thread([head(x,y,z) for x,y,z in [(-.009,-.135,1.794),(-.005,-.139,1.798),(0,-.141,1.8),(.005,-.139,1.798),(.009,-.135,1.794)]],.00164,rim)
def hands(body,glove,rule):
    # Deliberately retain the original hand silhouette. Color only uncovered skin on gloves.
    skin=surface(glove[0],glove[1],glove[2])
    body.data.materials.append(skin)
    for p in body.data.polygons:
        x,y,z=p.center
        if rule(x,y,z):p.material_index=len(body.data.materials)-1
def alter(body,face,index):
    if index not in (0,2,5,7):return
    if index==0:
        spectacles()
        hands(body,('Chestnut gloves','45241b',.66),lambda x,y,z:(x<-.221 and .735<z<.915 and y<-.088)or(x>.242 and .732<z<.944))
        # Highlight the top storm flap button with a matching horn rim
        horn=surface('Horn','301b1b',.36,.22)
        for x,y,z in [(-.116,-.162,1.393)]:
            gem((x,y,z),.0125,horn,.95)
        # A long fold of wool continues behind the cut surface of the garment.
        deep=surface('Burgundy','651c2a',.68)
        lathe((0,.018,1.62),[(-.052,.101),(-.019,.101),(.011,.092),(.029,.088),(.034,.077),(.03,.048),(.019,.001)],deep,54,1.11)
    if index==2:
        # A fabric shader follows the actual seam instead of triangle boundaries.
        stone=surface('Garnet','7e1d20',.345,.3)
        gold=surface('Pendant edge','efb958',.255,.81)
        silk=surface('Velvet Bow','722134',.41)
        pearl=surface('Pearl','ffedcf',.22,.16)
        for z in [1.567,1.604]:
            thread([(.073*cos(t),.006+.087*sin(t),z)for t in np.linspace(0,2*pi,48)],.002,gold)
        gem((.0,-.094,1.585),.018,gold,1.13)
        gem((.0,-.101,1.587),.0145,stone,1.18)
        for i in range(10):
            a=i*pi/5.
            gem((.019*cos(a),-.10,1.585+.022*sin(a)),.0037,pearl)
        for s in [1,-1]:
            x=.076*s-.005;y=.011-.012*s
            gem((x,y,1.691),.0072,gold)
            gem((x,y,1.675),.0076,pearl,1.63)
        # Fit a narrow sleeve seam to the neck instead of a hard cut-off ring.
        lathe((0,.008,1.571),[(-.016,.072),(-.006,.073),(.005,.071),(.021,.069)],silk,48,1.214)
        for i in range(40):
            a=i*math.tau/40
            gem((.074*cos(a),.007+.088*sin(a),1.561),.0039,pearl)
        for j in (-1,1):
            thread([(.072*j,.008,1.559),(.057*j,-.055,1.54),(.021*j,-.087,1.553),(.01*j,-.088,1.562)],.002,gold)
    if index==5:
        silk=surface('Onyx satin','241e29',.47)
        linen=surface('White lawn','fdf8de',.73)
        # Turn over the starched, high wing collar and taper the source shoulders below it.
        for v in body.data.vertices:
            x,y,z=v.co
            if z>1.536:
                v.co.z=1.536+.058*math.tanh((z-1.536)*22)-.011*min(1,abs(x-.132)/.17)*min(1.,(z-1.536)*18.)
        for v in face.data.vertices:
            x,y,z=v.co
            if z<1.682:
                u=max(0,min(1,(1.677-z)/.075))
                v.co.y+=(.159-y)*u*.39
                v.co.x+=(.132-x)*u*.19
        # Tapered yoke, raised in the rear to fit the neck at the nape.
        neck=[]; bands=[]
        for i,(z,r,d,oy,back) in enumerate(((1.52,.097,.124,.17,.04),(1.548,.104,.133,.173,.044),(1.559,.094,.125,.173,.064),(1.584,.081,.116,.174,.062),(1.599,.079,.103,.168,.061),(1.595,.048,.052,.162,.048),(1.578,.002,.002,.16,0))):
            for j in range(64):
                a=math.tau*j/64
                y=math.sin(a)
                neck.append((.126+r*math.cos(a),oy+d*y,z+back*max(0.,y*.735+.277)))
                if i:
                    q=i*64+j;n=i*64+(j+1)%64
                    bands.append((q-64,n-64,n,q))
        obj('Starched yoke',neck,bands,linen)
        tux=surface('Tuxedo','23202a',.827)
        lathe((.129,.21,1.58),[(-.065,.159),(-.038,.174),(-.004,.155),(.007,.127),(.016,.106),(.017,.072),(.011,.038),(-.004,.001)],tux,64,.776)
        lathe((.129,.234,1.582),[(-.041,.127),(.003,.123),(.014,.103),(.017,.089),(.018,.081),(.016,.048)],tux,64,.751)
        for j in [-1,1]:
            left=.129
            verts=[(left+j*.002,.045,1.584),(left+j*.065,.09,1.606),(left+j*.043,.036,1.558)]
            obj('Folded collar',verts,[(0,1,2) if j==-1 else (0,2,1)],linen)
        for side in [-1,1]:
            o=gem((.129+side*.031,.034,1.559),.025,silk)
            for v in o.data.vertices:
                v.co.z=1.559+(v.co.z-1.559)*(.25+.79*min(1.,abs(v.co.x-.129)*22.))
                v.co.y=.034+(v.co.y-.034)*.61
                v.co.x+=side*.005
        gem((.128,.025,1.559),.0146,silk,1.1)
        # A softly folded shawl lapel continues past the shoulder seam.
        for s in [-1,1]:
            pts=[]
            rows=[(.073,.123,.102,.135,1.604),(.067,.08,.131,.101,1.571),(.069,.065,.13,.087,1.53),(.057,.042,.115,.062,1.451),(.023,.036,.068,.043,1.343),(.007,.037,.009,.039,1.275)]
            for x0,y0,x1,y1,h in rows:pts.extend([(.131+s*x0,y0,h),(.131+s*x1,y1,h)])
            quads=[(i,i+1,i+3,i+2) for i in range(0,len(pts)-2,2)]
            obj('Collar fall',pts,[f[::-1] if s>0 else f for f in quads],tux)
            thread(pts[::2],.0024,silk)


