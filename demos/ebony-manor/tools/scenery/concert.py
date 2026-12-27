"""A Viennese salon grand with serpentine rim, full compass, open lid and score."""
from atelier import box, circ, disk, export, frame, grid, lathe, patch, wire, cos, sin, tau

gold, brass, ink = "Parcel gilt", "Old brass", "Ebonised"


def outline():
    # Viewed from above, start at bass end. Smooth the treble waist into the cheek.
    p = [(-.784,.42),(-.784,-1.208)]
    for b,c,d in [
            ((-.78,-1.48),(-.54,-1.56),(-.293,-1.55)),
            ((.14,-1.54),(.24,-1.28),(.302,-.973)),
            ((.42,-.402),(.78,-.636),(.784,-.04))]:
        a = p[-1]
        for j in range(1,15):
            t = j/14
            p.append(tuple((1-t)**3*a[i]+3*t*(1-t)**2*b[i]+3*t*t*(1-t)*c[i]+t**3*d[i] for i in range(2)))
    return p + [(.784,.42)]


def rim(mat, profile, closed=True):
    grid(mat, [[(x*scale,y,(z+.36)*scale-.36) for x,z in outline()] for y,scale in profile], closed, True, closed)


def marquetry():
    """Twin inlaid contours and a laurel-enclosed lyre on the book-matched lid."""
    for scale in [.925,.949]:
        grid(brass if scale<.94 else gold,
             [[(x*k,.051,(z+.36)*k-.36) for x,z in outline()] for k in [scale,scale+.005]],True,False)
    with frame((-.177,.052,-.562)):
        for s in [-1,1]:
            for i in range(18):
                a,b=i*.14,(i+1)*.14
                p=(s*.197*sin(a),0,.211*cos(a))
                q=(s*.197*sin(b),0,.211*cos(b))
                wire(brass,p,q,.0022,5)
                for direction in [-1,1]:
                    leaf=(q[0]+s*direction*.019*sin(a)+s*.013*cos(a),0,q[2]+direction*.016*cos(a)-.018*sin(a))
                    patch(gold,[(p[0]-.005,0,p[2]),p,leaf,q])
            for i in range(12):
                a,b=i/12,(i+1)/12
                def lyre(t):
                    return (s*(.041+.047*sin(1.08*t*3.14159)+.038*t**6),0,.097-.213*t)
                wire(gold,lyre(a),lyre(b),.006,6)
            disk(brass,s*.07,.003,-.114,.015,.006,10)
        for i in range(-3,4):
            wire(gold,(.015*i,0,.096),(.015*i,0,-.089),.0018,4)
        wire(gold,(-.062,0,.093),(.062,0,.093),.009,6)
        wire(gold,(-.084,0,-.087),(.084,0,-.087),.006,6)


def cabinet():
    rim(ink,[(.62,.972),(.64,1),(.713,1),(.73,.997)])
    rim("Rosewood",[(.73,.983),(.814,.983)])
    # Tall rim is hollow so the iron plate and soundboard remain visible.
    rim(ink,[(.703,1),(.949,1),(.961,.99),(.961,.939),(.95,.932),(.799,.932)],False)
    for h in [.736,.935]:
        rim(gold,[(h,1.002),(h+.006,1.002)],False)
    rim("Old brass",[(.812,.914),(.838,.914)])
    rim("Rosewood",[(.838,.886),(.843,.886)])
    for a,b,r in [
        ((-.68,.854,.283),(-.68,.854,-1.21),.036),
        ((-.28,.854,.283),(-.47,.854,-1.356),.032),
        ((.165,.854,.283),(-.062,.854,-1.33),.042),
        ((.448,.854,.283),(.24,.854,-.856),.035),
        ((-.64,.859,-1.138),(-.092,.859,-1.198),.021),
        ((-.66,.86,.304),(.655,.86,.304),.04)]:
        wire(gold,a,b,r,10)
    for i in range(88):
        x = -.631+i*.01437
        length = 1.629 - 1.25*(i/87)**1.37
        z = .287-length
        bass = i < 23
        x2 = x+.316*length/1.629 if bass else x-.104*length
        for j in range(1 if bass else 2):
            h = .89 if bass else .87
            wire("Copper" if bass else gold,(x+j*.006,h,.286),(x2+j*.006,h,z),.0027 if bass else .0014,4)
        disk("Sable",x,.897,.284,.006,.011,6)
    box(ink,0,.922,.388,1.56,.098,.105,.008,.004)
    for x in [-.78,.78]:
        box(ink,x,.797,.563,.061,.313,.354,.013,.006)
        box(gold,x,.812,.74,.044,.121,.004)
    # Prop and quarter-stick hinge line.
    with frame((-.789,.977,0), bank=25):
        with frame((.789,0,0)):
            rim(ink,[(0,.998),(.008,1.013),(.042,1.013),(.05,1.002)])
            marquetry()
            rim(gold,[(.015,1.014),(.021,1.014)],False)
            box(ink,0,.076,.27,1.61,.047,.315,.009,.005)
            box(gold,0,.078,.428,1.59,.008,.003)
    wire(ink,(.582,.85,.204),(.426,1.551,.204),.019,10)
    for z in [.209,-.595,-1.085]:
        wire(brass,(-.79,.973,z-.062),(-.79,.973,z+.062),.023,10)


