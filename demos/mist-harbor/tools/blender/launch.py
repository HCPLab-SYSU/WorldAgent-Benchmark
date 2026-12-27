"""Build the salt-harbour evacuation launch with Blender 5.3.

    blender -b --factory-startup --python-exit-code 1 --python tools/blender/launch.py

Dimensions and pivots below use the browser frame, in metres. X points forward,
Y up and Z to starboard. The hull is drawn from transverse frames. Other pieces
are attached to its sheer, or to inset deck and wheelhouse stations.
"""

from array import array
from functools import lru_cache
from math import cos, sin, tau
from pathlib import Path
from random import Random

import bpy
from mathutils import Vector

OUTPUT = Path(__file__).resolve().parents[2] / "public" / "models" / "launch.glb"
V = Vector
X, Y, Z = (V(p) for p in ((1,0,0), (0,1,0), (0,0,1)))
DECK = 1.20
SEAT = DECK + .447
HINGE = (-1.85, DECK, 1.79)
HELM = (.03, 2.22, .91)
LEVERS = {"LeverWest": (-.18,1.94,-.80), "LeverEast": (-.18,1.94,-.41)}
PINS = {"LineAft": (-4.18,1.69,1.26), "LineFore": (3.48,1.91,1.30),
        "Exhaust": (1.00,4.19,-.68)}
LIGHTS = {"GlowDeck": (.38,3.07,.05), "GlowBow": (2.97,3.71,.01),
          "GlowMast": (1.72,4.87,.06)}

# Dry face swatches in sRGB. The lower courses receive a separate wet wash.
PITCH, COAL, SLATE = 0x211D24, 0x2D2B32, 0x4B4E52
BRONZE, PEEN, COPPER = 0x8E6642, 0xBE9A64, 0x754C38
PINE, OAK, WET = 0x987653, 0x735440, 0x493635
OXIDE, TILE, TAR = 0x65342F, 0x844535, 0x402930
MOSS, VERDIGRIS, CELADON = 0x354642, 0x476764, 0x6C8680
CHALK, BONE, FLAX = 0xB6AD98, 0xD2C6A9, 0x9F896C
RUBBER, TREAD = 0x181820, 0x2F2E35
SKY = V((-.36,.79,-.49)).normalized()


@lru_cache(maxsize=2048)
def ground(color, value):
    """Pack facet lighting into Blender's linear vertex-colour attribute."""
    def channel(shift):
        t = min(1., ((color >> shift) & 255) * value / 255.)
        return t/12.92 if t <= .04045 else ((t+.055)/1.055)**2.4
    return channel(16), channel(8), channel(0), 1.


def local(v):
    return v[0], -v[2], v[1]


def crossbar(axis):
    return axis.cross(Y if abs(axis.y)<.89 else X).normalized()


def sag(a, b, drop, steps=7):
    return [V(a).lerp(V(b), i/steps) - Y*(4*drop*i*(steps-i)/steps**2)
            for i in range(steps+1)]


def circle(center, u, v, r, n):
    return [V(center) + r*(u*cos(tau*i/n)+v*sin(tau*i/n)) for i in range(n)]


class Piece:
    """Individual moving part or a rigid batch. Paint is per face corner."""

    def __init__(self, name, pivot=(0,0,0)):
        self.name = name
        self.pivot = V(pivot)
        self.points = {}
        self.faces = []
        self.paint = array("f")
        self.curved = []

    def plane(self, polygon, color, facing=None, tone=1., fade=None, soft=False):
        pts = list(map(V, polygon))
        n = (pts[1]-pts[0]).cross(pts[2]-pts[0]).normalized()
        values = fade or (1.,)*len(pts)
        if facing is not None and n.dot(facing) < 0.:
            pts.reverse()
            values = values[::-1]
            n.negate()
        # Crisp broad faces with cool occlusion beneath the overhangs.
        # Let round tube normals carry their own light. This also keeps a
        # single index across a smooth join when Blender writes COLOR_0.
        light = .946 if soft else .945 + .098*n.dot(SKY) + .096*min(n.y,0)
        if self.name.startswith("Glow"):
            light = 1.
        ids = []
        for p, exposure in zip(pts, values):
            pos = tuple(round(c,6) for c in local(p-self.pivot))
            ids.append(self.points.setdefault(pos,len(self.points)))
            self.paint.extend(ground(color,round(tone*light*exposure,2)))
        self.faces.append(ids)
        self.curved.append(soft)

    def timber(self, center, dimensions, color, axes=(X,Y,Z), tone=1., chamfer=0.):
        a,h,d = V(dimensions)*.5
        u,v,w = axes
        c = min(a*.9, d*.9, chamfer)
        rim = [(-a,-d),(a,-d),(a,d),(-a,d)] if not c else [
            (-a+c,-d),(a-c,-d),(a,-d+c),(a,d-c),
            (a-c,d),(-a+c,d),(-a,d-c),(-a,-d+c)]
        lo = [V(center)+i*u+j*w-h*v for i,j in rim]
        hi = [q+2*h*v for q in lo]
        for i in range(len(rim)):
            self.plane((lo[i-1],hi[i-1],hi[i],lo[i]),color,
                       tone=tone,fade=(.89,1.,1.,.89))
        self.plane(lo,color,-v,tone*.84)
        self.plane(hi,color,v,tone*1.04)

    def spar(self, a, b, depth, breadth, color, tone=1.):
        delta = V(b)-V(a)
        u = delta.normalized()
        w = crossbar(u)
        self.timber((V(a)+V(b))/2,(delta.length,depth,breadth),color,
                    (u,w.cross(u),w),tone)

    def shaft(self, a, b, radius, color, end=None, sides=8, tone=1., caps=True):
        v = (V(b)-V(a)).normalized()
        u = crossbar(v)
        w = v.cross(u)
        lo = circle(a,u,w,radius,sides)
        hi = circle(b,u,w,radius if end is None else end,sides)
        for j in range(sides):
            self.plane((lo[j-1],lo[j],hi[j],hi[j-1]),color,tone=tone,soft=True)
        if caps:
            self.plane(lo,color,-v,tone)
            self.plane(hi,color,v,tone)

    def cord(self, path, radius, color, sides=5, close=False, tone=1.):
        """Transport the section along the line, including its bends."""
        pts = list(map(V,path))
        sections = []
        u = None
        for i,point in enumerate(pts):
            a = pts[i-1] if i or close else point
            b = pts[(i+1)%len(pts)] if i+1<len(pts) or close else point
            v = (b-a).normalized()
            u = crossbar(v) if u is None else (u-u.dot(v)*v).normalized()
            sections.append(circle(point,u,v.cross(u),radius,sides))
        for i in range(0 if close else 1,len(sections)):
            start, end = sections[i-1], sections[i]
            for j in range(sides):
                self.plane((start[j-1],start[j],end[j],end[j-1]),color,tone=tone,soft=True)

    def hoop(self, center, u, v, radius, gauge, color, steps=14, sides=5):
        self.cord(circle(center,u,v,radius,steps),gauge,color,sides,close=True)

    def attach(self, parent, material):
        mesh = bpy.data.meshes.new(self.name)
        mesh.from_pydata(list(self.points),[],self.faces)
        if mesh.validate():
            raise ValueError(f"Inspect the welded mesh of {self.name}")
        mesh.materials.append(material)
        mesh.polygons.foreach_set("use_smooth",self.curved)
        color = mesh.color_attributes.new(name="Baked", type="BYTE_COLOR", domain="CORNER")
        color.data.foreach_set("color",self.paint)
        mesh.update()
        obj = bpy.data.objects.new(self.name, mesh)
        bpy.context.scene.collection.objects.link(obj)
        obj.parent = parent
        obj.location = local(self.pivot)
        return obj


# (station X, half-beam, sheer height). The aperture in the starboard side
# is bounded by the -2.47 and -1.23 frames, clear of the linkages forward.
MOULDS = [
    (-5.30,.67,1.58), (-5.18,1.016,1.551), (-4.96,1.245,1.526),
    (-4.674,1.398,1.493), (-4.18,1.527,1.468), (-3.464,1.687,1.444),
    (-2.95,1.746,1.423), (-2.47,1.793,1.402), (-1.23,1.821,1.386),
    (-.25,1.825,1.388), (.92,1.814,1.417), (1.84,1.759,1.48),
    (2.66,1.614,1.572), (3.48,1.412,1.711), (4.121,1.149,1.843),
    (4.797,.624,1.968), (5.167,.256,2.053), (5.30,.055,2.101),
]


def offset(x):
    for (x0,w0,y0), (x1,w1,y1) in zip(MOULDS,MOULDS[1:]):
        if x0 <= x <= x1:
            t = (x-x0)/(x1-x0)
            return x,w0+t*(w1-w0),y0+t*(y1-y0)
    raise ValueError(x)


