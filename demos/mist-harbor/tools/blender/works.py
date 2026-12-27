"""Saltport lock works, centrifugal pump and split switch desk.

    blender -b --factory-startup --python-exit-code 1 --python tools/blender/works.py

The outer passage runs along X at Y=0. All equipment is authored in metres,
Y up, with pump and panel controls on the +Z face. The full stroke lowers
the leaf by 4.8 m, raising the linked counterweights by the same distance.
Each line starts 5.6 m long. Its top pivot stays fixed on the sheave axis.
"""

from math import cos, sin, pi, tau
from pathlib import Path
import sys

import bpy

HERE = Path(__file__).resolve().parent
OUTPUT = HERE.parents[1] / "public" / "models" / "works.glb"
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE))
from forge import Foundry, V, X, Y, Z, assembly, circle

# Oxide washes, iron castings, rubbed alloy, old insulation and wet masonry.
INK, PIT, COAL, HARD = 0x1D1D23, 0x232328, 0x303039, 0x37353A
FRAME, IRON, BLUE, TIN = 0x403D40, 0x4D4C4B, 0x535960, 0x797C7F
SEAM, BROWN, RUST, RED = 0x422F2B, 0x583D32, 0x754937, 0x874732
PAINT, PLATE, WORN = 0x334443, 0x465C59, 0x63736C
OIL, BRASS, GOLD = 0x564735, 0x8D7149, 0xBD9964
FIBRE, PUTTY, SCALE = 0x93846A, 0xB4A88C, 0xD1C4A1
MORTAR, STONE, SLATE = 0x56504C, 0x6F6860, 0x81796F

SPAN = 15.60
LIP = 3.20
AXIS = 8.80
DRUM = 9.19
RADIUS = .92
ROPES = (-.098, .098)


def transfer(mesh, centre, across, height, letter):
    """Broken strokes of faded stencils. No font files or flat image cards."""
    strokes = {
        "1": ((.1,.76,.54,1), (.54,1,.54,0), (0,0,1,0)),
        "2": ((0,1,1,1), (1,1,1,.59), (1,.59,0,.39), (0,.39,0,0), (0,0,1,0)),
        "3": ((0,1,1,1), (1,1,1,.54), (.25,.50,1,.50), (1,.46,1,0), (1,0,0,0)),
        "W": ((0,1,.23,0), (.23,0,.5,.61), (.5,.61,.77,0), (.77,0,1,1)),
        "E": ((0,1,1,1), (0,1,0,0), (0,0,1,0), (0,.5,.82,.5)),
    }
    for left, top, right, base in strokes[letter]:
        a = V(centre) + across * ((left - .5) * height * .63) + Y * ((top - .5) * height)
        b = V(centre) + across * ((right - .5) * height * .63) + Y * ((base - .5) * height)
        mesh.girder(a.lerp(b, .02), a.lerp(b, .968), height * .117, .003, PUTTY)


def handrail(m, p, q, count=3, height=1.05):
    a, b = V(p), V(q)
    for i in range(count):
        base = a.lerp(b, i / (count - 1))
        m.bar(base, base + Y * height, .026, FRAME)
        m.disc(base + Y * .036, Y, .067, .073, BROWN, 6)
    for h in (.48, height):
        m.bar(a + h * Y, b + h * Y, .022, IRON if h < 1 else BLUE)


def steps(m, p, across, length):
    for sign in (-1, 1):
        rail = V(p) + across * (.23 * sign)
        m.bar(rail, rail + length * Y, .021, BROWN)
    for i in range(int(length / .29)):
        rung = V(p) + Y * (.145 + i * .29)
        m.bar(rung - across * .25, rung + across * .25, .016, IRON, 6)


