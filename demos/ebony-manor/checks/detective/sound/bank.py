"""Make the detective soundboard from scratch with NumPy. No recorded samples.

Usage: python checks/detective/sound/bank.py --build
       python checks/detective/sound/bank.py
The second form verifies the bank and never changes it.
"""
import argparse
from pathlib import Path
import struct

import numpy as np

ROOT = Path(__file__).resolve().parents[3] / "game/detective/sound"
BANK = ROOT / "instruments.bin"
RATE = 24000
MAGIC = b"NINTHP01"
TAU = 2 * np.pi


def timebase(span):
    return np.arange(round(RATE * span), dtype=np.float64) / RATE


def ease(t):
    x = np.clip(t, 0, 1)
    return (3 - 2*x) * x*x


def hz(midi):
    return 440 * 2 ** ((midi - 69) / 12)


def noise(t, seed, width=1):
    x = np.random.default_rng(seed).uniform(-1, 1, len(t))
    return np.convolve(x, np.ones(width) / width, mode="same")


def key(midi, hold=None, *, soft=False):
    # Three slightly out-of-tune unisons. High partials stretch progressively
    # away from the fundamental. Kill the upper register before the bass tail.
    hall = hold is not None
    t = timebase(hold + .54 if hall else 4.65)
    f = hz(midi)
    damping = .74 + .0011*f
    hardness = 1.38 if soft else 1.06 if hall else 1.72
    stiffness = .000092 + .0000015*abs(midi-55)
    y = np.zeros_like(t)
    for n in range(1, 19):
        mode = f*n*np.sqrt(1+stiffness*(n*n-1))
        if mode > RATE*.39:
            break
        phase = TAU * mode * t
        strings = (
            np.sin(phase) + .49*np.sin(phase*.99882) + .37*np.sin(phase*1.00158)
        )
        hit = np.sin(n*np.pi/8.36)
        decay = damping*(.73 + .162*n) + max(n-5, 0)*.76
        y += hit * strings * np.exp(-decay*t) / n**hardness
    y *= ease(t / (.003 if hall else .007))
    y += .21*noise(t, 300+midi, 6)*np.exp(-95*t)
    if hall:
        y *= np.exp(-np.maximum(0, t-hold) * (31 if hold < .25 else 13))
        y += .009*noise(t, midi, 4)*np.exp(-140*np.abs(t-hold))
    return y


def harmonic(midi, style):
    t = timebase(3.75 if style == "glass" else 1.55)
    phase = TAU * hz(midi)*t
    if style == "glass":
        modes = [(1, .53, 1.85), (1.003, .23, 2.51), (2.006, .12, 3.74),
                 (3.99, .073, 5.24), (5.31, .045, 7.63), (9.17, .018, 17)]
    else:
        modes = [(1, .58, 4.81), (2, .23, 6.9), (3.002, .18, 9.3),
                 (4.012, .043, 13), (5.02, .063, 16), (7.044, .048, 21)]
    y = sum(a*np.sin(r*phase)*np.exp(-d*t) for r, a, d in modes)
    if style == "pluck":
        y += .32*noise(t, midi, 4)*np.exp(-93*t)
    return y * ease(t / .002)


def bow(midi):
    # Slow vibrato develops after the bow is already moving. A second desk is
    # offset in pitch, rate and bow attack to keep the sustain from beating flat.
    f = hz(midi)
    t = timebase(6.2)
    out = np.zeros_like(t)
    for desk in range(2):
        vibrato = (5.1+desk*.23) + .11*np.sin(TAU*.53*t + desk*.24)
        speed = 1 + .0027*np.sin(TAU*vibrato*t)*ease((t-.17)/.64) + desk*.0017
        phase = np.cumsum(speed) * (TAU*f/RATE)
        y = np.zeros_like(t)
        for n in range(1, 24):
            h = n*f
            if h > RATE*.37:
                break
            body = .42 + .68*np.exp(-((h-380)/185)**2) + .46*np.exp(-((h-2420)/800)**2)
            y += body * np.sin(n*phase+desk*.46*n) / n**1.43
        bow_change = .83+.12*np.sin(TAU*.54*t+.4)+.05*np.sin(TAU*2.12*t)
        out += y * ease((t-.014*desk)/.23) * bow_change * (.64 if desk else 1)
    return (out + .038*noise(t, midi, 5))*ease(t/.10)*ease((t[-1]-t)/.62)