def shell(p):
    # The seams follow the upward sweep of the bow, with a long, wet turn
    # below the bilge. Taller plating near the stem deflects the bow wave.
    # (elevation, response to sheer, breadth, rake, dry pigment)
    levels = [
        (-1.09,.00,.075,.885, PITCH),
        (-.967,.02,.378,.714, 0x261E22),
        (-.716,.05,.676,.599, 0x302228),
        (-.376,.09,.854,.424, 0x36282C),
        (-.075,.04,.923,.317, 0x392829),
        (.099,.029,.946,.284, 0x312427),
        (.317,.125,.961,.225, 0x402C2D),
        (.613,.212,.977,.164, 0x51332E),
        (.813,.240,.988,.119, 0x553631),
        (.894,.203,.992,.113, 0x886040),
        (1.027,.138,.996,.061, 0x9C9680),
        (1.058,.141,.997,.043, 0x675644),
        (DECK,.00,1.,.0, MOSS),
    ]

    def pl(frame, row, s):
        x,w,h = frame
        y,sheer,beam,rake,_ = row
        shift = (x/5.3)**3 * (1.18 if x>0 else .76)
        return V((x-rake*shift,y+sheer*(h-1.388),s*beam*w))

    def gun(frame,s,drop=0.,inset=0.):
        x,w,h = frame
        return V((x,h-drop,s*(w-min(w*.74,inset))))

    rand = Random(389).uniform
    for s in (-1,1):
        side = s*Z
        for i,(a,b) in enumerate(zip(MOULDS,MOULDS[1:])):
            for j,(lo,hi) in enumerate(zip(levels,levels[1:])):
                pigment = hi[4]
                v = rand(.935,1.025)
                if j in (6,7) and i in (2,8,14):
                    pigment = 0x503535
                if j==9 and i in (4,11):
                    pigment = 0x837D70
                pts = pl(a,lo,s),pl(b,lo,s),pl(b,hi,s),pl(a,hi,s)
                p.plane(pts,pigment,side,v,(.82,.91,.97,1.04))
                if 5<=j<=9 and b[0]-a[0]>.45:
                    # Broken brush strokes and worn grain. Each rests on the
                    # local chine instead of wrapping a texture over the bow.
                    for _ in range(1 if j!=9 else 3):
                        t = rand(.03,.61)
                        k = rand(.12,.83)
                        def stroke(u,f):
                            return (pts[0].lerp(pts[1],u).lerp(pts[3].lerp(pts[2],u),f)
                                    + side*.0046)
                        p.plane((stroke(t,k),stroke(t+.056,k+.081),stroke(t+rand(.09,.35),k-.021)),
                                COPPER if j==9 else pigment,side,rand(.57,1.26))
            keel_a, keel_b = pl(a,levels[0],s), pl(b,levels[0],s)
            p.plane((keel_a,keel_b,(keel_b.x,-1.105,0),(keel_a.x,-1.105,0)),PITCH,-Y)
            if a[0]==-2.47 and s==1:
                continue
            # Inboard face and a continuous length of sacrificial timber.
            inner_a = gun(a,s,a[2]-DECK,.096)
            inner_b = gun(b,s,b[2]-DECK,.096)
            p.plane((inner_a,inner_b,gun(b,s,.046,.096),gun(a,s,.046,.096)),
                    MOSS,-side,.90,(.58,.58,1.,1.))
            p.plane((pl(a,levels[-1],s),pl(b,levels[-1],s),gun(b,s,.046),gun(a,s,.046)),
                    VERDIGRIS,side,rand(.87,1.),(.72,.84,1.,.99))
            for dz in (0.,.096):
                p.plane((gun(a,s,.046,dz),gun(b,s,.046,dz),gun(b,s,0,dz),gun(a,s,0,dz)),
                        WET,side if not dz else -side)
            p.plane((gun(a,s),gun(b,s),gun(b,s,0,.096),gun(a,s,0,.096)),OAK,Y,
                    rand(.95,1.07))
            # 船首和船尾易蹭码头的弯段，用带斜肩的硬木护舷收住水线白漆。
            if b[0]<=-4.18 or a[0]>=3.48:
                def wale(frame,f,depth):
                    foot=pl(frame,levels[-3],s)
                    top=pl(frame,levels[-1],s)
                    taper=.26 if frame[0] in (-4.18,3.48) else 1.
                    return foot.lerp(top,f)+side*(depth*taper)
                profile=[(.02,-.002),(.18,.032),(.68,.041),(.92,-.002)]
                for j,(lo,hi) in enumerate(zip(profile,profile[1:])):
                    p.plane((wale(a,*lo),wale(b,*lo),wale(b,*hi),wale(a,*hi)),
                            (WET,OAK,PINE)[j],side,fade=(.81,.87,1.,.95))
                for end in (a,b):
                    if end[0] in (-5.30,-4.18,3.48,5.30):
                        p.plane([wale(end,*q) for q in profile],WET,X if end==b else -X)
            # 沿舷墙斜刷的橘红识别带与桅旗呼应，避开导缆孔和左舷锚。
            if a[0]==3.48:
                def flash(x,f):
                    frame=offset(x+.203*f)
                    return gun(frame,s,(frame[2]-DECK-.046)*(1-f))+side*.006
                marks=[3.503,3.559,3.593,3.827,3.89]
                for left,right,swatch in zip(marks,marks[1:],(BONE,MOSS,0xBB5331,CHALK)):
                    p.plane((flash(left,0),flash(right,0),flash(right,1),flash(left,1)),
                            swatch,side,fade=(.71,.82,1.,.93))
    for frame in (MOULDS[0],MOULDS[-1]):
        x,w,h = frame
        for lo,hi in zip(levels,levels[1:]):
            points = pl(frame,lo,-1),pl(frame,lo,1),pl(frame,hi,1),pl(frame,hi,-1)
            p.plane(points,hi[4],x*X,.88)
        p.timber((x-(.046 if x>0 else -.046),(h+DECK-.04)/2,0),(.092,h-DECK-.04,2*w),MOSS)
        p.timber((x-(.053 if x>0 else -.053),h-.022,0),(.106,.044,2*w-.003),OAK)
    # End-grain caps on the boarding opening.
    for x in (-2.47,-1.23):
        _,w,h = offset(x)
        p.timber((x,.5*(DECK+h),w-.05),(.044,h-DECK,.108),COPPER)


def salt_and_rust(p):
    """Chipped gunwale topcoat, old fastening holes and weeping scuppers."""
    r = Random(98)
    for side in (-1,1):
        def skin(x,h,d=.004):
            return V((x,h,(offset(x)[1]+d)*side))
        for i,(a,b) in enumerate(zip(MOULDS,MOULDS[1:])):
            if side==1 and a[0]==-2.47:
                continue
            # Wear is concentrated at corners and directly below the chocks.
            if i in (4,6,9,11,12,14,15):
                w = b[0]-a[0]
                x = a[0]+w*r.uniform(.20,.61)
                top = offset(x)[2]-.05
                low = top-min(.235,(top-DECK)*.84)
                p.plane([skin(x-.021,top),skin(x+.046,top-.004),
                         skin(x+.013,low+.059),skin(x-.006,low)],0x705644,Z*side,
                        fade=(.84,.85,.73,.71))
                p.plane([skin(x-.022,top-.004,.005),skin(x+.021,top-.002,.005),
                         skin(x+.004,top-.041,.005)],PINE,Z*side)
                p.shaft(skin(x,top-.038,-.011),skin(x,top-.038,.011),.015,BRONZE,sides=6)
            if i in (2,3,7,10,13,14,15):
                span = b[0]-a[0]
                start = a[0]+.111*span
                h = r.uniform(.06,.54)*(a[2]-1.264)+1.227
                marks = [skin(start+u*span,h+v) for u,v in (
                    (0.,-.011),(.13,.011),(.229,.005),(.291,.014),(.81,.006),(.177,-.008))]
                p.plane(marks,CELADON,side*Z,.89)
        for x in (-2.761,.381,2.49):
            width_a,width_b = offset(x-.08)[1],offset(x+.08)[1]
            t = V((1.,0.,side*(width_b-width_a)/.16)).normalized()
            n = t.cross(Y)*side
            center = skin(x,1.254,.011)
            p.timber(center,(.144,.067,.027),WET,(t,Y,t.cross(Y)),chamfer=.011)
            p.timber(center+n*.016,(.116,.037,.012),PITCH,(t,Y,t.cross(Y)))
            mark = .084 if x>1. else .111
            p.plane((center-.038*Y-.045*t,center-.036*Y+.041*t,
                     center-.071*Y+.027*t,center-mark*Y-.021*t),
                    0x715341,n,fade=(.89,.91,.75,.71))
        # The port side carries the anchor, starboard has a rope fairlead.
        if side==1:
            c = skin(4.398,1.581,.017)
            t = V((1,0,-.777)).normalized()
            n = t.cross(Y)
            for distance,gauge,color in ((.0,.152,BRONZE),(.009,.119,MOSS),(.019,.092,COAL)):
                pts = [c+n*distance+t*(1.437*gauge*cos(i*tau/12))+
                       Y*(.69*gauge*sin(i*tau/12)) for i in range(12)]
                p.plane(pts,color,n)
            p.plane((c-t*.131,c-t*.079,c-t*.091-.217*Y,c-t*.129-.164*Y),
                    0x77503C,n)