def bulkhead(m, s):
    # Recesses in the coping correspond to the leaf and counterweight wells.
    # A stepped rebate allows the ladders and draft gauge to sit clear of boats.
    for side in (-1, 1):
        x = 1.82 * side
        m.plate((x-side*.021,.57,9.791*s), (2.318,6.73,3.618), MORTAR)
        for i, (bottom, top) in enumerate(((-2.8,.059), (.067,.87), (.88,1.75),
                                          (1.76,2.54), (2.55,3.18), (3.19,3.91))):
            h = top - bottom
            near = 7.966 + m.rng.uniform(-.012,.014)
            m.plate((x-side*.019, (top+bottom)/2, s*near), (2.317,h,.136),
                    m.rng.choice([MORTAR,STONE,0x67615B,0x605C59]))
            m.plate((side*2.973,(top+bottom)/2,s*9.742),(.051,h,3.702),
                    m.rng.choice((MORTAR,0x625C53,0x5B5553,0x655C55)))
            if i:
                m.plate((side * m.rng.uniform(1.18,2.76), (top+bottom)/2, s*(near-.07)),
                        (.018,h,.013), FRAME)
        m.plate((x,4.056,s*(SPAN/2+1.9)), (2.36,.288,3.80), SLATE)
        m.plate((x,3.87,7.935*s), (2.36,.125,.146), MORTAR)
        m.plate((side*.71,1.13,8.26*s), (.253,6.10,.902), HARD)
        m.plate((side*.795,1.743,7.855*s), (.192,4.81,.106), SEAM)
        # Rust trails beneath fixings and the discontinuous black tide wash.
        for j in range(14):
            size = m.rng.uniform(.05,.37)
            start = m.rng.uniform(1.01,2.90) * side
            m.girder((start,3.90,7.878*s), (start + m.rng.uniform(-.03,.03),
                     3.90 - size*3,7.878*s), size * .27,.005, m.rng.choice((MORTAR,BROWN)),
                     Z, taper=.11)
        for level in (.18,1.94):
            m.flecks((x,level,7.875*s), X, -s*Y, 18, 2.01,.057, (PAINT,FRAME,STONE))
        # A drain channel and its iron cover run across the top landing.
        m.plate((side*2.477,4.203,10.025*s), (.22,.018,2.919), PIT)
        for j in range(16):
            m.plate((side*2.477,4.213,s*(8.62+j*.181)), (.224,.012,.059), IRON)
        if side > 0:
            # The service stairs on the headrace arrive here. Retain 1.3 m
            # of usable width even on the narrower, 12 m western opening.
            for a,b in ((8.277,9.074),(10.926,11.476)):
                handrail(m,(2.824,4.2,a*s),(2.824,4.2,b*s),2)
        else:
            handrail(m,(-2.824,4.2,8.35*s),(-2.824,4.2,10.994*s))
    for a, b in ((8.72,9.52), (10.74,11.60)):
        m.plate((0,.70,s*(a+b)/2), (1.28,7,b-a), MORTAR)
    # The inshore gauge reads through the full 2 m of permitted head.
    x = s * 1.741
    m.plate((x,1.883,7.858*s), (.455,3.761,.048), HARD)
    for i in range(1,37):
        height = i / 10
        width = .36 if i % 10 == 0 else .192 if i%5 == 0 else .09
        m.plate((x + s * (.18 - width/2),height,7.825*s),
                (width,.039 if i%5 == 0 else .017,.003), SCALE if i >= 9 else FIBRE)
    for i in range(1,4):
        transfer(m, (x - s*.072,i+.208,s*7.823), -s*X,.235,str(i))
    steps(m, (-s*1.718,-.14,s*7.831), X,5.31)
    for y in (.46,1.91,3.36,4.66):
        for q in (-1,1):
            m.bar((-s*1.718+q*.233,y,s*7.831),(-s*1.718+q*.233,y,s*8.075),.022,FRAME)
    # Rub marks are concentrated on the sacrificial timber, never the stone.
    x = -s * 2.45
    m.plate((x,1.583,7.855*s),(.34,4.42,.105), SEAM)
    m.flecks((x,1.794,7.801*s),Y,s*X,19,3.38,.071,(BROWN,RUST,FRAME))
    for y in (.663,2.733,3.588):
        m.plate((x,y,7.842*s), (.37,.072,.083),HARD)


def sluice(root):
    """Welded skin plate and unequal stiffeners, carried in the guide grooves."""
    with Foundry(root, "Sluice", tide=True) as m:
        # A full-width plate avoids a visible gap at the centre seal.
        m.plate((-.226,-.02,0),(.156,6.02,16.704),FRAME)
        for low, high in ((-.638,.837), (.852,1.771), (1.781,2.943)):
            for i in range(8):
                z = -6.825 + i * 1.95
                m.plate((-.202,(low+high)/2,z),(.229,high-low,1.938),
                        m.rng.choice((0x58413A,0x584338,0x4A3B39,0x463C38)))
        # Flanges stand away from the load side of the plate. Oily corrosion
        # is stronger at webs, welds and the shadow of the high-water ledge.
        for y in (-.329,1.048,2.481,2.95):
            m.plate((.143,y,0),(.585,.075,15.89), HARD)
            m.plate((.419,y,0),(.078,.197,15.894), IRON)
            m.flecks((.462,y,.02),Z,-Y,18,14.91,.046,(RUST,BROWN,BLUE))
        for i in range(9):
            z = (i-4)*1.938
            m.plate((.059,.963,z),(.375,3.961,.075), RUST if i in (2,7) else BROWN)
            m.plate((.246,1.19,z),(.057,3.41,.133), HARD)
            m.plate((-.339,.725,z),(.071,4.372,.087), SEAM)
            for side in (-1,1):
                for step in (.78,2.58):
                    m.stamp([(.04,step,z),(.371,step+.194,z),(.04,step+.194,z)],
                            Z*(side*.049),IRON)
        for i in range(8):
            z = (i-4)*1.938
            a, b = (1.143,2.391) if i % 4 in (0,3) else (2.391,1.143)
            m.girder((.122,a,z+.091),(.122,b,z+1.863),.094,.24,FRAME,X)
        for sign in (-1,1):
            for i in range(84):
                z = m.rng.uniform(-7.67,7.67)
                top = m.rng.choice((1.753,2.914,2.914))
                x = -.319 if sign == -1 else -.084
                m.girder((x,top,z),(x,top-m.rng.uniform(.054,1.42),z+.013),
                         m.rng.uniform(.013,.125),.005,m.rng.choice((SEAM,BROWN,RUST)),X,.135)
            for y in (.27,1.91,2.03):
                m.flecks((-.323 if sign < 0 else -.082,y,.1),Z,-sign*Y,19,14.31,
                         .091,(HARD,SEAM,PAINT,IRON))
            # A broken white datum at the travelling edge, visible at water level.
            for z in (-6.98,-4.326,-1.672,3.595,6.249):
                m.plate((sign*.456,2.966,z),(.014,.115,1.08), FIBRE)
                m.flecks((sign*.466,2.966,z),Z,-sign*Y,6,1.014,.031,(SEAM,RUST))
        m.plate((0,3.040,0),(.933,.11,16.70),BLUE)
        m.plate((-.405,2.939,0),(.102,.211,15.89), IRON)
        for s in (-1,1):
            z = (DRUM-RADIUS)*s
            m.plate((0,3.135,z),(.687,.13,.479),FRAME)
            m.plate((.005,-.035,s*8.163),(.822,6.09,.438), HARD)
            for x in ROPES:
                m.disc((x,3.17,z),Y,.053,.06,BROWN,6)