def bell(servant=False):
    t = timebase(1.41 if servant else 3.94)
    base = 825.0 if servant else 349.23
    if servant:
        modes = [(1, .33, 4.9), (1.012, .22, 4.85), (2.64, .21, 10), (3.88, .074, 22)]
    else:
        modes = [(.497, .14, 1.71), (1, .19, 1.41), (1.006, .11, 1.7),
                 (1.192, .20, 1.91), (1.51, .16, 2.5), (2.006, .24, 2.2),
                 (2.75, .13, 3.4), (3.082, .11, 4.7), (4.27, .09, 6.9),
                 (5.82, .1, 12), (7.68, .08, 21)]
    y = sum(a*np.sin(r*TAU*base*t)*np.exp(-d*t) for r, a, d in modes)
    return y + .38*noise(t, 9081, 2)*np.exp(-174*t)


def friction(seed, span, quick, slow):
    t = timebase(span)
    edge = noise(t, seed, quick)-noise(t, seed, slow)
    if seed == 1:
        motion = (.65+.34*np.sin(76*t+32*t*t))*(1.32-t/span)
    elif seed == 2:
        motion = .51+.18*np.sin(73*t+301*t*t)+.54*np.maximum(0, noise(t, 204))**3
    else:
        motion = 1+.44*np.sin(680*t+742*t*t)+.16*np.sin(1723*t)
    return edge * np.sin(np.pi*t/span)*motion


def tap(frequency, damping, grain, seed):
    t = timebase(.34)
    return (
        .51*np.sin(TAU*t*(frequency-100*t))*np.exp(-damping*t)
        + .24*np.sin(TAU*t*frequency*1.87)*np.exp(-64*t)
        + grain*noise(t, seed)*np.exp(-143*t)
    )


def generate():
    for midi in (30, 42, 54, 66, 78):
        yield f"felt{midi}", key(midi)
        yield f"bow{midi}", bow(midi)
        yield f"glass{midi}", harmonic(midi, "glass")
        yield f"pluck{midi}", harmonic(midi, "pluck")
    # Each of the four public gestures is sampled with its own damper release.
    for midi in (48, 52, 55, 72, 76, 79):
        yield f"chord{midi}", key(midi, .919)
    for midi in (66, 68, 70):
        yield f"black{midi}", key(midi, .738 if midi == 70 else .188)
    yield "first", key(72, .232)
    yield "second", key(72, .344, soft=True)
    yield "single", key(72, .541)
    yield "bronze", bell()
    yield "service", bell(True)
    yield "cloth", friction(1, .35, 9, 42)
    yield "leaf", friction(2, .26, 3, 9)
    yield "nib", friction(3, .15, 2, 4)
    yield "tap", tap(286, 42, .29, 7)
    yield "sole", tap(102, 22, .38, 3)


def pack():
    chunks = []
    for name, wave in generate():
        wave -= wave.mean()
        t = np.arange(len(wave))/RATE
        wave *= ease(t/.0013)*ease((t[-1]-t)/.065)
        wave *= .755 / np.abs(wave).max()
        chunk = np.rint(wave*32767).astype("<i2").tobytes()
        chunks.append(struct.pack("<12sI", name.encode("ascii"), len(wave))+chunk)
    return struct.pack("<8sII", MAGIC, RATE, len(chunks)) + b"".join(chunks)


def verify():
    with BANK.open("rb") as f:
        magic, rate, count = struct.unpack("<8sII", f.read(16))
        assert (magic, rate, count) == (MAGIC, RATE, 39)
        names = set()
        for _ in range(count):
            name, length = struct.unpack("<12sI", f.read(16))
            name = name.rstrip(b"\0").decode("ascii")
            assert name not in names and 0 < length < RATE*7
            names.add(name)
            x = np.frombuffer(f.read(length*2), dtype="<i2").astype("float64")/32767
            assert len(x) == length and .72 < np.amax(np.abs(x)) < .76
            assert x[0] == 0 and x[-1] == 0
            assert .004 < np.sqrt((x*x).mean()) < .4
            midi = int(name[-2:]) if name[-2:].isdigit() else 72 if name in ("single", "first", "second") else 0
            if midi:
                spectrum = np.abs(np.fft.rfft(x[:RATE], n=RATE*2))
                center = round(2*hz(midi))
                peak = max(spectrum[center-4:center+5])
                assert peak > np.max(spectrum)*.36, (name, peak, np.max(spectrum))
        assert not f.read()
    print(f"{count} mono clips, {RATE} Hz, {BANK.stat().st_size:,} bytes. Envelope, energy and pitch OK.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", action="store_true")
    if parser.parse_args().build:
        BANK.write_bytes(pack())
    verify()