def stern_fittings(p):
    # Folding rescue steps, just above the water. The stays bend into the
    # transom below the rubbing band. Keep their centres clear of the planks.
    for s in (-1,1):
        p.cord([(-5.15,.803,s*.366),(-5.259,.799,s*.366),
                (-5.264,.082,s*.366),(-5.039,.073,s*.366)],.026,SLATE)
        p.timber((-5.207,.787,s*.366),(.042,.126,.117),MOSS,chamfer=.016)
        p.shaft((-5.222,.79,s*.366),(-5.282,.787,s*.366),.036,BRONZE)
        p.cord([(-5.168,1.972,s*.391),(-5.192,1.678,s*.379),
                (-5.218,1.558,s*.354)],.022,SLATE)
    for i in range(3):
        p.shaft((-5.261,.64-i*.249,-.363),(-5.261,.64-i*.249,.363),.024,VERDIGRIS,sides=7)
    for s in (-1,1):
        # Drain slots are on the angled quarters, facing back and out.
        along = V((.12,0,s*.346)).normalized()
        normal = along.cross(Y)
        at = V((-5.24,1.309,s*.843))
        p.timber(at,(.128,.069,.018),COPPER,(along,Y,normal))
        p.timber(at+normal*s*.011,(.092,.038,.008),COAL,(along,Y,normal))
    # A bundled grey rescue sling on the port quarter. The lashing travels
    # through the rail and back under the roll, leaving both cleats clear.
    c = V((-4.881,1.789,-.845))
    u = V((.785,0,-.62)).normalized()
    n = u.cross(Y)
    p.shaft(c-u*.321,c+u*.341,.118,0x6C705D,.105,9)
    for j in (-.190,.165):
        at = c+u*j
        p.shaft(at-.024*u,at+.024*u,.122,WET,sides=9)
        p.cord([at-n*.069,at+Y*.19-n*.188,at+Y*.204-n*.147,
                at+.1*Y+.028*n],.014,FLAX)


def sole(p):
    # Pitch between the planks. Each strake ends at the mould, not across
    # the top of the bulwark. Joint lines are staggered along the length.
    for (x,w,_), (x1,w1,_) in zip(MOULDS,MOULDS[1:]):
        p.plane(((x*.997,1.195,.016-w),(x1*.997,1.195,.016-w1),
                 (x1*.997,1.195,w1-.016),(x*.997,1.195,w-.016)),COAL,Y)
    r = Random(812)
    for index in range(19):
        z = (index-9)*.178
        z0,z1 = z-.086,z+.086
        outer = max(abs(z0),abs(z1))+.018
        trim = [x for x,w,h in MOULDS if w>=outer]
        for (x,w,_),(xx,ww,_) in zip(MOULDS,MOULDS[1:]):
            if min(w,ww)<outer<max(w,ww):
                trim.append(x+(xx-x)*(outer-w)/(ww-w))
        cuts = [min(trim),max(trim)]
        cuts += [x for x in (-3.1+r.uniform(-.8,.8),.1+r.uniform(-.6,.6),2.78+r.uniform(-.6,.6))
                 if cuts[0]+.15<x<cuts[1]-.15]
        cuts.sort()
        def ao(x):
            edge = min(1.,(offset(x)[1]-outer)/.35)
            house = min(1.,max(.39-x,x-3.15,abs(z)-1.02,0.)/.58)
            bench = min(1.,abs(x+3.92)/.59)
            return .50+.15*edge+.26*house+.09*bench
        for x0,x1 in zip(cuts,cuts[1:]):
            x0+=.004
            x1-=.004
            base = r.choice((0x91745B,0x937457,0x896949,0x84614D,0x846D58))
            p.plane(((x0,DECK,z0),(x0,DECK,z1),(x1,DECK,z1),(x1,DECK,z0)),
                    base,Y,fade=(ao(x0),ao(x0),ao(x1),ao(x1)))
            if x1-x0>.87:
                m = r.uniform(x0+.18,x1-.62)
                zz = z+r.uniform(-.058,.058)
                p.plane(((m-.12,1.201,zz),(m+.04,1.201,zz+.011),
                         (m+r.uniform(.17,.59),1.201,zz-.004)),base,Y,.70*ao(m))


def benches(p):
    # Bench seat height and depth match the adult's bent knees. A single
    # backboard keeps the seated child's silhouette clear from both sides.
    for z in (-.96,0.,.96):
        for x in (-4.11,-3.758):
            p.timber((x,1.399,z),(.085,.413,.090),WET)
        p.timber((-3.92,1.562,z),(.493,.082,.118),MOSS)
        p.spar((-4.09,1.22,z),(-4.247,2.119,z),.069,.075,VERDIGRIS)
    for i,x in enumerate((-4.064,-3.91,-3.756)):
        p.timber((x,SEAT-.024,0),(.148,.048,2.294),(OAK,PINE,OAK)[i],chamfer=.019)
    p.timber((-3.91,SEAT-.024,0),(.443,.035,2.23),WET)
    p.timber((-4.25,2.016,0),(.069,.173,2.28),OAK,chamfer=.02)
    p.timber((-4.226,1.852,0),(.064,.093,2.28),OAK)
    # Low dry shelf at the transom with two folded life blankets secured
    # in sailcloth. Keep a clear lane from the gate to the bench.
    p.timber((-4.647,1.387,0),(.484,.376,1.346),MOSS,chamfer=.04)
    p.timber((-4.65,1.596,0),(.505,.051,1.35),WET)
    for z in (-.284,.287):
        p.timber((-4.649,1.712,z),(.417,.162,.538),FLAX,chamfer=.068)
        p.timber((-4.649,1.727,z),(.433,.177,.051),COPPER)
        p.timber((-4.865,1.725,z),(.021,.049,.061),BRONZE)
        for x in (-4.736,-4.584):
            p.plane(((x-.019,1.795,z+.043),(x+.008,1.795,z+.198),
                     (x+.031,1.795,z+.104)),OAK,Y,.981)
    # Lashing sockets for the waterproof medicine crate. The box itself
    # belongs to the replay and may never be baked into the boat.
    for x in (-2.222,-1.578):
        for z in (-1.213,-.467):
            p.timber((x,1.208,z),(.095,.019,.086),SLATE)
            p.hoop((x,1.231,z),X,Y,.032,.007,BRONZE,9,4)


def fender(p,c,t,n,scale):
    # A truck tyre after years against stone. Its section turns from a tight
    # inner bead into a high sidewall and a broad, flattened tread. The wear
    # ridge is discontinuous on purpose. It should never read as a white rim.
    shoulder = 0x302F35
    carcass = 0x22222B
    wall = 0x27262C
    groove = 0x17171E
    # Radius in the face, width along the axle, colour of the incoming strip.
    section = [
        (.192,-.076,groove), (.194,-.096,0x242329), (.207,-.105,wall),
        (.223,-.104,carcass), (.277,-.120,carcass), (.35,-.118,wall),
        (.41,-.095,wall), (.433,-.07,carcass),
        (.438,-.051,wall), (.433,-.044,carcass), (.433,-.036,groove),
        (.438,-.029,carcass), (.438,.028,wall), (.433,.035,carcass),
        (.433,.044,groove), (.438,.051,carcass), (.435,.071,shoulder),
        (.426,.087,0x313038), (.412,.101,0x34333B), (.391,.109,wall),
        (.381,.117,shoulder), (.376,.114,0x201F26), (.358,.118,wall),
        (.315,.122,wall), (.268,.119,0x24232A), (.241,.112,carcass),
        (.233,.116,0x303037), (.225,.110,wall), (.212,.106,wall),
        (.203,.101,0x39383D), (.195,.092,shoulder), (.191,.075,carcass),
    ]
    divisions=42
    def rim(angle):
        return (t*sin(angle)+Y*cos(angle))
    def point(a,r,d):
        return c+(rim(a)*r+n*d)*scale
    for k in range(divisions):
        a,b=k*tau/divisions,(k+1)*tau/divisions
        curve=rim((a+b)/2)
        for i,(r,d,col) in enumerate(section):
            prev_r,prev_d,_=section[i-1]
            outside=curve*(d-prev_d)-n*(r-prev_r)
            p.plane((point(a,prev_r,prev_d),point(b,prev_r,prev_d),point(b,r,d),
                     point(a,r,d)),col,outside,soft=True)

    # Broken lateral grooves roll over the tread shoulders. Their widths stay
    # below the outer diameter even where they finish on the visible side.
    for k in range(28):
        a=tau*(k+.16)/28
        for side in (-1,1):
            band=[(0,.439,.0),(.031,.4389,.037),(.058,.4387,.088),(.08,.433,.111),
                  (.099,.418,.098),(.111,.393,.08)]
            for (d,r,da),(d1,r1,da1) in zip(band,band[1:]):
                x,y=a+da,a+da1
                p.plane((point(x,r,d*side),point(x+.021,r,d*side),
                         point(y+.022,r1,d1*side),point(y,r1,d1*side)),
                        0x1D1C23,rim(x),soft=True)
    for a,start,end in ((1.61,.264,.319),(3.57,.31,.349),(-2.26,.339,.366)):
        p.plane((point(a,start,.123),point(a+.04,end,.123),
                 point(a+.19,end,.124),point(a+.154,end-.006,.125)),
                0x33323A,n)