def lifting_gear(root, works, side, name):
    """Ropes run from the lift eyes, over the sheave, to a cast counterweight."""
    z = DRUM * side
    centre = V((0, AXIS, z))
    with Foundry(root, name, centre) as wheel:
        wheel.turn(centre, X, [(-.192,.761),(-.192,.923),(-.143,.923),(-.122,.895),
                               (.122,.895),(.148,.923),(.192,.923),(.192,.761)],
                   FRAME,32,loop=True)
        wheel.disc(centre,X,.264,.561,BROWN,12)
        for c, s in circle(8, .14):
            u = V((0,c,s))
            wheel.girder(centre + u*.22,centre+u*.852,.171,.103,IRON,X,.51)
        wheel.turn(centre,X,[(.205,.607),(.205,.743),(.281,.743),(.281,.607)],
                   BROWN,28,loop=True)
        for c, s in circle(32):
            u = V((0,c,s))
            wheel.girder(centre + X*.246 + u*.735,centre + X*.246 + u*.807,
                         .081,.10,IRON,X,.75)
    for x in ROPES:
        arc = [(x, AXIS+RADIUS*sin(pi*i/16), z+RADIUS*cos(pi*i/16)) for i in range(17)]
        works.line(arc,.025,PIT,6)
    # The bearing pin and brake housing remain fixed. The trusses flank the
    # grooves and enclose a clear stroke into the recess through the landing.
    works.disc(centre, X,.147,1.736,HARD,12)
    for sign in (-1,1):
        works.plate((sign*.62,AXIS-.04,z),(.289,.491,.644),SEAM)
        works.disc((sign*.805,AXIS,z), X,.235,.138,IRON,10)
        works.disc((sign*.892,AXIS,z), X,.113,.099,BLUE,6)
        for end in (-1,1):
            a = V((sign*.801,4.23,z+end*1.16))
            b = V((sign*.621,8.968,z+end*.208))
            works.girder(a,b,.242,.204,FRAME,X,.76)
            works.girder(a+X*(sign*.121),b+X*(sign*.098),.192,.049,IRON,X,.78)
            works.plate(a,(.61,.126,.447),HARD)
            for q in (-1,1):
                works.disc(a+V((sign*.231,.08,q*.152)),Y,.037,.059,IRON,6)
            works.plate(a+Y*.146,(.364,.285,.321),BROWN)
        for height, length in ((5.285,2.109),(7.332,1.151)):
            x = sign * (.81-(height-4.23)*.04)
            works.plate((x,height,z),(.203,.14,length),SEAM)
        works.girder((sign*.75,5.339,z-.931), (sign*.693,7.32,z+.531),
                     .132,.122,IRON,X)
        works.girder((sign*.693,7.32,z+.531), (sign*.645,8.669,z-.182),
                     .133,.113,FRAME,X)
        # Guide shoes slide on these T faces inside the ballast cutout.
        for n in (-1,1):
            works.plate((sign*.49,5.89,side*(DRUM+RADIUS+n*.313)),(.075,4.496,.076),BLUE)
    # Side-mounted reduction case and the hydraulic brake line.
    for h in (5.212,8.115):
        works.plate((0,h,z+side*1.436),(1.38,.102,.102),IRON)
        for sign in (-1,1):
            works.girder((sign*.478,h,z+side*1.459),(sign*.614,h,z+side*.246),
                         .089,.073,FRAME,X)
    works.plate((.901,7.98,z-.42),(.701,.664,.547),PAINT)
    works.disc((.728,8.01,z-.43),X,.268,.881,IRON)
    works.disc((1.213,8.014,z-.43),X,.19,.101,HARD)
    works.line([(1.117,7.818,z-.47), (1.117,7.56,z-.54), (1.108,7.187,z-.702),
                (1.108,5.48,z-.977),(1.144,5.21,z-.977),(1.477,4.98,z-.977),
                (1.48,4.206,z-.977)],.027,SEAM)
    works.plate((1.441,7.454,z+.017),(1.316,.123,2.177),FRAME)
    for dz in (-.91,.91):
        works.girder((.79,6.013,z+dz), (1.937,7.433,z+dz),.086,.103,FRAME)
    handrail(works,(2.023,7.512,z-1.02),(2.023,7.512,z+1.02))
    handrail(works,(.948,7.512,z+side*1.02),(2.024,7.512,z+side*1.02),2)
    steps(works,(2.059,4.206,z-side*.63), Z,4.18)
    # One pier has the motor starter bank. The opposite landing is open.
    if side < 0:
        works.plate((-1.73,4.988,z-.832),(.76,1.572,1.205),PAINT)
        for k in range(5):
            works.plate((-2.127,5.429-k*.083,z-.841),(.065,.036,.78),HARD)
        works.line([(-1.754,5.293,z-.24),(-1.754,5.293,z+.063),
                    (-1.749,5.05,z+.26),(-1.749,4.207,z+.273)],.045,IRON)
    else:
        works.plate((-1.942,4.362,z+.871),(.872,.324,1.251),FRAME)
        for i in range(4):
            works.plate((-2.323+i*.25,4.555,z+.871),(.069,.072,1.261),IRON)


