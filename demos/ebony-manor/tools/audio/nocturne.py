"""Original score 'Sous la neige' for felt upright and muted cello.
Each bar is (duration in seconds, piano entries in quarter notes, bow).
Piano: beat/chord/gain/hold in beats. Cello: pitch/hold in beats/gain.
"""
import numpy as np
from studio import TAU, RATE, axis, drift, noise, put, room, save

# The upper voice returns in the tenor after the central fermata.
SCORE = [
    (3.6, ".5/A4/62/2.4 1.5/F5/52/1.5 2.5/E5/47/1.6", ""),
    (3.7, "0/D2.A2/46/5 .95/F3.C4/36/3.8 1.6/D5/51/2.2", ""),
    (3.2, "1/E4/42/1.7 2/F4/48/2.6", ""),
    (3.5, "0/Bb2/44/4 .8/F3.D4/36/2.2 1.5/A4/52/2", ""),
    (3.7, "1/C5/50/2 1.55/Bb4/45/1.5 2.5/A4/43/2", "D3/5/42"),
    (3.3, "0/G2.D3/46/3.6 1/Bb3.F4/41/2.8", ""),
    (3.6, ".5/E4/42/2 1.7/G4/45/1.5 2.4/F4/42/1.5", "Bb2/2.8/39"),
    (4.2, "0/A2.E3/39/4 .9/G3.C#4/38/2.2 1.5/E4/36/2", "A2/4/36"),
    (3.8, "2/A5/38/1.4 2.48/E5/36/1.1", ""),
    (3.4, "0/D3.A3/36/3.8 .52/F5/48/2.4 1.45/E5/42/1.5 2/C5/44/1", "F3/4.5/43"),
    (3.2, "0/D5/52/3.2 .8/F4.A4/39/2.2", ""),
    (3.4, "0/C3/38/3 1/G3.E4/35/2.6 2/A4/43/1", "E3/2.7/44"),
    (3.5, "0/Bb2.F3/42/3.6 1.1/D4.G4/41/1.8 2.45/F4/41/1", "D3/3.7/47"),
    (3.2, ".3/A3/33/2 1.4/C4/40/1.4 2.1/D4/44/1.8", ""),
    (3.8, "0/G2/41/3.4 .65/D3.Bb3/40/2.7 1.3/F4/44/2", "G2/3.6/40"),
    (3.8, ".5/E4/36/1.3 1/D4/36/2.3 2.15/C#4/33/2", ""),
    (4.5, "0/D2.A2/35/4 1.3/F3.A3/31/2.2", "D3/4/37"),
    (4.0, "", ""),
    (4.6, "", ""),
    (3.6, "1/Eb4/44/2.2 1.45/G4/43/1.7 2.5/Bb4/48/2", "C3/5/44"),
    (3.3, "0/Eb3.Bb3/39/3 1.5/D5/52/1.5 2/C5/48/2", ""),
    (3.3, "0/Ab2/45/3 .63/Eb3.C4/40/2.5 1.36/G4/46/1.8", "Eb3/2.6/49"),
    (3.1, "0/F2/44/3 .55/C3/40/2 1/Ab3.Eb4/38/2 1.65/Bb4/49/1.4 2.15/Ab4/46/1.2", "F3/2.95/50"),
    (3.2, "0/G2.D3/48/3.1 .8/G3.Bb3/39/2 1.5/F4/44/1 2/G4/50/2", "G3/2.8/53"),
    (3.0, "0/Bb2.F3/46/2.5 1/A4/53/1 1.5/C5/56/1.6 2.5/D5/57/1", "F3/3.2/50"),
    (3.2, "0/Eb3.Bb3/47/3.1 .5/G4/42/2.2 1/Eb5/56/2 2/D5/51/1", "Eb3/2.7/48"),
    (3.5, "0/A2.E3/44/3 1/G3.C#4/38/2 1.7/Bb4/46/1.3 2.5/A4/40/2", "E3/4.1/44"),
    (3.8, "1/E5/40/3", ""),
    (4.6, "", ""),
    (3.7, "0/D2/42/4.5 .7/A2/36/3.2 1.5/F3/40/3", "A3/2.9/48"),
    (3.3, "0/C4.E4/37/2.5 2/E4/44/1", "F4/2.3/43"),
    (3.5, "0/Bb2/43/4 .8/F3.D4/36/2.8 1.8/A4/43/2", "E4/2.7/42"),
    (3.7, ".5/F4/39/2 1.6/D4/40/2", "D4/3.8/41"),
    (3.2, "0/G2.D3/39/3 1/Bb3/38/2 2/F4/46/1.7", ""),
    (3.6, ".4/E4/44/1.6 1.5/C4/40/1.2 2.5/D4/40/1.6", "Bb2/2.9/38"),
    (4.2, "0/A2/36/4 .7/E3/33/3 1.7/G3.C#4/32/2.3", "A2/4/40"),
    (3.5, "", ""),
    (4.1, "1/A4/42/2.3 2/F5/39/1.2 2.5/E5/36/2", ""),
    (3.8, "0/D3/38/4.8 1/F3.C4/32/3 2/A4.D5/40/3", "D3/4/33"),
    (4.0, "", ""),
    (4.1, "0/Bb2/32/3 1/F3/30/2 2/A3.E4/34/2.8", ""),
    (4.8, "1/D4/31/2 2/A4/29/2.5", ""),
    (4.4, "0/D2.A2/32/5 1/F3.A3/27/3 2.15/E5/28/2.8", ""),
    (4.2, "", ""),
    (4.3, "", ""),
]