def binding(p,a,b,rad=.014):
    # Three turns and a short tucked end. The axis follows the loaded rope.
    m=(b-a).normalized()
    u=crossbar(m)
    v=m.cross(u)
    wrap=[]
    for i in range(28):
        angle=tau*i/9
        wrap.append(a.lerp(b,i/27)+(u*cos(angle)+v*sin(angle))*rad)
    p.cord(wrap,rad*.499,0x937858,6)


def fender_line(p,hook,c,t,n,scale,a):
    # Thread the line through the eye and return it behind the casing. The
    # short exposed end has a stopper knot, separate from the loaded strand.
    def eye(h,d):
        return c+scale*(t*(.119*a)+h*Y+d*n)
    start=hook+n*.102+Y*.025
    meet=eye(.359,.144)
    ledge=start+.049*n-.009*Y
    p.cord([hook-.024*Y,hook+.021*Y,start,ledge,
            meet,eye(.257,.144),eye(.163,.133),eye(.13,.088),
            eye(.128,.031),eye(.128,-.067),eye(.145,-.102),
            eye(.213,-.116),eye(.349,-.102),eye(.456,-.069),
            hook+n*.115-Y*.096,hook+n*.073],.017,0xA08969,8)
    lo=ledge.lerp(meet,.554)
    hi=ledge.lerp(meet,.312)
    axis=(meet-start).normalized()
    binding(p,lo,hi,.023)
    out=lo+a*t*.027+.013*n
    p.cord([hi-a*t*.022,lo-a*t*.024,out,
            out+axis*.059+a*t*.013,out+axis*.099+a*t*.029],.012,0x907253,6)
    p.shaft(out+axis*.082+a*t*.019,out+axis*.106+a*t*.031,.013,0xC0AA83,.009,7)
    p.hoop(hook+n*.021,Y,t,.031,.011,FLAX,11)


def gunwales(p):
    # Hand rails follow the changing sheer on both sides. The two openings
    # at the fore cleats let a line run from a bollard without fouling a rail.
    for s in (-1,1):
        runs = [(-5.174,-4.592,-3.54,-2.47),(-1.23,-.32,.804,1.894,3.04),
                (3.942,4.488,4.938,5.159)]
        if s<0:
            runs = [runs[0]+runs[1],runs[2]]
        for stations in runs:
            pts = []
            for x in stations:
                _,w,h = offset(x)
                z = s*(w-.07)
                y = max(1.983,h+.389)
                p.shaft((x,h,z),(x,y,z),.021,SLATE,sides=6)
                p.shaft((x,h-.028,z),(x,h+.078,z),.043,MOSS,sides=10)
                p.shaft((x,h+.061,z),(x,h+.094,z),.048,0x57554C,.036,10)
                p.shaft((x,y-.066,z),(x,y-.009,z),.029,0x343F3E,sides=9)
                p.shaft((x,y-.24,z),(x,y-.204,z),.025,0x88694A,sides=8)
                pts.append(V((x,y,z)))
            p.cord(pts,.024,VERDIGRIS,10)
            for a,b in zip(pts,pts[1:]):
                p.cord(sag(a-Y*.218,b-Y*.218,.045,4),.011,FLAX)
                v=(b-a).normalized()
                p.shaft(a+v*.012,a+v*.066,.03,0x425350,sides=9)
                p.shaft(b-v*.046,b-v*.012,.03,0x3D4F4B,sides=9)
                p.shaft(b-v*.054,b-v*.046,.031,0x85785A,sides=9)
        for leg in (-4.18,3.48):
            pin = V(PINS["LineAft" if leg<0 else "LineFore"])
            pin.z *= s
            p.timber((leg,pin.y-.148,pin.z),(.433,.077,.186),MOSS,chamfer=.032)
            p.timber((leg,(pin.y-.126+DECK)/2,pin.z),(.19,pin.y-.126-DECK,.14),WET)
            for dx in (-.101,.101):
                p.shaft(pin+V((dx,-.142,0)),pin+V((dx,.066,0)),.037,SLATE)
            p.shaft(pin-X*.24,pin+X*.24,.033,SLATE)
        # Transfer eyes and blocks. Thick rubber is concentrated at the
        # landing side, where the hull comes hard against the piling.
        stations = (-3.72,-.71,1.265,2.966) if s==1 else (-3.288,.236,2.925)
        for i,x in enumerate(stations):
            _,w,h = offset(x)
            _,w0,_ = offset(x-.242)
            _,w1,_ = offset(x+.242)
            along = V((1.,0.,s*(w1-w0)/.484)).normalized()
            side = along.cross(Y)*s
            center = V((x,.683+(.073 if x>2 else 0)+.058*sin(8*x),s*(w+.097)))
            scale = (1.,.874,1.023,.942)[i]
            fender(p,center,along,side,scale)
            cleat=V((x,h+.042,s*(w-.055)))
            p.shaft(cleat-.181*along,cleat+.181*along,.019,SLATE,sides=9)
            for a in (-1,1):
                hook = cleat+along*(a*.113)
                p.shaft(hook-Y*.077,hook+Y*.015,.032,COAL,sides=9)
                p.shaft(hook+Y*.013,hook+Y*.022,.034,BRONZE,sides=9)
                fender_line(p,hook,center,along,side,scale,a)
    for x in (-5.174,5.159):
        _,w,h = offset(x)
        z = w-.07
        y = max(1.983,h+.389)
        p.cord([V((x,y,-z)),V((x,y,z))],.027,VERDIGRIS,6)
    # The wet line is coiled next to the after fairlead. A strand of
    # darker repair marline ties it down against the transom.
    for r in (.133,.167,.202,.237):
        p.hoop((-4.476,1.237,.959),X,Z,r,.018,FLAX,14)
    p.cord([(-4.477,1.252,1.173),(-4.373,1.424,1.238),
            (-4.27,1.686,1.275),(-4.083,1.660,1.298)],.017,FLAX)


def life_buoy(p, center, facing):
    # 压扁的软木胎，反光布沿弧面包边。外圈抓绳分四段，在穿带处收紧。
    for quarter in range(4):
        base = tau*(quarter+.5)/4
        def radial(a):
            return X*cos(base+a)+Y*sin(base+a)
        angles = (-.17,.0,.17,.374,.58,.785,1.,1.20,tau/4-.17)
        def skin(theta,k):
            # 包带中央略隆起，两边共用胎体的边缘。
            thick = .004 if theta==0 else 0.
            angle = k*tau/10
            return (center+radial(theta)*(.293+(.088+thick)*cos(angle))
                    +facing*(.069+thick)*sin(angle))
        for i,(a,b) in enumerate(zip(angles,angles[1:])):
            color = BONE if i<2 else (0xCA633A,0xBF5232,0xC75D33,0xB74D2D)[quarter]
            for j in range(10):
                pts = (skin(a,j),skin(b,j),skin(b,j+1),skin(a,j+1))
                angle=(j+.5)*tau/10
                normal=radial((a+b)*.5)*cos(angle)+facing*sin(angle)
                p.plane(pts,color,normal,tone=.91+.09*normal.y,soft=True)
        path=[]
        for k in range(9):
            f=k/8
            path.append(center+radial(f*tau/4)*(.379+.056*sin(f*tau/2))
                        -Y*(.019*sin(f*tau/2))+facing*.019)
        p.cord(path,.012,FLAX,6)
        p.shaft(center+radial(0)*.354+facing*.017,
                center+radial(0)*.396+facing*.017,.021,BRONZE,sides=6)