def signal(m, glass, s):
    x, z = -s*1.337, s*7.984
    m.disc((x,4.244,z),Y,.138,.087,HARD,8)
    m.disc((x,4.939,z),Y,.048,1.519,FRAME,8)
    m.disc((x,5.737,z),Y,.151,.315,PIT,8)
    for face in (-1,1):
        glass.disc((x+face*.15,5.761,z),X,.096,.029,PUTTY,12)
        m.plate((x+face*.173,5.891,z),(.244,.018,.274),FRAME)


def gate():
    root = assembly("Gate")
    sluice(root)
    with Foundry(root,"Ballast") as mass:
        for s in (-1,1):
            z = s*(DRUM+RADIUS)
            mass.plate((0,LIP-.898,z),(.781,1.646,.687),HARD)
            for i in range(5):
                mass.plate((0,LIP-.31-i*.307,z),(.842,.277,.753),
                           BROWN if i < 4 else FRAME)
            mass.plate((0,LIP-.064,z),(.84,.128,.753),BLUE)
    for name, offset in (("LiftLines",-RADIUS),("ReturnLines",RADIUS)):
        with Foundry(root,name,(0,AXIS,0)) as cable:
            for s in (-1,1):
                for x in ROPES:
                    z = s*(DRUM+offset)
                    cable.bar((x,LIP,z),(x,AXIS,z),.025,COAL,6)
    with Foundry(root,"Abutments",tide=True) as banks, Foundry(root,"GateLights",lens=0xD7381E) as glass:
        for sign, gear in ((-1,"SheaveN"),(1,"SheaveS")):
            bulkhead(banks,sign)
            lifting_gear(root,banks,sign,gear)
            signal(banks,glass,sign)


def dial(m, centre, radius, angle):
    """A Bourdon gauge with a restricted sweep, overrun sector and ferrule."""
    p = V(centre)
    r = radius
    m.turn(p,Z,[(-.72*r,1.027*r),(-.124*r,1.089*r),(.038*r,1.089*r)],PIT,24)
    m.turn(p,Z,[(.037*r,1.103*r),(.116*r,1.046*r),(.107*r,.948*r),(.045*r,.927*r)],
           BRASS,24,loop=True)
    m.disc(p+Z*(r*.041),Z,r*.956,.012*r,PUTTY,24)
    ink = INK
    for i in range(25):
        t = pi * (1.213 - 1.427*i/24)
        u = V((cos(t),sin(t),.0))
        m.girder(p+r*(Z*.056+u*(.611 if i%4==0 else .744)),p+r*(Z*.056+u*.856),
                 (.034 if i%4==0 else .016)*r,.005*r,RED if i>=20 else ink)
    for i in range(5):
        t = pi * (1.213 - 1.427*i/4)
        u = V((cos(t),sin(t),0))
        m.disc(p+r*(u*.546+Z*.065),Z,.026*r,.009*r,ink,6)
    m.plate(p+r*(Z*.055-Y*.449),(.381*r,.044*r,.008*r),ink)
    m.plate(p+r*(Z*.055-Y*.551),(.213*r,.017*r,.008*r),ink)
    m.flecks(p+r*(Z*.058-Y*.63),X,Y,5,.807*r,.108*r,(FIBRE,OIL))
    needle = V((cos(angle),sin(angle),0))
    m.girder(p+r*(Z*.094-needle*.242),p+r*(Z*.094+needle*.830),.091*r,.015*r,ink,Z,.17)
    m.disc(p+Z*(r*.114),Z,r*.085,r*.037,BRASS,8)


def volute(m, centre):
    """Grow the scroll area towards the discharge instead of stacking tori."""
    profiles = []
    for i in range(36):
        t = i / 35
        u = V((cos(t*tau), sin(t*tau), 0))
        # u cross Z points against the tangent along this scroll.
        axis = centre + u * (.472 + t*.468)
        profiles.append([axis + u * (c * (.202+.127*t)) - Z * (s * (.254+.175*t))
                         for c,s in circle(12)])
    m.shell(profiles,PLATE)
    m.turn(centre,Z,[(-.372,.672),(-.08,.824),(.172,.785),(.394,.687),(.448,.613)],
           PAINT,24)
    m.turn(centre,Z,[(.383,.699),(.486,.704),(.502,.652),(.519,.497),(.593,.331),(.598,.199)],
           IRON,20)
    m.disc(centre+.669*Z,Z,.124,.354,TIN,16)
    for c,s in circle(10, .18):
        m.disc(centre + V((c*.617,s*.617,.521)),Z,.042,.079,SEAM,6)
    # Two isolated bearing blocks, flange, cork and lead-in edge to the shaft.
    for x in (-1.053,-.154):
        m.stamp([(x-.194,.249,-.664),(x+.193,.249,-.664),(x+.094,1.013,-.664),
                 (x-.081,1.013,-.664)],Z*.974,FRAME)
        m.plate((x,.274,-.161),(.453,.134,1.335), HARD)
    # The motor fills the back bay. The fan cover is separate from the feet.
    m.turn(centre,Z,[(-1.294,.458),(-1.187,.593),(-.494,.593),(-.399,.462)],HARD,20)
    for c, s in circle(19):
        spoke = V((c,s,0))
        m.girder(centre-Z*.931+spoke*.552,centre-Z*.931+spoke*.666,.04,.52,IRON)
    for i in range(-5,6):
        half = (.408**2-(i*.067)**2)**.5
        m.plate(centre+V((i*.067,0,-1.295)),(.033,2*half,.009),PIT)
    m.disc(centre-Z*1.31,Z,.127,.056,IRON,12)
    m.plate(centre+V((.575,.192,-.836)),(.307,.322,.403),PAINT)
    m.plate((.448,.102,-.882),(.293,.204,.268),HARD)
    for dx in (-.051,.051):
        m.disc((.451+dx,.216,-.884),Y,.044,.068,OIL,6)
        m.line([centre+V((.583+dx,.191,-.826)),(.371+dx,1.565,-.868),
                (.44+dx,.683,-.804),(.451+dx,.231,-.884)],.029,INK)