def hz(note):
    key = 12*(1 + int(note[-1])) + {"C":0,"D":2,"E":4,"F":5,"G":7,"A":9,"B":11}[note[0]]
    key += ("#" in note) - ("b" in note)
    return 440*2**((key - 69)/12)


def piano(rng, note, level, duration):
    f = hz(note)
    t = axis(duration + 1.0)
    vel = level/55
    # Coupled string pairs, stiffness and hammer position. Off-centre felt
    # damps the high partials. A short noisy key bed precedes the bloom.
    b = 0.000095 + 0.00021*(f/440)**2 + 0.00013*(90/f)**2
    detune = rng.uniform(0.00068, 0.00145)
    x = np.zeros_like(t)
    for n in range(1, min(23, int(10500/f))):
        partial = n*f*np.sqrt((1 + b*n*n)/(1 + b))
        decay = .23 + .00048*partial + .055*n
        strength = np.sin(np.pi*n/8.3) / (n**1.28 * (1 + (partial/(700 + vel*750))**2))
        a = TAU*partial*t
        y = np.sin(a) + .67*np.sin(a*(1 + detune) + .12)
        if f > 175:
            y += .42*np.sin(a*(1 - detune*.72) - .10)
        x += strength*y*np.exp(-t*decay) * (.42 + .58*np.exp(-t*(2 + n*.67)))
    x *= (1-np.exp(-t*(184+f*.35))) * np.exp(-np.maximum(t-duration, 0)*8)
    strike = noise(rng, t, 130, 1090) + .25*noise(rng, t, 670, 3800)
    x += .056*strike*(1-np.exp(-t*440))*np.exp(-t*53)
    x += .008*strike*np.exp(-np.abs(t-duration)*60)
    return vel*x * (1.06 if f < 170 else .81)


def cello(rng, note, level, duration):
    f = hz(note)
    t = axis(duration + .7)
    # Port de voix, delayed vibrato, moving stick-slip noise, body modes.
    vibrato = np.sin(TAU*np.cumsum(5.2 + .35*drift(rng, t, .3))/RATE)
    cents = (11*vibrato*(1-np.exp(-t*2)) - 15*np.exp(-t*12) + 3*drift(rng, t, .27))
    phase = TAU*f*np.cumsum(2**(cents/1200))/RATE
    x = np.zeros_like(t)
    for n in range(1, min(31, int(9400/f))):
        partial = n*f
        formant = sum(g/(1+((partial-p)/w)**2) for p,w,g in
                      [(103,30,1.2), (224,47,.95), (490,113,.67), (1050,290,.42), (2320,300,.2)])
        amp = (.30+formant)*np.sinc(.074*n)/(n**.88)
        x += amp*np.sin(n*phase + rng.uniform(-.5, .5))*(1 + .17*drift(rng,t,.12))
    x += .017*noise(rng, t, 650, 4700)*(1+drift(rng, t, .08))
    swell = np.sin(np.pi*np.clip(t/duration,0,1))**.83
    env = (.55+.45*swell)*(1-np.exp(-t*3.9))*np.exp(-np.maximum(0,t-duration+.26)*6.5)
    return level/50*.149*env*x


def render():
    rng = np.random.default_rng(19250124)
    tape = np.zeros((round((sum(s[0] for s in SCORE)+2)*RATE), 2), dtype=np.float32)
    start = 1.4
    for span, keys, bow in SCORE:
        beat = span/3
        for entry in keys.split():
            at, chord, level, hold = entry.split("/")
            onset = start + beat*float(at) + rng.uniform(-.028,.028)
            for note in chord.split("."):
                key = piano(rng, note, float(level)*rng.uniform(.96,1.04), beat*float(hold))
                pan = np.clip(.32*np.log2(hz(note)/220) - .18, -.62, .42)
                put(tape, onset, key[:,None]*np.sqrt([1-pan,1+pan]))
                onset += rng.uniform(.016, .045)
        if bow:
            note, hold, level = bow.split("/")
            line = cello(rng, note, float(level), beat*float(hold))
            put(tape, start-.09, line[:,None]*np.array([.82,1.12]))
        start += span
    for side in range(2):
        tape[:,side] = room(tape[:,side], rng, decay=3.7, wet=.48)
    save("nocturne", tape, target=.066, peak=.77)


if __name__ == "__main__":
    render()
