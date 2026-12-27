"""《窗上的霜》四条干声。固定击打时点以便对白和剪辑对齐。"""
import sys
from pathlib import Path

import numpy as np
import soundfile as sf
from scipy import signal

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "audio"))
from studio import RATE, TAU, axis, noise, put, rms

DEST = ROOT / "game" / "cinema" / "music"
LENGTHS = {"needle": 1.65, "glass": 1.90, "knock": 2.65, "thud": 1.28}
HITS = {"knock": [.04, .32, .96], "glass": [.04, .48]}


def modes(t, partials, ratio=1, sustain=1):
    x = np.zeros_like(t)
    for pitch, gain, tail in partials:
        x += gain * np.sin(TAU * pitch * ratio * t) * np.exp(-t / (tail * sustain))
    return x * (1 - np.exp(-t * 4400))


def needle(rng, tape):
    # 唱针先擦过一小段纹路，脱离盘面时弹回。落针前后有机械活动声。
    t = axis(.61)
    rasp = noise(rng, t, 850, 5750) + .35 * noise(rng, t, 290, 1850)
    grit = np.zeros_like(t)
    for at in rng.uniform(0, .48, 72):
        click = axis(.008)
        put(grit, at, rng.uniform(.05, .52) * np.exp(-click * 1260) * noise(rng, click, 330, 7100))
    put(tape, .012, (.023 * rasp + grit) * np.clip((.48 - t) * 50, 0, 1))
    t = axis(.32)
    drag = noise(rng, t, 1380, 6100) * .06 + noise(rng, t, 340, 1240) * .052
    put(tape, .283, drag * np.sin(np.pi * np.clip(t / .182, 0, 1)) ** 2)
    for at, amp, pitch in [(.054, .39, 1.09), (.458, .89, 1), (.523, .3, 1.18), (.921, .46, .85)]:
        x = modes(t, [(286, .57, .026), (739, .48, .01), (2212, .21, .006)], pitch)
        x += noise(rng, t, 220, 4800) * .42 * np.exp(-t * 182)
        put(tape, at, x * amp)
    t = axis(.67)
    put(tape, .7, noise(rng, t, 200, 1200) * .022 * np.exp(-((t - .23) / .14)**2))


def glass(rng, tape):
    # 两只玻璃杯的杯沿各有一对相近模态，用手握住的杯体衰减更快。
    t = axis(1.38)
    rim = [(1084, .78, .235), (1088.7, .42, .164), (2543, .28, .11),
           (4181, .16, .069), (6274, .056, .033)]
    for at, level, grip in zip(HITS["glass"], (1, .78), (.82, 1.07)):
        x = modes(t, rim, sustain=grip) + .54 * modes(t, rim, 1.262, grip * .56)
        x += .5 * noise(rng, t, 950, 7500) * np.exp(-t * 337)
        put(tape, at, level * x)


def knock(rng, tape):
    # 两次指节短敲，第三次用力压下后松手，门板的低阶声振延长。
    wood = [(108, .52, .123), (159, .43, .114), (239, .61, .087),
            (326, .57, .053), (451, .35, .041), (713, .21, .026), (1296, .14, .018)]
    t = axis(1.6)
    for i, at in enumerate(HITS["knock"]):
        long = i == 2
        x = modes(t, wood, (1.012, 1.027, 1)[i], 2.05 if long else .74)
        x += .46 * noise(rng, t, 155, 1630) * np.exp(-t * (62 if long else 102))
        x += .21 * noise(rng, t, 940, 3400) * np.exp(-t * 209)
        put(tape, at, (.81, .76, .97)[i] * x)


def thud(rng, tape):
    # 书角先落地，书脊砸平，纸页弹起后合拢。
    t = axis(.83)
    floor = [(66, .58, .108), (132, .33, .086), (179, .47, .065), (324, .28, .043)]
    for at, level, pitch in [(.021, .49, 1.1), (.089, 1, 1), (.239, .26, 1.12)]:
        x = modes(t, floor, pitch)
        x += .57 * noise(rng, t, 70, 630) * np.exp(-t * 31)
        x += .37 * noise(rng, t, 620, 3300) * np.exp(-t * 109)
        put(tape, at, x * level)
    for at in (.105, .151, .19, .213, .422):
        paper = noise(rng, t, 1050, 7800) * np.exp(-t * 21) * (1 - np.exp(-t * 260))
        put(tape, at, paper * rng.uniform(.039, .086))


def render():
    DEST.mkdir(exist_ok=True, parents=True)
    for i, make in enumerate((needle, glass, knock, thud)):
        name = make.__name__
        x = np.zeros(round(LENGTHS[name] * RATE))
        make(np.random.default_rng(3704 + i), x)
        x = signal.sosfilt(signal.butter(2, [41, 11500], "band", fs=RATE, output="sos"), x)
        x *= min(.062 / rms(x), .64 / np.abs(x).max())
        x[-1600:] *= np.linspace(1, 0, 1600)
        with sf.SoundFile(DEST / f"{name}.ogg", "w", RATE, 1, subtype="VORBIS",
                          compression_level=.32) as out:
            for j in range(0, len(x), 4096):
                out.write(x[j:j+4096])


if __name__ == "__main__":
    render()