def discharge(m):
    # The scroll discharges vertically through this short riser and both
    # mitred elbows return through the plinth to the outfall below the room.
    run = [(.397,1.23,0),(.397,2.371,0),(.352,2.602,0),(.225,2.744,0),
           (.031,2.816,0),(-1.255,2.816,0),(-1.443,2.742,0),
           (-1.576,2.581,0),(-1.611,2.404,0),(-1.611,.189,0)]
    m.line(run,.255,PAINT,14)
    m.turn((.397,1.393,0),Y,[(0,.346),(.408,.255),(.571,.255)],PLATE)
    for x, y in ((.397,2.015),(-1.611,.484),(-1.611,2.107)):
        m.disc((x,y,0),Y,.324,.111,SEAM,14)
        m.disc((x,y+.073,0),Y,.314,.038,IRON,14)
        for c,s in circle(6):
            m.disc((x+c*.285,y+.098,s*.285),Y,.024,.032,BLUE,6)
    for x in (-.965,-.119):
        m.disc((x,2.816,0),X,.342,.117,FRAME,14)
        m.disc((x-.083,2.816,0),X,.306,.034,BROWN,14)
    m.line([(-.151,2.849,-.114),(-.151,3.117,-.114),(-.243,3.2,-.114),
            (-1.475,3.2,-.114),(-1.567,3.124,-.114),(-1.571,2.538,-.114)],.027,BRASS,7)
    for x in (-.76,-1.147):
        m.bar((x,3.024,-.114),(x,3.222,-.114),.026,FRAME)
    # Old parallel paint scuffs curve around the turn of the main pipe.
    for x,y,r in ((-1.611,1.33,.256),(.396,2.31,.256)):
        m.flecks((x,y,r),Y,-X,14, .991 if x<0 else .294,.047,(WORN,FRAME,BROWN))
    # Sun-bleached paint and dried condensate on the upper facets.
    for i in range(35):
        x = m.rng.uniform(-1.246,-.192)
        t = m.rng.uniform(.17,1.31)
        r = .2552
        m.girder((x,2.816+r*cos(t),r*sin(t)),(x+m.rng.uniform(.015,.166),2.816+r*cos(t),r*sin(t)),
                 m.rng.uniform(.008,.038),.005,m.rng.choice((WORN,PLATE,IRON,BROWN)),
                 V((0,cos(t),sin(t))),.214)


def flywheel(root, centre):
    """Split cast wheel with a machined belt land, curved spokes and key."""
    with Foundry(root, "Flywheel", centre) as m:
        m.turn(centre,Z,[(-.109,.784),(-.101,.872),(.102,.872),(.114,.846),
                         (.099,.763),(.028,.737),(-.066,.744)],FRAME,32,loop=True)
        m.turn(centre,Z,[(-.055,.868),(-.049,.878),(.061,.878),(.067,.868)],BLUE,32,loop=True)
        for c,s in circle(6):
            radial = V((c,s,0))
            cross = Z.cross(radial)
            a = centre+radial*.157
            b = centre+radial*.456+cross*.026
            c = centre+radial*.774+cross*.133
            m.girder(a,b,.109,.148,PAINT,Z,.742)
            m.girder(b-radial*.022,c,.081,.117,PAINT,Z,.936)
            m.girder(c-radial*.109-cross*.028,c,.084,.119,PAINT,Z,1.803)
        m.turn(centre,Z,[(-.132,.182),(.068,.182),(.14,.131),(.196,.111)],FRAME,16)
        m.disc(centre+Z*.217,Z,.084,.058,IRON,8)
        m.plate(centre+V((0,.083,.232)),(.049,.036,.054),BRASS)
        for sign in (-1,1):
            m.plate(centre+V((sign*.716,0,0)),(.106,.271,.177),IRON)
            m.disc(centre+V((sign*.718,0,.093)),Z,.047,.051,BROWN,6)
        for i in range(4):
            angle = .737 + .037*i
            direction = V((cos(angle),sin(angle),0))
            m.girder(centre+direction*.772+Z*.116,centre+direction*.841+Z*.116,.027,.002,FIBRE)


