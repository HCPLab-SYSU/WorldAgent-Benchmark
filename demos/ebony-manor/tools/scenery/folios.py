"""Three arched bays and a cast niche behind the music corner."""
from random import Random
from atelier import box, disk, export, frame, grid, wire, cos, sin, pi, finish, patch

gold, brass, ink, wood = "Parcel gilt", "Old brass", "Ebonised", "Rosewood"
rng=Random(1878)
leather = ["572635","244144","374555","603221","81333e","293126","7d542a","504458","38573c","874033"]
for color in leather:
    finish(color,color,.59)


def carving(x):
    for c,r,t,z in [(wood,.468,.095,.188),(brass,.434,.017,.24),(gold,.465,.009,.244),(ink,.499,.016,.246)]:
        def curve(a,r,z):
            return x+r*cos(a),2.895+r*sin(a),z
        rows=[]
        for i in range(29):
            a=pi*i/28
            rows.append([curve(a,r+dr,z+dz) for dr,dz in [(-t/2,.0),(-t/2,.034),(t/2,.034),(t/2,0)]])
        grid(c,rows,True,True,True)
    with frame((x,3.338,.254),tilt=90):
        disk(gold,0,0,0,.076,.04,12)
        disk("Peacock",0,.027,0,.052,.016,12)


def shelf(x,h):
    box(wood,x,h-.022,0,1.045,.044,.417)
    box(brass,x,h-.014,.211,1.049,.008,.01)
    start=-.464
    while start < .425:
        amount=rng.randint(1,5)
        w=rng.uniform(.043,.075)
        ht=rng.uniform(.231,.314)
        cover=rng.choice(leather)
        for _ in range(amount):
            if start+w > .478:
                return
            with frame((x+start+w*.5,h,rng.uniform(.073,.092))):
                box(cover,0,ht/2,-.026,w-.002,ht,.199)
                box("Laid paper",0,ht+.0004,-.026,w-.009,.001,.181)
                # Half-round gilt-lettered spine
                grid(cover,[[(cos(i*pi/6)*w*.49,y,.073+sin(i*pi/6)*.015) for i in range(7)]
                            for y in [0,ht]],False)
                for level in [.119,.174,.642,.839,.902]:
                    stripe=.003 if level!=.642 else .036
                    z=.089
                    y=ht*level
                    patch(gold if level!=.642 else ink,[(-w*.42,y,z),(w*.42,y,z),
                                                      (w*.42,y+stripe,z),(-w*.42,y+stripe,z)])
                for level in [.678,.717]:
                    patch(gold,[(-w*.29,ht*level,.09),(w*.29,ht*level,.09),
                             (w*.29,ht*level+.003,.09),(-w*.29,ht*level+.003,.09)])
            start+=w


def bay(x):
    box(ink,x,1.975,-.195,1.061,2.846,.049)
    box(wood,x,.466,.004,1.045,.763,.438)
    with frame((x,0,.237)):
        for s in [-1,1]:
            box(ink,.255*s,.455,0,.496,.644,.041,.006,.003)
            box(wood,.255*s,.455,.024,.432,.57,.038,.013,.009)
            box(wood,.255*s,.455,.049,.349,.474,.028,.012,.007)
            wire(brass,(s*.071,.481,.039),(s*.071,.481,.093),.017,8,end=.028)
            for u in [-1,1]:
                box(brass,.255*s+.193*u,.455,.046,.007,.514,.011)
                box(brass,.255*s,.455+.257*u,.046,.393,.007,.011)
    carving(x)
    for i in range(6):
        if x == 0 and i in (0,1,2):
            continue
        shelf(x,.888+.367*i)


if __name__ == "__main__":
    for x in [-1.089,0,1.089]:
        bay(x)
    for x in [-1.6335,-.5445,.5445,1.6335]:
        box(ink,x,1.716,0,.119,3.393,.475)
        for h,r,d in [(.875,.079,.056),(2.87,.067,.059),(3.422,.075,.047)]:
            disk(gold,x,h,.223,r,d,14)
        for i in range(-2,3):
            wire(wood,(x+.02*i,.903,.244),(x+.02*i,2.851,.244),.009,6)
        for h in [.666,3.119]:
            box(brass,x,h,.247,.039,.409,.023,.009,.005)
    for h,w,d,t,c in [(.054,3.412,.611,.108,ink),(.119,3.453,.633,.033,gold),
                       (.812,3.419,.614,.044,ink),(.854,3.454,.655,.051,wood),
                       (.884,3.428,.654,.011,gold),(3.419,3.45,.494,.069,ink),
                       (3.468,3.501,.556,.029,gold),(3.525,3.557,.612,.094,wood)]:
        box(c,0,h,0,w,t,d,.012,.003)
    export("folios")