def cabin(p, panes):
    # The trunk narrows at the nose, sheltered by an overhanging roof.
    # Open the aft companionway and leave the wheel and chart desk visible.
    x0,x1 = .53,2.998
    sill,head = 2.164,3.074
    p.timber((1.759,1.282,0),(2.643,.161,2.222),MOSS,chamfer=.112)
    p.timber((1.762,1.374,0),(2.573,.04,2.171),OAK,chamfer=.078)
    p.timber((1.765,3.117,0),(2.58,.103,2.179),PITCH,chamfer=.101)

    def lightwell(a,b,c,d,normal):
        # A broad diagonal reflection under the visor. Give the glass depth
        # by varying the transparency colour rather than drawing an outline.
        panes.plane((a,b,c,d),0x699091,normal,fade=(.79,.95,.70,.53))
        e = normal*.009
        panes.plane((a.lerp(b,.098)+e,a.lerp(b,.217)+e,
                     d.lerp(c,.685)+e,d.lerp(c,.481)+e),
                    0xA1B4AE,normal,fade=(.67,.85,.97,.73))
        panes.plane((a.lerp(b,.287)+e,a.lerp(b,.315)+e,
                     d.lerp(c,.782)+e,d.lerp(c,.756)+e),
                    0x91A398,normal,fade=(.54,.78,.82,.93))
        # Dark putty beneath the narrow rolled sash. The lip changes value
        # towards the lower corner where rainwater runs down to the sill.
        def inset(amount):
            return [a.lerp(b,amount).lerp(d.lerp(c,amount),amount)+normal*.022,
                    b.lerp(a,amount).lerp(c.lerp(d,amount),amount)+normal*.022,
                    c.lerp(d,amount).lerp(b.lerp(a,amount),amount)+normal*.022,
                    d.lerp(c,amount).lerp(a.lerp(b,amount),amount)+normal*.022]
        rim,gap=inset(.039),inset(.069)
        for j in range(4):
            p.plane((rim[j-1],rim[j],gap[j],gap[j-1]),0x393D38,normal,
                    tone=(.72,1.15,.92,.65)[j])
        p.spar(gap[0]+normal*.002,gap[1]+normal*.002,.013,.022,0x936945)

    def windows(posts, normal):
        p.spar(posts[0][0],posts[-1][0],.047,.066,MOSS)
        p.spar(posts[0][1],posts[-1][1],.067,.092,COAL)
        for (a,d),(b,c) in zip(posts,posts[1:]):
            lightwell(a,b,c,d,normal)

    for s in (-1,1):
        z = s*1.037
        side = s*Z
        p.timber((1.767,1.743,z),(2.475,.802,.082),VERDIGRIS,chamfer=.023)
        # A pale upper panel below the windows catches and loses skylight.
        p.plane(((x0,1.684,s*1.081),(x1,1.684,s*1.081),
                 (x1,2.105,s*1.081),(x0,2.105,s*1.081)),
                CHALK,side,fade=(.69,.78,1.,.83))
        p.timber((1.773,2.128,s*1.043),(2.58,.069,.184),OAK)
        p.timber((1.773,2.157,s*1.126),(2.577,.016,.035),0xA88058)
        p.timber((1.783,2.092,s*1.106),(2.405,.023,.042),WET)
        # A pair of old bronze latch plates, on the sliding lights only.
        for x in (1.16,1.425):
            p.timber((x,2.199,s*1.075),(.106,.054,.028),0x794F32,chamfer=.012)
            for dx in (-.032,.032):
                p.shaft((x+dx,2.199,s*1.085),(x+dx,2.199,s*1.098),.0075,
                        0xB59B72,sides=8)
        p.timber((1.751,1.453,s*1.084),(2.415,.088,.074),MOSS)
        posts = (x0,1.322,2.156,x1)
        corners = [(V((x,sill,z)),V((x+dx,head,s*.999)))
                   for x,dx in zip(posts,(0.,.011,.034,.114))]
        for j,(lo,hi) in enumerate(corners):
            p.spar(lo,hi,.101 if j in (0,3) else .071,.096,CHALK if j!=2 else CELADON)
        windows(corners,side)
        # Gutter downpipe, grab iron and spare safety belt.
        p.cord([(x0+.061,3.169,s*1.137),(x0+.033,2.917,s*1.109),
                (x0+.033,1.511,s*1.122),(x0+.212,1.462,s*1.116)],.031,MOSS,10)
        for y in (1.704,2.872):
            p.shaft((x0+.033,y-.022,s*1.118),(x0+.033,y+.018,s*1.118),
                    .041,0x655644,sides=12)
        p.cord([(2.156,1.982,s*1.083),(2.156,2.021,s*1.151),
                (2.156,2.066,s*1.165),(2.156,2.683,s*1.154),
                (2.156,2.718,s*1.118),(2.156,2.744,s*1.018)],.022,BRONZE,10)
        for y,z0 in ((1.984,1.082),(2.744,1.036)):
            p.shaft((2.156,y,s*(z0-.01)),(2.156,y,s*(z0+.028)),.047,COPPER,sides=9)
        for x in (.749,1.795,2.734):
            p.timber((x,1.782,s*1.084),(.053,.344,.012),0x786E60)
            p.shaft((x,1.921,s*1.089),(x,1.921,s*1.097),.014,COPPER,sides=8)
        for x in (.717,1.918,2.852):
            p.shaft((x,1.552,z),(x,1.552,s*1.108),.031,SLATE,sides=6)
        if s>0:
            life_buoy(p,V((1.378,1.781,1.223)),Z)
            p.cord([(1.26,2.121,1.098),(1.26,2.175,1.226),(1.378,2.147,1.299),
                    (1.527,2.174,1.226),(1.527,2.12,1.09)],.017,WET)
        else:
            p.timber((1.334,1.754,-1.096),(.913,.333,.063),MOSS)
            for i in range(6):
                x = .938+i*.135
                p.timber((x,1.754,-1.134),(.067,.229,.042),COAL)
                p.timber((x-.027,1.757,-1.155),(.023,.218,.027),CELADON)
            p.timber((1.334,1.912,-1.128),(.923,.03,.074),0x5C7165)
            p.timber((1.334,1.59,-1.113),(.916,.036,.055),0x30362F)
            for x in (.901,1.752):
                p.shaft((x,1.881,-1.125),(x,1.881,-1.144),.009,BRONZE,sides=7)
        # Two leaves of the back panel frame a genuine central doorway.
        p.timber((x0,2.19,s*.729),(.081,1.74,.656),CELADON)
        p.timber((.49,1.747,s*.729),(.053,.794,.642),MOSS)
        p.timber((.455,2.174,s*.395),(.102,1.772,.062),WET)
        p.timber((.452,2.691,s*.73),(.081,.544,.439),WET,chamfer=.03)
        p.timber((.404,2.699,s*.73),(.022,.424,.335),0x263339)
        p.timber((.389,2.545,s*.73),(.02,.042,.318),VERDIGRIS)
        for y in (1.656,2.527):
            p.shaft((.402,y-.063,s*.403),(.402,y+.062,s*.403),.019,BRONZE,sides=10)
            p.timber((.427,y,s*.447),(.019,.061,.105),0x776341)
    p.timber((x0,3.053,0),(.19,.109,2.034),MOSS)
    p.timber((.458,1.372,0),(.176,.079,.783),BRONZE)
    p.timber((.396,1.247,.055),(.231,.091,.744),OAK)

    # Raked forward windscreen with a salt-darkened central mullion.
    p.timber((2.965,1.75,0),(.118,.816,2.057),VERDIGRIS)
    p.timber((3.054,2.084,0),(.093,.13,2.079),CHALK)
    front = [(V((x1,sill,z*1.037)),V((x1+.114,head,z*.999)))
             for z in (-1,-.34,.34,1)]
    for lo,hi in front[1:-1]:
        p.spar(lo,hi,.068,.059,VERDIGRIS)
    windows(front,X)
    p.cord([(3.066,2.228,-.28),(3.148,2.691,.162),(3.167,2.929,.308)],.014,COAL)
    p.spar((3.072,2.28,.365),(3.174,2.924,.223),.024,.026,PITCH)

    # Chart cabinet. Narrow surfaces under the roof get very little sky.
    p.timber((2.646,1.681,0),(.438,.678,1.823),WET,chamfer=.049)
    p.timber((2.611,2.024,0),(.54,.087,1.929),OAK,chamfer=.031)
    p.timber((2.515,2.114,.28),(.278,.132,.674),MOSS)
    for z in (.09,.321,.513):
        p.shaft((2.465,2.15,z),(2.465,2.219,z),.084,BRONZE)
        p.shaft((2.465,2.211,z),(2.465,2.226,z),.066,BONE)
    p.shaft((2.121,2.229,.292),(2.501,2.073,.292),.049,SLATE)
    p.hoop((2.106,2.239,.292),Y,Z,.215,.018,OAK,16)
    for i in range(3):
        spoke = (Y*sin(i*tau/6)+Z*cos(i*tau/6))*.221
        p.shaft(V((2.106,2.239,.292))+spoke,V((2.106,2.239,.292))-spoke,.011,BRONZE,sides=5)
    p.timber((2.638,2.074,-.481),(.332,.009,.421),0xBAAC87)
    p.timber((1.388,1.634,-.782),(1.296,.52,.441),MOSS,chamfer=.031)
    p.timber((1.394,1.918,-.774),(1.30,.06,.465),WET,chamfer=.041)
    p.shaft((1.709,1.407,.292),(1.709,1.974,.292),.048,SLATE)
    p.timber((1.702,2.01,.292),(.381,.108,.408),WET,chamfer=.056)
    p.timber((1.502,2.171,.292),(.069,.345,.387),OAK,chamfer=.036)

    # 左舷快取架挂在栏杆外侧，避开药箱和乘客的通道。
    life_buoy(p,V((-1.918,1.682,-1.925)),-Z)
    for x in (-2.106,-1.73):
        p.cord([(x,1.922,-1.717),(x,2.003,-1.72),(x,2.012,-1.831),
                (x,1.888,-1.836),(x,1.823,-1.906),(x,1.822,-1.982),
                (x,1.873,-2.012)],.016,BRONZE,6)


