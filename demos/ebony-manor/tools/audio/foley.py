"""Render the mansion, winter air, interface and contact sounds."""
import numpy as np
from studio import TAU, RATE, axis, drift, join_ends, noise, put, room, save

rng = np.random.default_rng(19251211)
uniform = rng.uniform


def knock(duration, modes, decay, edge, band=(640, 4800)):
    t = axis(duration)
    pulse = edge*noise(rng, t, *band)*np.exp(-t*132)
    for frequency, gain in modes:
        pulse += gain*np.sin(TAU*frequency*t)*np.exp(-t/decay)
    return pulse*(1-np.exp(-t*1900))*np.clip((duration-t)*90, 0, 1)


def wind():
    t = axis(33.7)
    swell = .78 + .32*drift(rng,t,2.7) + .18*drift(rng,t,.77)
    low = noise(rng, t, 55, 195)*swell

    def channel():
        bursts = np.maximum(0, swell+.22*drift(rng,t,.4))
        x = .82*low + .43*bursts*noise(rng,t,110,460)
        x += .24*bursts**2*noise(rng,t,480,1590)
        x += .08*bursts**3*noise(rng,t,1470,5800)
        return x

    save("wind", join_ends(np.column_stack([channel(),channel()]), 2.1))
    # Dry snow grains in the draught against the sash.
    t = axis(20.9)
    gust = .72 + .36*drift(rng,t,1.4) + .17*drift(rng,t,.2)
    x = .3*noise(rng,t,1050,4300) + noise(rng,t,400,1170)
    for _ in range(1690):
        u = axis(.028)
        hit = np.exp(-u*290)*noise(rng, u, 1500, uniform(3100,8000))
        put(x, uniform(.1,20.8), uniform(.7,5.8)*hit)
    save("snow", join_ends(x*gust**2, 1.1))


def hearth():
    t = axis(26.1)
    flame = .8+.24*drift(rng,t,.8)+.12*drift(rng,t,.043)
    x = (noise(rng,t,46,144) + .38*noise(rng,t,320,1070) + .13*noise(rng,t,1800,6700))*flame
    for _ in range(141):
        start = uniform(0,25.8)
        intensity = uniform(.2, 1)**2
        for _ in range(rng.integers(1,7)):
            wet = uniform(.2,1)
            hit = knock(.068, [(uniform(200,900),.75), (uniform(1350,3800),.52)],
                        uniform(.002,.012), .94)
            put(x, start+uniform(0,.15), (2 + 9*intensity)*wet*hit)
    save("fire", join_ends(x, 1.35), target=.09)


def machine():
    t = axis(15.4)
    cycle = TAU*np.cumsum(24.8 + .19*drift(rng,t,.42) + .04*drift(rng,t,.03))/RATE
    x = .45*np.sin(2*cycle) + .6*np.sin(4*cycle) + .26*np.sin(6*cycle)
    x += .16*np.sin(11*cycle)*(1+.25*drift(rng,t,.67))
    x += noise(rng,t,110,550)*(.17 + .11*np.cos(cycle))
    x += noise(rng,t,720,3150)*(.06 + .034*np.cos(2*cycle))
    save("motor", join_ends(x,1.3))
    x = np.zeros_like(axis(1.2))
    for pos, gain in [(.019,1),(.053,.68),(.182,.36)]:
        put(x, pos, gain*knock(.25, [(94,.64),(306,.47),(791,.28)],.025,.25))
    u = axis(.83)
    put(x,.035,.17*np.sin(TAU*(128*u - 56*u*u))*np.exp(-u*5))
    save("relay",room(x,rng))
    # The escapement is in real time. Each tooth has a second, lighter tap.
    x = np.zeros_like(axis(8.0))
    for i in range(8):
        f = (940 if i%2 else 717)*uniform(.994,1.006)
        put(x,i+.054,knock(.17, [(f,.64),(f*2.28,.31),(206,.44)],.013,.53))
        put(x,i+.088,knock(.2, [(368,.39),(f*.82,.21)],.018,.11))
    save("clock", room(x,rng,.53,.25))


def feet():
    floors = {
        "oak": ([(101,.86),(188,.54),(351,.32),(603,.15)],.039,.35,.047),
        "rug": ([(89,.55),(157,.28),(275,.082)],.026,.065,.048),
        "stone": ([(171,.51),(398,.39),(737,.25),(1760,.12)],.021,.52,.064),
        "drift": ([(111,.53),(215,.2)],.029,.072,.16),
    }
    for floor, (modes, decay, edge, friction) in floors.items():
        for i in range(4):
            x = np.zeros_like(axis(.76))
            for at, strength in [(.018,1), (uniform(.082,.136),uniform(.43,.71))]:
                impact = knock(.29, [(f*uniform(.93,1.06),v) for f,v in modes], decay, edge)
                put(x,at,strength*impact)
            t = axis(.226)
            scuff = noise(rng,t,280,1460)+.36*noise(rng,t,800,4820)
            scuff *= (1+.61*drift(rng,t,.016))*np.sin(t/.226*np.pi)**2
            put(x,.028,friction*scuff)
            if floor == "drift":
                for _ in range(91):
                    grain = knock(.024,[(uniform(1100,5200),.09)],.004,.13)
                    put(x,uniform(.031,.204), grain)
            save(f"{floor}{i}",room(x,rng,wet=.055 if floor=="drift" else .25), target=.089)


def interface():
    t = axis(.65)
    fold = (.5+.42*drift(rng,t,.037))*noise(rng,t,680,5700)
    x = (fold + .37*noise(rng,t,180,680))*np.interp(
        t,[0,.05,.12,.22,.31,.36,.43,.58],[0,.3,.08,.8,.12,.56,.24,0])
    put(x,.351,knock(.21,[(165,.56),(340,.22)],.026,.24))
    save("page", x)
    for name, modes in [("talk", [(185,.56),(310,.24),(980,.08)]),
                        ("accept", [(214,.54),(459,.31),(1332,.09)])]:
        x = np.zeros_like(axis(.68))
        put(x,.016,knock(.25,modes,.022,.14))
        if name == "accept":
            put(x,.09,knock(.36,[(416,.28),(837,.09)],.045,.067))
        save(name,room(x,rng))


if __name__ == "__main__":
    wind()
    hearth()
    machine()
    feet()
    interface()
