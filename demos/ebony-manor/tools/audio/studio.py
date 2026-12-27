"""Offline parts shared by the score and Foley renders. No device I/O."""
from pathlib import Path
import numpy as np
from scipy import signal
import soundfile as sf

RATE = 32000
TAU = np.pi * 2
DEST = Path(__file__).resolve().parents[2] / "game" / "audio"


def axis(seconds):
    return np.arange(round(seconds * RATE)) / RATE


def rms(x):
    return np.sqrt(np.mean(x * x))


def unit(x):
    return x / max(1e-9, rms(x))


def put(tape, seconds, part):
    start = round(seconds * RATE)
    n = min(len(tape) - start, len(part))
    if n > 0:
        tape[start:start+n] += part[:n]


def filter_band(x, lo, hi):
    sos = signal.butter(2, [lo, hi], btype="band", fs=RATE, output="sos")
    return signal.sosfilt(sos, x, axis=0)


def noise(rng, t, lo, hi):
    return unit(filter_band(rng.standard_normal(len(t)), lo, hi))


def drift(rng, t, interval):
    control = np.arange(0, t[-1] + 2*interval, interval)
    return np.interp(t, control, rng.uniform(-1, 1, len(control)))


def join_ends(x, seconds):
    # Each end of the equal-power overlap joins consecutive source samples.
    n = round(seconds * RATE)
    weight = np.linspace(0, np.pi/2, n)
    if x.ndim == 2:
        weight = weight[:, None]
    return np.concatenate([x[n:-n], x[-n:]*np.cos(weight) + x[:n]*np.sin(weight)])


def room(x, rng, decay=0.86, wet=0.19):
    # Early wall returns, then a field of increasingly dark diffuse reflections.
    t = axis(decay)
    impulse = np.zeros_like(t)
    for delay, gain in [(0.019, 0.55), (0.028, -0.31), (0.046, 0.44), (0.065, 0.34)]:
        impulse[round((delay + rng.uniform(-0.003, 0.003)) * RATE)] = gain
    bloom = (1 - np.exp(-np.maximum(t - 0.032, 0) * 44))
    late = bloom * (noise(rng, t, 95, 3900) * np.exp(-t*7/decay)
                    + 0.48*noise(rng, t, 800, 8100) * np.exp(-t*14/decay))
    impulse += late / np.sqrt(np.sum(late*late))
    tail = np.zeros_like(x)
    for i in range(0, len(x), RATE*8):
        part = signal.fftconvolve(x[i:i+RATE*8], impulse)
        tail[i:i+len(part)] += part[:len(x)-i]
    return x + wet * tail * rms(x) / max(rms(tail), 1e-9)


def save(name, x, target=0.10, peak=0.74):
    sos = signal.butter(2, [34, 14100], btype="band", fs=RATE, output="sos")
    state = np.zeros((len(sos), 2, *x.shape[1:]))
    _, state = signal.sosfilt(sos, x[-RATE//5:], zi=state, axis=0)
    for i in range(0, len(x), RATE*8):
        chunk = x[i:i+RATE*8]
        chunk[:], state = signal.sosfilt(sos, chunk, zi=state, axis=0)
    x *= min(target/rms(x), peak/np.abs(x).max())
    n = round(RATE*0.008)
    # Long loops are already crossfaded. Only gate transient edges.
    if len(x) < 5 * RATE:
        x[:n] *= np.linspace(0, 1, n)
        x[-n:] *= np.linspace(1, 0, n)
    assert np.isfinite(x).all()
    path = DEST / (name + ".ogg")
    # Bound native encoder stack use on Windows.
    channels = 2 if x.ndim == 2 else 1
    with sf.SoundFile(path, "w", RATE, channels, subtype="VORBIS", compression_level=0.34) as out:
        for i in range(0, len(x), 4096):
            out.write(x[i:i+4096])
    print(f"{name:16} {len(x)/RATE:6.2f} s  rms {20*np.log10(rms(x)):+.1f}  "
          f"peak {20*np.log10(np.abs(x).max()):+.1f} dBFS", flush=True)