def roof(p):
    # Asymmetric shallow camber in five rolled metal sheets, guttered at
    # the sides. Raised seams and a few old solder patches catch the sky.
    ridges = [(-1.223,3.166),(-.842,3.289),(-.429,3.335),
              (.147,3.358),(.667,3.301),(1.233,3.169)]
    for i,((a,lo),(b,hi)) in enumerate(zip(ridges,ridges[1:])):
        start, end = .312, 3.279
        color = (0x613634,0x743B32,0x70372E,0x663733,0x562F30)[i]
        p.plane(((start,lo,a),(end,lo,a),(end,hi,b),(start,hi,b)),
                color,Y,fade=(.86,1.02,.96,1.08))
        p.plane(((start,lo-.111,a),(end,lo-.111,a),(end,hi-.111,b),(start,hi-.111,b)),
                TAR,-Y,.73)
        for x in (start,end):
            p.plane(((x,lo,a),(x,hi,b),(x,hi-.111,b),(x,lo-.111,a)),
                    TAR, X if x==end else -X)
        if i:
            p.timber((1.789,lo+.009,a),(2.957,.022,.027),OXIDE,tone=.86)
        if i in (1,3):
            u = 2.371 if i==1 else .951
            p.plane(((u,lo+.007,a),(u+.217,lo+.007,a),
                     (u+.266,hi+.007,b),(u-.042,hi+.007,b)),color,Y,.774)
    for s in (-1,1):
        p.timber((1.781,3.111,s*1.221),(3.05,.131,.069),TAR,chamfer=.026)
        p.timber((1.782,3.186,s*1.221),(3.069,.035,.085),OXIDE,chamfer=.022)
        # Soldered rain gutter, dark lip in relief beneath the canvas.
        p.shaft((.266,3.078,s*1.254),(3.302,3.078,s*1.254),.029,0x482E30,sides=12)
        p.shaft((.274,3.173,s*1.262),(3.294,3.173,s*1.262),.012,0x864933,sides=9)
        for x in (.383,1.655,3.152):
            p.timber((x,3.122,s*1.251),(.055,.161,.036),0x55322F,chamfer=.014)
            p.shaft((x,3.138,s*1.26),(x,3.138,s*1.276),.012,0x927454,sides=7)
        p.timber((.342,3.088,s*1.084),(.186,.077,.264),WET,chamfer=.021)
    # Canvas sun flap above the outer tiller. Tucks back tight to the
    # wheelhouse so the port-side boarding crew remain visible from above.
    for z in (-1.156,1.156):
        p.shaft((.509,2.923,z*.85),(.509,2.923,z*1.026),.037,SLATE,sides=7)
        p.spar((.508,2.927,z),(-.354,3.069,z),.031,.043,MOSS)
        p.cord([(-.353,3.069,z),(-.381,3.115,z*.947),(-.363,3.135,z*.947)],.018,FLAX)
    p.shaft((-.366,3.127,-1.119),(-.366,3.127,1.119),.023,MOSS)
    edge = [(-1.146,3.078),(-.742,3.118),(-.24,3.173),(.332,3.151),(.704,3.123),(1.15,3.063)]
    for i,((a,y),(b,h)) in enumerate(zip(edge,edge[1:])):
        p.plane(((.431,y+.109,a),(-.373,y,a),(-.373,h,b),(.431,h+.109,b)),
                0x61594A,Y,tone=.91+.076*sin(i*2.37))
        p.plane(((-.373,y,a),(-.373,y-.057,a),(-.373,h-.053,b),(-.373,h,b)),
                MOSS,-X)
        p.cord([(-.379,y-.047,a),(-.379,h-.044,b)],.008,0x928164,6)
        if i:
            p.shaft((-.353,y+.002,a),(.407,y+.106,a),.008,0x524935,sides=6)
        for off in (.134,.84):
            z=a+(b-a)*off
            v=y+off*(h-y)-.027
            p.shaft((-.371,v,z),(-.38,v,z),.010,0xA48D66,sides=7)


def emergency_raft(p):
    # 密封筏筒置于左舷屋面两只托座上。角部收圆，半壳合缝沿筒身伸展。
    c=V((2.351,3.601,-.461))
    shell=[(-.593,.118),(-.576,.164),(-.537,.187),(-.473,.194),
           (.473,.194),(.537,.187),(.576,.164),(.593,.118)]
    for i,((a,r),(b,t)) in enumerate(zip(shell,shell[1:])):
        p.shaft(c+X*a,c+X*b,r,0xC3B496 if i!=3 else 0xD2C4A5,t,
                sides=16,caps=False)
    for s in (-1,1):
        p.plane(circle(c+X*(s*.593),Y,Z,.118,16),CHALK,X*s)
        p.shaft(c+Z*(s*.19)-X*.509,c+Z*(s*.19)+X*.509,.013,0x8C785D,sides=6)
        seat=c+X*(s*.352)
        p.timber(seat-Y*.226,(.143,.148,.43),MOSS,chamfer=.021)
        p.timber(seat-Y*.163,(.091,.036,.448),WET,chamfer=.014)
        # 宽织带压过圆肩，向下折入支座两端的扣件。
        def strap(k):
            return seat+.203*(Z*cos(k*tau/24)+Y*sin(k*tau/24))
        for a in range(12):
            b=a+1
            p.plane([strap(a)-.036*X,strap(a)+.036*X,
                     strap(b)+.036*X,strap(b)-.036*X],TILE,strap(a)-seat)
        for d in (-1,1):
            p.timber(seat+Z*(d*.203)-Y*.077,(.072,.157,.012),TILE)
            p.timber(seat+Z*(d*.204)-Y*.112,(.088,.045,.028),BRONZE,chamfer=.008)


def pennant(p):
    # 旗面在升旗绳旁张紧，越往后越窄。两道斜向折痕打散平直的外缘。
    pole=V((1.72,4.468,.06))
    for s in (-1,1):
        p.hoop(pole+Y*(s*.188),X,Z,.05,.009,BRONZE,10,5)
    p.shaft(pole-X*.061-Y*.203,pole-X*.061+Y*.203,.013,FLAX,sides=6)
    # 距桅、垂度、偏移、半幅与朝向。布面共用原船的双面顶点色材质。
    folds=[(.061,0,0,.194,0),(.104,-.005,.003,.191,.016),
           (.287,-.021,.086,.177,.041),(.421,-.012,.12,.161,.052),
           (.562,.006,.112,.144,.042),(.698,.025,.063,.13,.042),
           (.885,.019,.031,.108,.032),(1.097,-.016,.067,.081,.017),
           (1.263,-.044,.147,.053,.015),(1.442,-.058,.179,.013,0)]
    def fold(station,h):
        length,drop,drift,height,skew=station
        return pole+V((-length-h*skew,drop+h*height,drift+skew*(1-h*h)))
    for i,(a,b) in enumerate(zip(folds,folds[1:])):
        color=BONE if i in (0,3) else 0xC45632
        for lo,hi,tone in ((-1.,-.17,.86),(-.17,.89,1.),(.89,1.,1.1)):
            p.plane([fold(a,lo),fold(b,lo),fold(b,hi),fold(a,hi)],
                    color,Z,tone,(.87,.98,1.,1.04))


