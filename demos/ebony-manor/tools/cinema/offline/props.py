"""剪刀、菜单纸和门闩。动作点以影片帧计，短声预留起振空间。"""
import json
from pathlib import Path
import sys

import numpy as np
import soundfile as sf
from scipy import signal

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/cinema/score"))
from foley import DEST, RATE, axis, modes, noise, put
from studio import room

# 沿用原版录音的种子，平移镜头时保留纸张与木门的音色。
SEEDS = {"paper_cut": 24219, "latch": 27090}


def snip(rng, tape, at, pitch):
    # 刃口贴合前的推纸与剪切摩擦，随后合刃，指环碰到止挡。
    t = axis(.086)
    rub = noise(rng, t, 1550, 8400) + .6 * noise(rng, t, 540, 2200)
    put(tape, at - .064, rub * .086 * np.sin(np.pi * t / .086) ** 2)
    t = axis(.22)
    steel = [(1270, .31, .014), (2610, .49, .019), (3922, .29, .011), (5730, .16, .007)]
    edge = modes(t, steel, pitch) + .25 * noise(rng, t, 960, 9200) * np.exp(-t * 228)
    put(tape, at, edge)
    stop = modes(t, [(402, .32, .011), (830, .26, .009), (1940, .12, .008)], pitch)
    put(tape, at + .012, stop + .09 * noise(rng, t, 430, 2900) * np.exp(-t * 162))


def paper(rng, tape, at):
    # 先掠过纸面，落平后纸边有一次很轻的回弹。
    t = axis(.18)
    slip = noise(rng, t, 710, 4900) + .35 * noise(rng, t, 3200, 9600)
    put(tape, at - .079, slip * .042 * np.sin(np.pi * t / .18) ** 2)
    for delay, level in [(0., .17), (.051, .064)]:
        tap = noise(rng, t, 210, 780) + .47 * noise(rng, t, 970, 5450)
        put(tape, at + delay, tap * level * np.exp(-t * 58))


def latch(rng, tape, at):
    # 木门到位，闩舌入槽后被门框阻尼，保留很短的走廊反射。
    t = axis(.41)
    wood = modes(t, [(102, .31, .069), (224, .43, .043), (407, .26, .028), (721, .13, .017)])
    put(tape, at, wood + .19 * noise(rng, t, 82, 620) * np.exp(-t * 52))
    for delay, amp, pitch in [(.014, .82, 1.), (.065, .23, 1.13)]:
        bolt = modes(t, [(630, .4, .019), (1432, .54, .015), (3464, .31, .009)], pitch)
        put(tape, at + delay, amp * (bolt + .24 * noise(rng, t, 760, 5200) * np.exp(-t * 138)))


def render(take):
    rng = np.random.default_rng(SEEDS[take["name"]])
    x = np.zeros(round(take["frames"] * RATE / 30))

    def when(frame):
        return (frame - take["start"]) / 30

    if take["name"] == "paper_cut":
        for frame, pitch in zip(take["snips"], (.975, 1.046), strict=True):
            snip(rng, x, when(frame), pitch)
        paper(rng, x, when(take["paper"]))
        x = room(x, rng, decay=.32, wet=.105)
    else:
        latch(rng, x, when(take["close"]))
        x = room(x, rng, decay=.58, wet=.205)
    x = signal.sosfilt(signal.butter(2, [52, 10200], "band", fs=RATE, output="sos"), x)
    x *= .60 / np.abs(x).max()
    x[-1280:] *= np.linspace(1., 0., 1280)
    path = DEST / (take["name"] + ".ogg")
    with sf.SoundFile(path, "w", RATE, 1, subtype="VORBIS", compression_level=.52) as out:
        for i in range(0, len(x), 4096):
            out.write(x[i:i + 4096])
    y, rate = sf.read(path)
    assert rate == RATE and y.shape == x.shape and np.isfinite(y).all()
    print(f"{path.name} {len(y) / rate:.2f}s peak {np.abs(y).max():.3f} RMS {y.std():.3f}")


if __name__ == "__main__":
    for cue in json.loads((DEST / "foley.json").read_text(encoding="utf8")):
        if cue["name"] in SEEDS:
            render(cue)
