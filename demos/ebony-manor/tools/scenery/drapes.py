"""Pleated jacquard curtains, swagged pelmets and tassels for the gallery windows."""
from atelier import circ, disk, export, frame, grid, lathe, wire, cos, sin, tau, pi

gold, fringe = "Parcel gilt", "Old brass"


def curtain(sign, low, high):
    def fold(t,u,dz=0):
        pull=(1-abs((t-.361)/(.361 if t<.361 else .639))**1.37)
        w=.645-.384*pull
        center=1.052+.124*pull-.137*t
        a=u*4.5*tau+.24*sin(8*t)
        return (sign*(center+w*(u-.5)), low+t*(high-low)+.022*(1-t)*sin(a),
                .335+(.076-.046*pull)*sin(a)+.014*cos(2*a)+dz+.046*sin(t*tau))
    rows=[i/21 for i in range(22)]
    grid("Brocade",[[fold(t,i/42) for i in range(43)] for t in rows])
    for stripe in [.021,.066,.962]:
        grid(gold,[[fold(t,stripe+u,.006) for u in [0,.017]] for t in rows])
    grid(gold,[[fold(t,i/42,.004) for i in range(43)] for t in [.013,.019]])
    x,y,z=fold(.361,.5)
    for j in range(3):
        circ(fringe if j == 1 else gold,x,y+j*.019,.365,.158,.012,24,.564)
    for dx,drop in [(.052,.197),(.146,.259)]:
        x1=x-sign*dx
        wire(gold,(x,y,.456),(x1,y-drop,.465),.008)
        lathe(fringe,x1,y-drop-.156,.465,[(0,.048),(.031,.044),(.107,.019),(.126,.031),
                                              (.143,.029),(.156,.011)],10)
        disk(gold,x1,y-drop-.053,.465,.031,.019,12)


def pelmet():
    wire(fringe,(-1.423,5.498,.348),(1.423,5.498,.348),.032,12)
    for s in [-1,1]:
        wire(gold,(s*1.389,5.498,.348),(s*1.444,5.498,.348),.073,12,end=.022)
    def swag(u,v,z=0):
        x=(u-.5)*(2.403-.194*v)
        y=5.526-.204*v-(.091+.267*v)*sin(u*pi)
        depth=.442+.026*sin(v*3*tau)+.083*sin(u*pi)*v+.012*cos(6*pi*u)+z
        return (x,y,depth)
    grid("Brocade", [[swag(i/42,j/27) for i in range(43)] for j in range(28)])
    for t in [.07,.9,.975]:
        grid(gold,[[swag(i/42,t+u,.007) for i in range(43)] for u in [0,.025]])
    for i in range(57):
        x,y,z=swag(i/56,1)
        wire(fringe,(x,y,z),(x,y-(.093 if i%4==0 else .061),z),.009,4,.013)
    for s in [-1,1]:
        with frame((s*1.131,5.356,.465),tilt=90):
            disk(gold,0,0,0,.103,.034,14)
            disk("Peacock",0,.023,0,.075,.026,14)
            circ(gold,0,.04,0,.062,.006,18)


if __name__ == "__main__":
    for x,level in [(-3.55,3.88),(3.55,2.889)]:
        with frame((x,0,-6)):
            # Independent lower rail remains attached when the bridge is cut away.
            wire(fringe,(-1.374,level-.247,.34),(1.374,level-.247,.34),.025,12)
            for side in (-1,1):
                wire(gold,(side*1.351,level-.247,.34),(side*1.41,level-.247,.34),.05,12,.024)
                curtain(side,.062,level-.241)
                curtain(side,level+.074,5.501)
            pelmet()
    export("drapes")