def mast(p):
    # A short hinged signal post, its stays under tension. The horn, aerial
    # and canvas terminate at different heights to break up the skyline.
    x,_,z = LIGHTS["GlowMast"]
    p.timber((x,3.4,z),(.32,.159,.261),MOSS,chamfer=.033)
    p.shaft((x,3.404,z),(x,4.772,z),.069,0x847353,.038,sides=7)
    p.shaft((x,3.503,z),(x,3.696,z),.081,VERDIGRIS)
    p.shaft((x,4.167,z-.720),(x,4.167,z+.729),.027,BRONZE)
    p.shaft((x,4.115,z),(x,4.211,z),.063,MOSS)
    for y in (3.718,4.036,4.278):
        p.shaft((x,y-.011,z),(x,y+.013,z),.061,0x564435,sides=12)
    p.shaft((x,4.701,z),(x,4.774,z),.106,COAL)
    p.shaft((x,4.951,z),(x,5.013,z),.121,COPPER,.036)
    for s in (-1,1):
        p.shaft((x,3.913,z),(x,4.169,z+s*.475),.019,SLATE,sides=5)
        p.shaft((x+s*.085,4.766,z),(x+s*.085,4.966,z),.009,COAL,sides=5)
        p.cord(sag((x,4.164,z+s*.637),(3.042,3.201,s*.934),.069),.011,WET)
        p.cord(sag((x,4.164,z+s*.637),(.586,3.204,s*1.092),.086),.012,COAL)
        p.shaft((x,4.167,z+s*.603),(x,4.167,z+s*.694),.039,COPPER,sides=10)
        p.hoop((x,4.124,z+s*.632),X,Y,.036,.013,BRONZE,12,5)
        p.timber((.582,3.178,s*1.084),(.153,.036,.117),MOSS,chamfer=.019)
        p.hoop((.59,3.207,s*1.08),X,Y,.035,.011,BRONZE,12,5)
        p.timber((2.768,3.203,s*1.131),(.305,.192,.154),MOSS,chamfer=.043)
        p.timber((2.853,3.232,s*1.196),(.129,.097,.066),
                 0x7A332B if s<0 else 0x467757,chamfer=.024)
    p.shaft((2.075,3.335,.724),(1.87,4.198,.729),.019,SLATE,.011,sides=6)
    p.shaft((2.302,3.271,.671),(2.302,3.524,.671),.051,COAL)
    p.shaft((2.145,3.522,.671),(2.494,3.522,.671),.048,BRONZE,.072)
    p.shaft((2.476,3.522,.671),(2.691,3.522,.671),.071,COPPER,.132)
    p.shaft((2.687,3.522,.671),(2.701,3.522,.671),.111,PITCH)

    # Iron exhaust and heat shield. The upper edge is charred, with a thin
    # rust-coloured lip where the riveted cap was replaced.
    x,y,z = PINS["Exhaust"]
    p.shaft((x,3.179,z),(x,3.407,z),.252,TAR,.211,sides=20)
    p.shaft((x,3.385,z),(x,3.819,z),.185,MOSS,.172,sides=20)
    p.shaft((x,3.767,z),(x,4.148,z),.149,SLATE,.137,sides=20)
    p.shaft((x,3.701,z),(x,3.744,z),.186,COPPER,sides=20)
    p.shaft((x,3.94,z),(x,4.181,z),.168,COAL,.186,sides=20)
    p.shaft((x,4.178,z),(x,y,z),.141,PITCH,sides=22,tone=.72)
    p.hoop((x,4.169,z),X,Z,.182,.014,0x413A3C,20,7)
    p.hoop((x,3.956,z),X,Z,.17,.014,0x433E42,20,6)
    p.hoop((x,3.414,z),X,Z,.201,.012,0x58433B,20,6)
    for i in range(8):
        t=i*tau/8
        q=V((x+.187*cos(t),3.726,z+.187*sin(t)))
        p.shaft(q,q+V((.007*cos(t),0,.007*sin(t))),.011,BRONZE,sides=7)
    p.cord([(x-.094,3.369,z-.232),(x-.116,3.784,z-.232),
            (x+.124,3.784,z-.232),(x+.124,3.369,z-.232)],.021,BRONZE)
    # Bulb baskets, aimed fore and aft respectively.
    x,y,z = LIGHTS["GlowBow"]
    p.shaft((x-.181,3.305,z),(x-.181,y,z),.078,MOSS)
    p.shaft((x-.309,y,z),(x-.03,y,z),.086,COAL,.184,sides=12)
    p.shaft((x-.092,y,z),(x-.005,y,z),.192,BRONZE,sides=12)
    p.shaft((x-.009,y,z),(x+.008,y,z),.173,SLATE,sides=12)
    x,y,z = LIGHTS["GlowDeck"]
    p.timber((x+.04,y+.051,z),(.211,.166,.412),PITCH,chamfer=.027)


def lenses(name):
    c = V(LIGHTS[name])
    p = Piece(name,c)
    if name=="GlowMast":
        p.shaft(c-Y*.101,c+Y*.089,.072,0xFFD18A,sides=9)
    elif name=="GlowBow":
        p.shaft(c+X*.007,c+X*.022,.148,0xFAD18C,sides=12)
    else:
        p.timber(c-X*.064,(.064,.106,.316),0xFFBE69,chamfer=.014)
    return p


def deck_gear(p):
    # A low forward chain locker, with the cathead in line with the fairlead.
    p.timber((3.789,1.414,-.007),(.887,.421,1.033),MOSS,chamfer=.142)
    p.timber((3.777,1.638,-.002),(.902,.062,1.062),VERDIGRIS,chamfer=.135)
    p.timber((3.721,1.681,-.161),(.615,.041,.573),WET,chamfer=.058)
    p.shaft((3.696,1.693,-.163),(3.696,1.793,-.163),.159,BRONZE,.112,sides=9)
    p.shaft((3.696,1.761,-.163),(3.696,1.913,-.163),.097,SLATE,sides=9)
    p.shaft((3.696,1.891,-.163),(3.696,1.939,-.163),.141,MOSS,sides=9)
    p.cord([(3.729,1.839,-.056),(4.121,1.748,-.06),
            (4.727,1.955,-.266),(4.95,2.005,-.261)],.032,COAL)
    for s in (-1,1):
        p.shaft((4.465,1.198,s*.366),(4.465,1.699,s*.366),.063,SLATE)
        p.timber((4.455,1.701,s*.366),(.282,.063,.123),MOSS,chamfer=.027)
    # A single stockless anchor, nestled on the port bow clear of the quay.
    u = V((.653,0,.757))
    w = Y.cross(u)
    socket = V((4.345,1.46,-1.043))
    p.shaft(socket+.072*w,socket-.248*w,.159,BRONZE,sides=11)
    p.shaft(socket+.084*w,socket+.09*w,.116,PITCH,sides=11)
    at = socket+w*.11
    p.hoop(at,u,Y,.082,.022,SLATE,9)
    p.shaft(at-.058*Y,at-.799*Y,.062,SLATE)
    p.shaft(at-.202*Y-u*.25,at-.202*Y+u*.25,.032,SLATE)
    for s in (-1,1):
        p.cord([at-Y*.762,at-Y*.73+s*.202*u,at-Y*.576+s*.291*u],.049,SLATE,6)
        p.shaft(at-Y*.623+s*.263*u,at-Y*.469+s*.308*u,.089,COAL,.011,5)

    # Rudder and propeller continue beneath the waterline, just inside the
    # stern mould. These dark faces show briefly in a trough.
    p.timber((-4.756,-.687,0),(.569,.634,.077),COAL,chamfer=.033)
    p.shaft((-4.532,-.789,0),(-3.566,-.824,0),.078,COPPER)
    for i in range(3):
        angle = i*tau/3
        r = Y*cos(angle)+Z*sin(angle)
        p.shaft((-4.411,-.789,0),V((-4.36,-.789,0))+r*.273,.026,BRONZE,.094,6)


def controls(p):
    # Exterior steering position. The two gate rods have independent heads
    # and link to distinct pipe runs below the port side coaming.
    hub = V(HELM)
    p.timber((.331,1.672,.911),(.291,.947,.429),MOSS,chamfer=.061)
    p.timber((.325,2.183,.911),(.307,.143,.483),VERDIGRIS,chamfer=.046)
    p.shaft(hub+X*.044,hub+X*.401,.052,SLATE)
    p.shaft(hub+X*.123,hub+X*.255,.091,BRONZE)
    # Compass repeater, with a dark rim and a fixed lubber line. Clear of
    # the helmsman's knuckles even when the wheel changes direction.
    dial = V((.274,2.327,.91))
    p.timber(dial+X*.039,(.114,.188,.257),MOSS,chamfer=.035)
    p.shaft(dial-X*.029,dial-X*.01,.092,BRONZE,sides=12)
    p.shaft(dial-X*.034,dial-X*.028,.078,COAL,sides=12)
    for i in range(7):
        a = (i-3)*.436
        radial = cos(a)*Y+sin(a)*Z
        p.shaft(dial+radial*.065-X*.035,dial+radial*.055-X*.035,.0035,CHALK,sides=4)
    p.spar(dial-X*.038,dial-X*.038+Y*.051-Z*.006,.007,.006,0xAF6D48)
    p.timber((.131,1.503,-.604),(.513,.604,.646),MOSS,chamfer=.059)
    p.timber((.084,1.829,-.604),(.606,.108,.715),VERDIGRIS,chamfer=.038)
    for i,point in enumerate(LEVERS.values()):
        x,y,z = point
        p.timber((x+.02,y-.043,z),(.189,.088,.164),COAL,chamfer=.018)
        p.shaft((x,y,z-.089),(x,y,z+.089),.055,BRONZE,sides=10)
        for sign in (-1,1):
            p.shaft((x,y,z+sign*.087),(x,y,z+sign*.097),.027,SLATE,sides=6)
        p.timber((x+.393,y-.054,z),(.136,.021,.12),MOSS,chamfer=.022)
        p.timber((x+.393,y-.042,z),(.112,.006,.062),OXIDE if i==0 else CELADON)
        for shift in (-.061,.061):
            p.shaft((x+.394,y-.06,z+shift*.731),(x+.394,y-.039,z+shift*.731),
                    .009,BRONZE,sides=6)
        p.cord([(x+.114,y-.039,z),(.304,y-.069,z),
                (.321,1.486,z),(.321,1.423,-1.219-i*.094),
                (1.846,1.423,-1.219-i*.094),(1.892,1.191,-1.219-i*.094)],
               .024,COPPER,6)
        p.shaft((.288,1.427,z),(.356,1.427,z),.067,SLATE)
    wheel = Piece("Helm",hub)
    wheel.hoop(hub,Y,Z,.290,.023,OAK,36,9)
    wheel.shaft(hub-X*.035,hub+X*.051,.073,BRONZE,sides=11)
    wheel.shaft(hub-X*.048,hub-X*.034,.041,PEEN)
    for i in range(6):
        q = Y*sin(tau*i/6)+Z*cos(tau*i/6)
        wheel.shaft(hub+q*.062,hub+q*.276,.017,BRONZE,.012,6)
        wheel.shaft(hub+q*.266,hub+q*.306,.026,COPPER,sides=7)
    result = [wheel]
    for key,v in LEVERS.items():
        lever = Piece(key,v)
        v = V(v)
        lever.shaft(v,v+Y*.423,.026,SLATE,.019)
        lever.shaft(v+Y*.387,v+Y*.462,.034,BRONZE)
        c = v+Y*.46
        lever.shaft(c-Z*.068,c+Z*.068,.034,OXIDE if key=="LeverWest" else CELADON)
        lever.shaft(c-Z*.073,c-Z*.067,.036,BRONZE)
        lever.shaft(c+Z*.067,c+Z*.073,.036,BRONZE)
        result.append(lever)
    return result