def intake(root, m):
    """A vertical suction basket with removable screen and upper pressure tap."""
    x = 1.225
    m.line([(-.361,.946,-.114),(.84,.946,-.114),(1.061,.89,-.114),
            (1.201,.746,-.114),(x,.595,-.114),(x,.196,-.114)],.284,PLATE,14)
    m.disc((.614,.946,-.114),X,.361,.134,BROWN,14)
    m.turn((x,0,.136),Y,[(.156,.52),(.528,.508),(.62,.579),
                         (1.763,.579),(1.849,.494),(1.987,.323)],PAINT,16)
    m.disc((x,1.756,.136),Y,.625,.115,FRAME,16)
    m.disc((x,1.841,.136),Y,.599,.058,IRON,16)
    for c,s in circle(8,.147):
        m.disc((x+c*.554,1.889,.136+s*.554),Y,.034,.056,BROWN,6)
    m.line([(x,1.966,.182),(x,2.194,.182),(x,2.264,.27),(x,2.264,.393)],.042,BRASS)
    dial(m,(x,2.264,.453),.205,1.26)
    # The clean screen is a dark, recessed opening with physical cross wires.
    m.plate((x,1.073,.691),(1.018,1.102,.431),HARD)
    m.plate((x,1.073,.907),(.871,.923,.034),INK)
    for i in range(17):
        m.plate((x+(i-8)*.049,1.073,.931),(.011,.902,.021),IRON)
    for i in range(10):
        m.plate((x,.679+i*.085,.943),(.88,.014,.022),IRON)
    for q in (-1,1):
        m.plate((x+.477*q,1.073,.93),(.061,1.109,.103),PLATE)
        m.plate((x,1.073+.511*q,.93),(.917,.078,.108),FRAME)
        for j in (-1,1):
            m.disc((x+.476*q,1.073+.498*j,.993),Z,.033,.045,BROWN,6)
    m.bar((x-.32,1.52,.962),(x-.32,1.52,1.072),.024,IRON)
    m.bar((x+.32,1.52,.962),(x+.32,1.52,1.072),.024,IRON)
    m.bar((x-.32,1.52,1.072),(x+.32,1.52,1.072),.021,TIN)
    with Foundry(root,"ScreenDirt") as mud:
        # Long strips of weed drape over the grille. Silt backs up at the
        # foot of the basket and adheres to its lower corners.
        for i in range(22):
            u = x+mud.rng.uniform(-.391,.371)
            v = .667+mud.rng.uniform(-.009,.113)+.162*(u-x+.1)**2
            d = mud.rng.uniform(.946,.977)
            mud.stamp([(u-.052,.613,d),(u+.047,.614,d),
                       (u+.031,v,d),(u-.036,v+.012,d)],Z*.009,
                      mud.rng.choice((0x3B2D27,0x453425,0x372C28)))
        for u, v in ((x-.273,1.021),(x+.138,.821),(x+.274,1.166),(x-.024,1.257)):
            for i in range(6):
                a = V((u+mud.rng.uniform(-.156,.116),v+mud.rng.uniform(-.037,.134),.978))
                b = a+V((mud.rng.uniform(-.12,.032),-.049,.022))
                c = b+V((mud.rng.uniform(.011,.132),-mud.rng.uniform(.09,.21),-.039))
                col = mud.rng.choice((0x383126,0x53442B,0x544E2C,0x383927))
                mud.girder(a,b,.027,.007,col,Z,.77)
                mud.girder(b,c,.021,.007,col,Z,.11)
    with Foundry(root,"ServiceTag",(x+.183,1.52,1.072)) as tag:
        tag.line([(x+.158,1.513,1.035),(x+.196,1.553,1.081),
                  (x+.198,1.512,1.104),(x+.179,1.401,1.115)],.006,OIL,5)
        tag.stamp([(x+.087,1.165,1.117),(x+.248,1.139,1.117),
                   (x+.285,1.38,1.117),(x+.252,1.416,1.117),
                   (x+.149,1.43,1.117),(x+.121,1.403,1.117)], Z*.004, PUTTY)
        tag.disc((x+.184,1.401,1.122),Z,.011,.004,FRAME,8)
        for j in range(5):
            a = V((x+.147-.004*j,1.367-.033*j,1.122))
            tag.girder(a,a+V((tag.rng.uniform(.061,.119),-.014,0)),
                       .021 if j==0 else .007,.002,RED if j==0 else INK)
        tag.girder((x+.163,1.176,1.123),(x+.201,1.164,1.123),.006,.002,RUST)
        tag.girder((x+.194,1.162,1.123),(x+.213,1.191,1.123),.006,.002,RUST)
    # Lamp and starter cut-out mounted on the dry side of the casing.
    m.plate((1.73,1.835,.681),(.244,.319,.226),PAINT)
    m.disc((1.73,1.872,.811),Z,.068,.055,INK)
    m.line([(1.73,1.729,.674),(1.73,1.273,.673),(1.751,.646,.684),
            (1.772,.311,.436)],.022,PIT)
    with Foundry(root,"RunLamp",lens=0x98CB98) as light:
        light.disc((1.73,1.872,.851),Z,.047,.027,FIBRE)


def pump():
    root = assembly("Pump")
    centre = V((-.543,1.393,0))
    with Foundry(root,"Casing") as m:
        # Independent machinery beds are grouted into the pump-room floor.
        for x in (-1.053,-.154):
            m.plate((x,.075,-.132),(.537,.15,2.393),MORTAR)
            m.plate((x,.179,-.162),(.409,.071,2.211),IRON)
            for z in (-1.114,.801):
                m.disc((x,.239,z),Y,.058,.062,SEAM,6)
                m.disc((x,.27,z),Y,.031,.037,BLUE,6)
            m.plate((x,.511,-.989),(.081,.629,.33),FRAME)
            m.flecks((x,.093,1.066),X,Y,9,.397,.025,(FRAME,STONE))
        m.disc((1.225,.092,.136),Y,.656,.184,MORTAR,12)
        m.disc((1.225,.181,.136),Y,.576,.073,FRAME,12)
        m.disc((-1.611,.135,0),Y,.329,.27,FRAME,14)
        m.disc((-1.611,.055,0),Y,.337,.11,MORTAR,14)
        m.plate((-.594,.31,-1.012),(1.123,.216,.317),HARD)
        volute(m,centre)
        discharge(m)
        intake(root,m)
    flywheel(root, centre+Z*.926)


