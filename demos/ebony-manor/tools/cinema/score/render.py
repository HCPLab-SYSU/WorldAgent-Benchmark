"""《窗上的霜》离线配乐。乐句和演奏法见 parts.py。"""
import argparse
from pathlib import Path
import sys

import numpy as np
import soundfile as sf
from scipy import signal

from parts import PIECES

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "audio"))
from nocturne import cello, hz, piano
from studio import RATE, TAU, axis, noise, put, rms, room

DEST = ROOT / "game" / "cinema" / "music"
ACCENTS = ("cut", "shiver", "recall")


def pluck(rng, note, level, duration):
    """拨奏。弦长的五分之一处拨动，松手时指腹闷住琴弦。"""
    f = hz(note)
    t = axis(duration + .36)
    point = rng.uniform(.17, .24)
    x = np.zeros_like(t)
    for n in range(1, min(24, int(7700 / f))):
        angle = TAU * f * n * np.sqrt(1 + .000055 * n**2) * t
        modal = np.sin(np.pi * point * n) * np.sin(.32 * n) / n**1.48
        x += modal * np.sin(angle) * np.exp(-t * (2.3 + n * .96))
    x += .034 * noise(rng, t, 240, 4100) * np.exp(-t * 85)
    return x * (1 - np.exp(-t * 730)) * np.exp(-22 * np.maximum(t - duration, 0)) * level / 47


def stroke(rng, note, level, duration):
    """短弓，用手腕带出一个很轻的重音。"""
    x = cello(rng, note, level, duration)
    t = np.arange(len(x)) / RATE
    x += noise(rng, t, 480, 3400) * .019 * level / 50 * t * 42 * np.exp(-24 * t)
    return x * np.exp(-np.maximum(0, t - duration + .08) * 17) * 2.15


def viola(rng, note, level, duration):
    # 较轻的上声部，保留弓毛和换弓气息，收窄低频。
    x = cello(rng, note, level, duration)
    return signal.sosfilt(signal.butter(1, 215, "high", fs=RATE, output="sos"), x) * 1.22


# 每一栏依次为演奏法、声像、默认时值、力度。钢琴按琴键位置细调声像。
DESKS = (
    (piano, -.13, 2.65, 40),
    (cello, .32, 3.65, 36),
    (viola, -.38, 3.35, 32),
    (pluck, .13, .55, 39),
    (stroke, -.24, .48, 35),
)


def place(tape, at, x, pan):
    put(tape, at, x[:, None] * np.sqrt([1 - pan, 1 + pan]))


def perform(rng, score):
    phrases = [line.split("|") for line in score.strip().splitlines() if line.strip()]
    span = sum(float(line[0]) for line in phrases)
    tape = np.zeros((round(span * RATE), 2), np.float32)
    start = 0
    for seconds, *parts in phrases:
        assert len(parts) <= len(DESKS), parts
        for part, (instrument, seat, hold, dynamic) in zip(parts, DESKS):
            for token in part.split():
                offset, notes, *args = token.split("/")
                assert len(args) <= 2 and 0 <= float(offset) < float(seconds), token
                onset = start + float(offset) + rng.uniform(-.023, .023)
                duration = float(args[0]) if args else hold
                level = float(args[1]) if len(args) == 2 else dynamic
                for note in notes.split("."):
                    assert onset >= 0 and onset + duration <= span - 1, token
                    part = instrument(rng, note, level * rng.uniform(.96, 1.04), duration)
                    shift = .25 * np.log2(hz(note) / 220) if instrument == piano else 0
                    place(tape, onset, part, np.clip(seat + shift, -.56, .48))
                    onset += rng.uniform(.015, .048)
        start += float(seconds)
    return tape


def accent(rng, name):
    # 转场只取乐器的声音。避免听成案发现场的脚步、锁舌、枪声等。
    span = {"cut": 2.55, "shiver": 3.24, "recall": 4.75}[name]
    tape = np.zeros((round(span * RATE), 2), np.float32)
    if name == "cut":
        for i, note in enumerate(("D2", "A2", "Eb3", "D3")):
            place(tape, .018 + i * .008, piano(rng, note, 58 - 7 * i, .18), .16 - i * .1)
        place(tape, .02, pluck(rng, "D2", 57, .11), .18)
    elif name == "shiver":
        for i, note in enumerate(("D3", "Eb4", "A4", "D5")):
            place(tape, .013 + i * .067, stroke(rng, note, 64 - i * 6, .68 - .09 * i), (-1)**i * .34)
        place(tape, .28, piano(rng, "Eb2", 47, 1.06), -.12)
    else:
        for i, note in enumerate(("A4", "D5", "E5", "C5")):
            x = piano(rng, note, 39 - 2 * i, .91 + i * .06)
            place(tape, .08 + i * .08, x[::-1] * .32, .28 - .18 * i)
            place(tape, 1.89 + i * .19, x, -.27 + .18 * i)
        place(tape, 1.9, piano(rng, "F3", 37, 1.42), -.31)
    return tape


def render(name):
    rng = np.random.default_rng(71241 + sum(i * ord(c) for i, c in enumerate(name, 1)))
    loop = name in PIECES
    tape = perform(rng, PIECES[name]) if loop else accent(rng, name)
    for side in range(2):
        decay = 3.9 if loop else 1.65
        wet = .61 if name in ("blackout", "recall") else .43
        tape[:, side] = room(tape[:, side], rng, decay=decay, wet=wet)
    tape = signal.sosfilt(signal.butter(2, [39, 12700], "band", fs=RATE, output="sos"), tape, axis=0)
    # 终止式留有完整的呼吸，混响尾部落回静音，首尾直接相连。
    tape[:320] *= np.linspace(0, 1, 320)[:, None]
    n = int((1.4 if loop else .28) * RATE)
    tape[-n:] *= np.cos(np.linspace(0, np.pi / 2, n))[:, None] ** 2
    target = .063 if loop else .083
    tape *= min(target / rms(tape), .73 / np.abs(tape).max())
    assert np.isfinite(tape).all()
    DEST.mkdir(exist_ok=True, parents=True)
    path = DEST / f"{name}.ogg"
    with sf.SoundFile(path, "w", RATE, 2, subtype="VORBIS", compression_level=.36) as out:
        for i in range(0, len(tape), 4096):
            out.write(tape[i:i+4096])
    print(f"{name:10} {len(tape) / RATE:6.2f} s   {path.stat().st_size:,} bytes", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("names", nargs="*", help="曲名，留空则全部生成")
    for name in parser.parse_args().names or [*PIECES, *ACCENTS]:
        render(name)