def gangway(p):
    # A removable timber stage with a low iron shoe. Stop the deep braces
    # short of the quay; the shoe alone overlaps the matching deck height.
    origin = V(HINGE)
    stage = Piece("Gangway",origin)
    p.shaft(origin-X*.594,origin+X*.594,.038,SLATE,sides=14)
    for sign in (-1,1):
        anchor=origin+X*(sign*.577)
        p.timber(anchor-Y*.011,(.058,.13,.162),MOSS,chamfer=.009)
        p.shaft(anchor+X*sign*.028,anchor+X*sign*.052,.043,0x695544,sides=10)
        p.shaft(anchor+X*sign*.051,anchor+X*sign*.059,.032,BRONZE,sides=6)
        p.timber(origin+X*sign*.311-Z*.094,(.093,.051,.228),SLATE,chamfer=.022)
        p.shaft(origin+X*(sign*.262),origin+X*(sign*.355),.049,MOSS,sides=13)
        for j in (.138,.195):
            q=origin+X*sign*.311-Z*j
            p.shaft(q+Y*.021,q+Y*.029,.011,BRONZE,sides=8)
    for s in (-1,1):
        x = HINGE[0] + s*.525
        stage.timber((x,1.218,3.054),(.078,.034,2.528),VERDIGRIS)
        stage.timber((x,1.240,3.054),(.073,.027,2.528),MOSS,chamfer=.01)
        stage.timber((x+s*.032,1.244,3.054),(.012,.028,2.51),0x627871)
        stage.timber((x,1.18,2.773),(.078,.089,1.96),MOSS)
        stage.shaft(origin+X*(s*.391),origin+X*(s*.549),.054,BRONZE,sides=14)
        for d in (.39,.515):
            stage.shaft(origin+X*(s*d),origin+X*(s*(d+.026)),.059,SLATE,sides=12)
        stage.timber((x-s*.061,1.245,1.892),(.094,.027,.192),VERDIGRIS,chamfer=.016)
        for z in (1.902,2.136,2.704,3.241,3.807,4.211):
            stage.shaft((x,1.252,z),(x,1.262,z),.015,BRONZE,sides=7)
        stage.timber((x,1.256,4.237),(.075,.014,.146),0x79634F,chamfer=.006)
        stage.shaft((x,1.261,4.251),(x,1.269,4.251),.013,SLATE,sides=7)
        stage.spar((x,1.129,1.889),(HINGE[0],1.129,3.661),.039,.048,MOSS)
    wear=Random(7343)
    for i in range(17):
        z = 1.817+(i+.5)*2.33/17
        c = (OAK,0x73523D,0x6D5745,0x866A4E,0x816145)[i%5]
        stage.timber((HINGE[0],1.226,z),(1.016,.041,.126),c,chamfer=.009)
        # Uneven foot traffic exposes the fibres in the centre of the step.
        x0=HINGE[0]
        stage.plane(((x0-.483,1.247,z-.062),(x0-.241,1.247,z-.053),
                     (x0+.485,1.247,z-.061)),c,Y,.78)
        for _ in range(wear.choice((1,1,2,2,3,3,4))):
            u=x0+wear.uniform(-.407,.142)
            f=wear.uniform(.067,.286)
            d=z+wear.uniform(-.041,.035)
            stage.plane(((u,1.248,d),(u+f*.39,1.248,d+.008),
                         (u+f,1.248,d+.004),(u+f*.18,1.248,d-.002)),c,Y,
                        wear.choice((.73,.83,1.13,1.17)))
        for sign in (-1,1):
            x=x0+sign*.412
            stage.shaft((x,1.246,z),(x,1.251,z),.011,0x544538,sides=7)
        if i in (2,6,10,14):
            stage.timber((HINGE[0],1.253,z),(.986,.018,.041),WET,chamfer=.011)
            stage.timber((HINGE[0],1.262,z+.012),(.968,.004,.009),0x886147)
            for sign in (-1,1):
                x=x0+sign*.412
                stage.shaft((x,1.261,z),(x,1.269,z),.014,0xAD8457,sides=8)
        if i in (1,4,12):
            stage.timber((HINGE[0],1.194,z),(1.067,.028,.067),SLATE)
    for dx in (-.358,.358):
        stage.timber((HINGE[0]+dx,1.16,2.799),(.048,.091,1.942),MOSS)
    stage.timber((HINGE[0],1.206,2.979),(1.024,.007,2.34),0x554237)
    stage.timber((HINGE[0],1.222,4.228),(1.07,.036,.184),0x80634A,chamfer=.012)
    for i in range(-3,4):
        x=HINGE[0]+i*.136
        stage.shaft((x,1.237,4.218),(x,1.248,4.218),.012,0x534940,sides=8)
    stage.timber((HINGE[0],1.239,4.296),(.978,.011,.019),0xA18862)
    stage.timber((HINGE[0],1.239,4.148),(.978,.009,.021),0x403735)
    stage.timber((HINGE[0],1.209,1.806),(1.002,.044,.076),SLATE)
    return stage


def pigment(name):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    tree = m.node_tree
    bsdf = tree.nodes.get("Principled BSDF")
    attr = tree.nodes.new("ShaderNodeVertexColor")
    attr.layer_name = "Baked"
    tree.links.new(attr.outputs["Color"],bsdf.inputs["Base Color"])
    bsdf.inputs["Roughness"].default_value = .84
    bsdf.inputs["Metallic"].default_value = .034
    if name=="SaltGlass":
        m.surface_render_method = "BLENDED"
        m.use_backface_culling = True
        bsdf.inputs["Alpha"].default_value = .38
        bsdf.inputs["Roughness"].default_value = .26
    if name=="Glow":
        bsdf.inputs["Emission Color"].default_value = (1.,.492,.157,1.)
        bsdf.inputs["Emission Strength"].default_value = .84
    return m


def marker(name, position, parent=None):
    obj = bpy.data.objects.new(name,None)
    bpy.context.scene.collection.objects.link(obj)
    obj.parent = parent
    obj.location = local(position)
    return obj


def build():
    hull = Piece("Launch")
    windows = Piece("CabinGlass")
    shell(hull)
    salt_and_rust(hull)
    stern_fittings(hull)
    sole(hull)
    benches(hull)
    gunwales(hull)
    cabin(hull,windows)
    roof(hull)
    emergency_raft(hull)
    mast(hull)
    pennant(hull)
    deck_gear(hull)
    movable = [gangway(hull), *controls(hull)]
    root = marker("SaltBoat",(0,0,0))
    paint = pigment("Harbour paint")
    for p in (hull,*movable):
        p.attach(root,paint)
    windows.attach(root,pigment("SaltGlass"))
    lamps = pigment("Glow")
    for k in LIGHTS:
        lenses(k).attach(root,lamps)
    for k,v in PINS.items():
        marker(k,v,root)


if __name__=="__main__":
    if not bpy.app.background:
        raise RuntimeError("Use Blender in background mode (-b) for this export.")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    build()
    OUTPUT.parent.mkdir(parents=True,exist_ok=True)
    bpy.ops.export_scene.gltf(filepath=str(OUTPUT),export_format="GLB",export_yup=True,
                              export_animations=False,export_texcoords=False,
                              export_vertex_color="MATERIAL")
    print(f"{OUTPUT} ({OUTPUT.stat().st_size:,} bytes)")