def winding_handle(root, desk):
    """Valve stem, right-angle gear case and dished five-spoke handwheel."""
    centre = V((0,1.08,.44))
    desk.plate((0,.033,-.073),(.436,.066,.472),HARD)
    desk.turn((0,0,-.073),Y,[(.06,.178),(.116,.178),(.139,.126),(.69,.126),
                             (.73,.194),(.84,.194),(.91,.167)],PAINT,16)
    for y in (.16,.701):
        desk.disc((0,y,-.073),Y,.188,.038,FRAME,16)
    desk.turn((0,1.08,-.073),Z,[(-.182,.176),(-.119,.265),(.11,.265),(.172,.207),
                                 (.24,.186),(.33,.107)],PLATE,20)
    desk.disc((0,1.08,.151),Z,.198,.066,FRAME,16)
    desk.disc((0,1.08,.287),Z,.058,.24,OIL,10)
    desk.disc((0,1.08,.266),Z,.089,.035,BRASS,12)
    # Two supply lines feed the hydraulic pilot below the hand-operated valve.
    for sign in (-1,1):
        desk.line([(sign*.141,.237,-.073),(sign*.258,.267,-.073),
                   (sign*.326,.351,-.073),(sign*.326,1.138,-.073),
                   (sign*.298,1.213,-.073),(sign*.19,1.251,-.073)],.022,OIL,8)
        for h in (.404,1.116):
            desk.disc((sign*.326,h,-.073),Y,.033,.053,BRASS,6)
    for c,s in circle(6):
        desk.disc((.157*c,1.08+.157*s,.192), Z,.024,.037,IRON,6)
    with Foundry(root,"Handwheel",centre) as wheel:
        # Continuous cast rim. Narrow exposed metal shows through only where
        # the operator's gloves have polished the oxide on the outer radius.
        wheel.turn(centre,Z,[(-.021,.305),(-.029,.338),(-.016,.355),
                             (.016,.355),(.029,.332),(.021,.305)],
                   0x69372D,32,loop=True)
        for c,s in circle(5,.174):
            u = V((c,s,0))
            v = Z.cross(u)
            a, b, d = centre+.056*u-.052*Z, centre+.159*u-.011*v-.021*Z, centre+.317*u
            wheel.girder(a,b,.044,.041,SEAM,Z,.684)
            wheel.girder(b-u*.011,d,.03,.035,BROWN,Z,.921)
            wheel.girder(d-.041*u,d,.03,.031,BROWN,Z,1.55)
        wheel.turn(centre,Z,[(-.113,.059),(-.063,.077),(-.019,.077),(.013,.058)],IRON,16)
        wheel.disc(centre+.029*Z, Z,.041,.036,BRASS,6)
        wheel.disc(centre+.051*Z, Z,.024,.018,HARD,10)
        for theta in (.894,1.08,1.269,2.155,3.952,4.146,5.124):
            arc = [centre+V((.331*cos(t),.331*sin(t),.0299)) for t in (theta-.037,theta+.052)]
            wheel.girder(*arc,.008,.001,IRON,Z,.31)
        wheel.disc(centre+V((.322,0,.061)),Z,.019,.108,BRASS,10)
        wheel.turn(centre+X*.322,Z,[(.047,.025),(.071,.034),(.123,.031),(.138,.018)],PIT,12)


