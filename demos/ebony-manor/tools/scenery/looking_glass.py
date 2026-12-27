"""Convex Regency looking glass above the reading chair."""
from atelier import circ, disk, export, frame, grid, lathe, wire, cos, sin, tau, finish

gold, brass, ink = "Parcel gilt", "Old brass", "Ebonised"
finish("Antique silver", "749199", .21, .73)


def acanthus():
    for side in (-1,1):
        for end in (-1,1):
            for i in range(16):
                def point(a):
                    return (.877*side*sin(a),.088,end*.953*cos(a))
                a=i*.067
                b=(i+1)*.067
                wire(brass,point(a),point(b),.015,6)
                if i%2==0:
                    for sense in (1,-1):
                        with frame(point(a),yaw=side*end*a*57.2957):
                            # A raised midrib catches rim light along each leaf.
                            grid(gold,[[(side*.147*t,.026*sin(2.9*t)-abs(u)*.012,
                                         end*sense*(.073*t+.047*u*sin(2.93*t)))
                                        for u in (-1,0,1)] for t in [.02,.32,.66,1]])
    for end in (-1,1):
        with frame((0,.118,.952*end)):
            for i in range(10):
                with frame(yaw=i*36):
                    grid(gold,[[(u*.048*sin(3*t),.087*sin(2.78*t)-.019*abs(u),.173*t)
                                 for u in [-1,0,1]] for t in [.02,.24,.62,.96]])
            disk("Peacock",0,.094,0,.069,.038,14)
            circ(gold,0,.119,0,.059,.009,20)


if __name__ == "__main__":
    with frame(tilt=90):
        lathe(ink,0,0,0,[(0,.77),(.031,.855),(.062,.855),(.091,.815),(.115,.746)],72,aspect=1.14)
        for r,h,thickness,c in [(.841,.082,.025,brass),(.806,.103,.013,gold),(.723,.119,.026,gold)]:
            circ(c,0,h,0,r,thickness,72,1.14)
        lathe("Antique silver",0,0,0,[(.116,.715),(.134,.579),(.146,.412),(.156,.21),(.161,.003)],72,True,1.14)
        for i in range(80):
            a=i*tau/80
            x=.767*cos(a)
            z=.874*sin(a)
            lathe(gold,x,.106,z,[(0,.017),(.016,.018),(.023,.006)],6)
        acanthus()
    export("pier_glass")