def keyboard():
    box(ink,0,.657,.616,1.638,.097,.375,.018,.008)
    box(gold,0,.68,.804,1.592,.005,.003)
    box("Felt",0,.741,.477,1.459,.026,.082)
    for i in range(52):
        x = (i-25.5)*.02656
        box("Ivory",x,.727,.641,.0257,.041,.24,bevel=.001)
        if i%7 not in (1,4) and i < 51:
            box("Sable",x+.01328,.763,.584,.016,.039,.141,bevel=.002)
    for s in [-1,1]:
        box(ink,s*.719,.736,.609,.057,.066,.323,.006,.003)
    with frame((0,.819,.489),tilt=-17):
        box(ink,0,0,0,1.496,.19,.045,.009,.006)
        box(gold,0,.048,.024,1.48,.005,.005)
        for i in range(9):
            box(gold,(i-4)*.014,-.004,.024,.009,.011 if i%2 else .016,.002)
        box(ink,0,.263,0,.742,.39,.033,.022,.005)
        box("Rosewood",0,.073,.025,.795,.031,.085,.011,.003)
        for s in [-1,1]:
            with frame((.144*s,.268,.045), yaw=7*s):
                box("Laid paper",0,0,0,.292,.355,.009)
                box("Ivory",0,.002,.006,.288,.351,.004)
                for k in range(4):
                    y=.124-k*.08
                    for m in range(2):
                        for l in range(5):
                            h=y-m*.031-l*.004
                            box("Old brass",0,h,.0088,.246,.0012,.001)
                        for n in range(11):
                            x=-.107+n*.021
                            h=y-m*.031-.009+.009*cos(n+k*2.6+m+s)
                            box("Sable",x,h,.009,.006,.004,.001)
                            box("Sable",x+.0024,h+.006,.009,.0017,.012,.001)


def supports():
    for x,z in [(-.689,.504),(.689,.504),(-.358,-1.301)]:
        wire(brass,(x-.023,.041,z),(x+.023,.041,z),.041,12)
        lathe(ink,x,0,z,[(.059,.034),(.086,.055),(.119,.052),(.145,.042),(.424,.071),(.448,.086),
                         (.483,.071),(.511,.078),(.527,.097),(.568,.104),(.594,.089),(.641,.104)],16)
        for h,r in [(.1,.056),(.162,.048),(.424,.076),(.514,.089),(.579,.104)]:
            disk(gold,x,h,z,r,.013,16)
        for i in range(12):
            a=i*tau/12
            wire(brass,(x+.045*cos(a),.177,z+.045*sin(a)),(x+.068*cos(a),.413,z+.068*sin(a)),.0035,4)
        box(ink,x,.624,z,.24,.077,.229,.019,.009)
    for s in [-1,1]:
        wire(ink,(s*.095,.106,.519),(s*.119,.622,.519),.021,10)
        wire(gold,(s*.095,.133,.519),(s*.201,.622,.082),.009,8)
    for h in [.102,.586]:
        box(ink,0,h,.519,.294,.073,.119,.013,.005)
        box(gold,0,h+.013,.579,.276,.006,.004)
    for x in [-.062,0,.062]:
        wire(gold,(x,.102,.553),(x,.072,.742),.014,8)
        box(gold,x,.069,.743,.041,.023,.104,.019,.003)


def bench():
    with frame((.053,0,1.206),yaw=-6):
        for x in [-.324,.324]:
            for z in [-.134,.134]:
                lathe(ink,x,0,z,[(0,.028),(.047,.038),(.073,.023),(.29,.041),(.34,.055),(.404,.048)],12)
                for h,r in [(.059,.034),(.301,.051)]:
                    disk(gold,x,h,z,r,.012,12)
        box(ink,0,.393,0,.814,.088,.382,.041,.009)
        box(gold,0,.413,0,.818,.007,.385,.041)
        box("Cordovan",0,.449,0,.821,.077,.389,.043,.014)
        # Buckled hide over button tufts. Fine stitched seam around the foam pad.
        def cushion(x,z):
            return .487+.022*(1-cos(x*tau/.16)*cos(z*tau/.16))**.55 * (1-(x/.396)**8)*(1-(z/.18)**6)
        grid("Cordovan", [[(x,cushion(x,z),z) for x in [(i-30)*.0132 for i in range(61)]]
                          for z in [(j-14)*.012857 for j in range(29)]])
        for i in range(-4,5):
            for j in range(-1,2):
                if (i+j)%2==0:
                    disk("Felt",i*.08,.49,j*.08,.011,.009,8)


if __name__ == "__main__":
    cabinet()
    keyboard()
    supports()
    bench()
    export("concert")