def breaker(root, desk, s):
    x = .902 * s
    # The sloping shoulder carries the pressure tap. Each side is an
    # independent casting with its own gland, knife switch and starter lamp.
    outline = [(.553,-.423),(.553,.189),(.938,.272),(1.031,.269),
               (1.564,.117),(1.586,-.413)]
    desk.stamp([(x-.466,y,z) for y,z in outline],X*.932, PAINT)
    desk.plate((x,1.588,-.152),(.962,.049,.587),PLATE)
    desk.plate((x,1.298,.117),(.819,.479,.165),PLATE)
    desk.plate((x,1.291,.207),(.786,.449,.023),0x404D4C)
    dial(desk,(x-.129*s,1.286,.299),.187,2.14 if s<0 else 1.12)
    pilot = V((x+.212*s,1.385,.245))
    desk.disc(pilot,Z,.076,.077,PIT,12)
    desk.disc(pilot+.039*Z,Z,.061,.026,OIL,12)
    with Foundry(root,"WestPilot" if s<0 else "EastPilot",lens=0xC09D63) as lamp:
        lamp.turn(pilot,Z,[(.049,.044),(.071,.044),(.083,.032)],GOLD,12)
    desk.plate((x+.212*s,1.194,.234),(.204,.131,.05),PIT)
    transfer(desk,(x+.212*s,1.194,.262),X,.086,"W" if s<0 else "E")
    desk.plate((x,.843,.223),(.789,.328,.121),HARD)
    desk.plate((x,.843,.289),(.746,.301,.021),FRAME)
    # Two ceramic fuse barrels and the shared handle on a twin-pole switch.
    for dx in (.103,.229):
        u = x+s*dx
        desk.disc((u,.813,.331),Z,.043,.094,FIBRE,10)
        desk.disc((u,.813,.386),Z,.038,.028,PIT,8)
        desk.plate((u,.936,.305),(.085,.023,.009),FIBRE)
    pivot = V((x-.162*s,.824,.333))
    with Foundry(root,"WestSwitch" if s<0 else "EastSwitch",pivot) as lever:
        for q in (-1,1):
            u = pivot.x + q*.059
            desk.plate((u,.821,.307),(.041,.211,.022),INK)
            desk.disc((u,.824,.328),X,.033,.054,BRASS,8)
            lever.girder((u,.824,.333),(u,.753,.484),.018,.024,IRON,X)
        lever.disc((pivot.x,.753,.485),X,.029,.212,BROWN,10)
        lever.disc((pivot.x,.753,.485),X,.031,.116,SEAM,10)
        for q in (-1,1):
            lever.disc((pivot.x+q*.11,.753,.485),X,.019,.013,BRASS,8)
    for y in (.726,.955):
        for q in (-1,1):
            desk.disc((x+q*.346,y,.302),Z,.012,.013,OIL,6)
    desk.flecks((x,1.603,.143),X,Y,12,.795,.007,(TIN,WORN,BLUE))
    desk.flecks((x,1.007,.285),X,Y,19,.703,.011,(BLUE,WORN,SEAM))
    for edge in (-.389,.389):
        desk.flecks((x+edge,1.257,.221),Y,-X,8,.28,.011,(WORN,IRON))
    # Stamped access seam on the outside, with the fuse chart worn away.
    face = x+s*.468
    desk.plate((face,1.067,-.146),(.014,.754,.387),FRAME)
    desk.plate((face+s*.009,1.067,-.146),(.011,.714,.353),PLATE)
    for h in (1.192,1.241,1.29):
        desk.plate((face+s*.021,h,-.146),(.027,.019,.229),HARD)
    desk.plate((face+s*.02,.909,-.146),(.02,.123,.188),OIL)
    desk.flecks((face+s*.032,.909,-.146),Z,-s*Y,8,.138,.028,(FIBRE,SEAM))
    # Spare conduit and rain lip visible from the service aisle behind.
    desk.plate((x,1.087,-.432),(.812,.831,.043),BLUE)
    for i in range(6):
        desk.plate((x,1.33-i*.048,-.471),(.551,.022,.046),HARD)
    for dx in (-.139,.139):
        u=x+dx
        desk.bar((u,.891,-.419),(u,.891,-.523),.048,SEAM,8)
        desk.line([(u,.89,-.482),(u,.833,-.533),(u,.313,-.513),
                   (u,.216,-.439),(u,.071,-.388)],.024,PIT)
    # Returned angle sections carry the panel independently of the valve.
    for dx in (-.318,.318):
        u = x + dx
        desk.girder((u,.065,-.314),(u,.682,-.268),.083,.11,PAINT)
        desk.girder((u,.065,.226),(u,.678,.098),.083,.093,PAINT)
        desk.girder((u,.261,-.287),(u,.535,.118),.048,.042,HARD,X)
    desk.plate((x,.049,-.031),(.977,.098,.813),IRON)
    desk.plate((x,.572,-.102),(1.002,.071,.699),FRAME)
    for dx in (-.383,.383):
        desk.disc((x+dx,.108,.263),Y,.029,.027,SEAM,6)
    desk.disc((x,.414,-.046),Y,.071,.326,SEAM)
    desk.line([(x,.437,-.046),(x,.221,-.046),(x+s*.118,.108,-.046)],.029,PIT)


def console():
    root = assembly("Console")
    with Foundry(root,"BreakerBank") as desk:
        desk.plate((0,.567,-.226),(2.795,.105,.198),COAL)
        desk.plate((0,1.469,-.34),(1.409,.143,.127),HARD)
        # Stamped equalizer symbol, flanked by the two circuit enclosures.
        desk.plate((0,1.477,-.251),(.517,.112,.063),OIL)
        desk.plate((0,1.476,-.217),(.009,.074,.004),FIBRE)
        for sign in (-1,1):
            desk.plate((.11*sign,1.476,-.217),(.131,.009,.004),FIBRE)
            for q in (-1,1):
                desk.girder((.046*sign,1.476,-.217),(.092*sign,1.476+q*.027,-.217),
                            .008,.004,FIBRE)
            desk.disc((.23*sign,1.477,-.214),Z,.012,.021,FRAME,6)
        for s in (-1,1):
            breaker(root,desk,s)
            desk.line([(s*.782,.251,-.219),(s*.584,.251,-.219),
                       (s*.305,.497,-.219),(s*.171,.497,-.219),
                       (s*.062,.598,-.169)],.023,OIL)
        winding_handle(root, desk)


def build():
    if not bpy.app.background:
        raise RuntimeError("Use Blender --background in a new process.")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    gate()
    pump()
    console()
    OUTPUT.parent.mkdir(exist_ok=True, parents=True)
    status = bpy.ops.export_scene.gltf(filepath=str(OUTPUT),export_format="GLB",export_yup=True,
                                       export_materials="EXPORT",export_animations=False,
                                       export_texcoords=False)
    if "FINISHED" not in status:
        raise RuntimeError(f"Blender failed to export {OUTPUT}")
    print(f"Wrote {OUTPUT.name}, {OUTPUT.stat().st_size:,} bytes")


if __name__ == "__main__":
    build()
