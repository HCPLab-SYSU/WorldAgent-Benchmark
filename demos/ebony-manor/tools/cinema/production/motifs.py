"""《雪夜回响》动作与室内底声。全部为本项目原创合成，沿用项目授权。

在仓库根目录运行 python -B tools/cinema/production/motifs.py。
依赖与 tools/audio 相同。沿用原琴与厅堂的 32 kHz 工作采样率，
输出及复核按电影混音的 24 kHz 单声道时间轴进行。
"""
from pathlib import Path
import sys

import numpy as np
from scipy import signal
import soundfile as sf

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/audio"))
if __package__:
    from .roy_breath import breath
else:
    from roy_breath import breath
from nocturne import piano
from studio import RATE, TAU, axis, drift, filter_band, join_ends, noise, put, rms, room

DEST = ROOT / "game/cinema/sound/motifs"
OUT = 24000
NOTES = (30, 50, 71, 142, 162, 183)
GAP = 10560


def resonances(t, modes, pitch=1., hold=1.):
    """频率、相对强度、振幅降至 1/e 的秒数。"""
    return sum(level * np.sin(TAU * f * pitch * t) * np.exp(-t / (life * hold))
               for f, level, life in modes) * (1 - np.exp(-t * 5400))


def brush(rng, t, lo, hi, life, attack=.0004):
    return noise(rng, t, lo, hi) * (1 - np.exp(-t / attack)) * np.exp(-t / life)


def wrong_keys(rng, t):
    x = np.zeros_like(t)
    # 黑键稍重。第二遍叫人时指尖落得更实，最后一音抬得更慢。
    for frame, name, velocity, hold in zip(NOTES, ("A4", "C#5", "E5") * 2,
                                           (37, 40, 32, 41, 43, 34), (11, 12, 15, 10, 12, 17)):
        put(x, frame / 30, piano(rng, name, velocity, hold / 30))
    return room(x, rng, decay=1.75, wet=.34)


WOOD = ((116, .46, .088), (194, .61, .063), (341, .3, .042), (582, .23, .021),
        (947, .11, .011), (1370, .073, .008))


def heel(rng, t):
    x = np.zeros_like(t)
    door = ((83, .45, .101), (132, .59, .083), (217, .54, .058), (381, .41, .046),
            (610, .24, .025), (1188, .15, .013), (2300, .08, .006))
    for at, gain, hold in ((0, .83, .73), (.28, .77, .66), (.92, 1, 1.95)):
        # 鞋跟硬边先碰门板，随后皮革压住木头。最后一击保留门框振动。
        a = axis(.95)
        hit = resonances(a, door, rng.uniform(.99, 1.01), hold)
        hit += .51 * brush(rng, a, 890, 5050, .0031) + .36 * brush(rng, a, 90, 720, .023 * hold)
        put(hit, .005, .18 * brush(rng, a, 490, 2280, .009))
        put(x, at, gain * hit)
    return x


def cups(rng, t, muted):
    # 瓷杯同一处再敲一次。缺口杯的第二击只有短促的杯底和托碟声。
    lip = ((1084, .68, .18), (1088.7, .39, .14), (2543, .31, .113),
           (4181, .23, .073), (6274, .09, .038), (7974, .047, .019))
    base = ((458, .57, .042), (836, .39, .027), (1140, .21, .022), (2274, .15, .013))
    tap = .52 * brush(rng, t, 780, 8310, .003, .0001)
    clear = tap + resonances(t, lip) + .33 * resonances(t, lip, 1.26, .49)
    x = clear.copy()
    if muted:
        second = .64 * tap + resonances(t, base) + .39 * brush(rng, t, 280, 1750, .009)
    else:
        second = clear + .1 * brush(rng, t, 1080, 5000, .007)
    put(x, GAP / OUT, .87 * second)
    return x


def strike(rng, t):
    # 火柴头碰盒，受阻后擦过砂纸，离开即止。
    x = .32 * resonances(t, WOOD, 3.1, .29) + .28 * brush(rng, t, 910, 5600, .006)
    grains = np.zeros_like(t)
    a = axis(.005)
    for at in rng.uniform(.012, .24, 175):
        put(grains, at, rng.uniform(.05, .72) * brush(rng, a, 1700, 9600, .00073, .00008))
    pressure = np.interp(t, [0, .017, .055, .085, .14, .185, .216, .24], [0, .4, .9, .5, .85, 1, .34, 0])
    scrape = .15 * noise(rng, t, 1650, 7900) + .094 * noise(rng, t, 420, 2100)
    x += pressure * (grains + scrape * (1 + .63 * drift(rng, t, .006)))
    put(x, .229, .14 * resonances(t, WOOD, 4.2, .26))
    return x


def roll(rng, t):
    # 厚桌布吸掉高频。杯肚贴桌、杯口弹回，少量酒泼出，边滚边摇慢慢停下。
    x = .8 * resonances(t, WOOD) + .37 * brush(rng, t, 112, 1380, .026)
    bowl = ((682, .43, .042), (1437, .27, .069), (2914, .13, .032), (3970, .072, .023))
    for at, level in ((0, .65), (.091, .91), (.183, .46), (.33, .25), (.532, .17),
                      (.804, .13), (1.18, .095), (1.71, .071), (2.21, .053)):
        hit = resonances(t, bowl, rng.uniform(.991, 1.01)) + .56 * resonances(t, WOOD, 1.24, .48)
        put(x, at, level * (hit + .24 * brush(rng, t, 485, 3200, .009)))
    a = axis(.055)
    for at in rng.uniform(.098, .56, 41):
        f = rng.uniform(470, 2200)
        bubble = np.sin(TAU * f * a * (1 + 5 * a)) * np.exp(-a * 135)
        put(x, at, rng.uniform(.021, .106) * (bubble + brush(rng, a, 350, 5100, .01)))
    phase = TAU * (3.46 * t - .72 * t**2)
    weight = np.interp(t, [0, .08, .39, 1.79, 2.2, 2.37], [0, .8, 1, .45, .27, 0])
    cloth = noise(rng, t, 114, 420) + .39 * noise(rng, t, 460, 1950)
    return x + .084 * cloth * weight * (1 + .38 * np.sin(phase) + .27 * drift(rng, t, .01))


def chair(rng, t):
    # 两只后脚错开，木地板受力时的断续摩擦激起椅身低频共振。
    x = .59 * resonances(t, WOOD, .91) + .3 * brush(rng, t, 110, 1430, .017)
    for at, pitch in ((.012, 1), (.105, 1.16)):
        env = np.interp(t, [0, .04, .16, .34, .43, .53, .7], [0, .7, 1, .4, .72, .6, 0])
        drag = noise(rng, t, 120, 730) + .43 * noise(rng, t, 760, 2840)
        rasp = noise(rng, t, 284 * pitch, 335 * pitch) + .43 * noise(rng, t, 681, 737)
        put(x, at, env * (.074 * drag + .108 * rasp) * (1 + .68 * drift(rng, t, .011)))
    put(x, .765, .66 * resonances(t, WOOD, .93) + .24 * brush(rng, t, 150, 2260, .026))
    return x


def turn_key(rng, t):
    # 琴键松开后，制音毡落弦、木键靠回挡毡，没有新琴音。
    x = .16 * brush(rng, t, 250, 2200, .024) + .08 * brush(rng, t, 1150, 3910, .016)
    put(x, .024, .29 * resonances(t, WOOD, 1.68, .43) + .12 * brush(rng, t, 180, 1440, .019))
    put(x, .061, .054 * resonances(t, WOOD, 1.89, .33))
    return x


def brass(rng, t):
    x = .67 * resonances(t, WOOD, 1.05, .72)
    metal = ((1841, .38, .075), (3466, .36, .065), (5380, .14, .035), (7293, .09, .015))
    for at, gain in ((0, 1), (.038, .75), (.059, .36), (.089, .16)):
        put(x, at, gain * (resonances(t, metal) + .43 * brush(rng, t, 260, 6300, .004)))
    return x


def sleeve(rng, t):
    x = .23 * brush(rng, t, 160, 1340, .024)
    for at, span, level in ((0, .18, .29), (.111, .46, .57), (.43, .28, .22)):
        fabric = noise(rng, t, 134, 713) + .49 * noise(rng, t, 941, 4600)
        fold = np.sin(np.pi * np.clip(t / span, 0, 1)) ** 2
        put(x, at, level * fabric * fold * (1 + .6 * drift(rng, t, .014)))
    return x


def hearth(rng, t):
    x = noise(rng, t, 56, 246) + .48 * noise(rng, t, 240, 920) + .135 * noise(rng, t, 930, 5350)
    x *= 1 + .34 * drift(rng, t, .41) + .16 * drift(rng, t, .093)
    a = axis(.11)
    for at in rng.uniform(0, t[-1], 147):
        ember = brush(rng, a, 780, 6290, .0035) + .53 * brush(rng, a, 220, 1100, .016)
        put(x, at, rng.uniform(.3, 2.8) * ember)
    return x


def steam(rng, t):
    x = .62 * noise(rng, t, 95, 480) + .37 * noise(rng, t, 451, 1580)
    air = noise(rng, t, 1240, 4700) + .52 * noise(rng, t, 4800, 8750)
    x += air * (.53 + .17 * drift(rng, t, 1.32) + .13 * drift(rng, t, .26))
    a = axis(.075)
    for at in rng.uniform(0, t[-1], 218):
        put(x, at, rng.uniform(.29, 1.6) * brush(rng, a, 230, rng.uniform(885, 3100), .015, .003))
    return x


def render(name, seconds, make, seed, loop=False):
    rng = np.random.default_rng(seed)
    x = make(rng, axis(seconds + int(loop)))
    if not loop and name != "wrong_keys":
        x = room(x, rng, decay=.61, wet=.105)
    x = filter_band(x, 41, 11400)
    if loop:
        # 等功率交叠，重采样滤波器也跨过接缝。
        x = join_ends(x, 1.)
    x = signal.resample_poly(x, OUT, RATE, padtype="wrap" if loop else "constant")
    if not loop:
        x[-1200:] *= np.cos(np.linspace(0, np.pi / 2, 1200)) ** 2
    target = .055 if loop else .082 if name == "wrong_keys" else .069
    # 两版杯声按第一击统一定标，避免第二声的余振改变第一声的音量。
    if name in ("chimes", "contrast"):
        x *= .62 / np.abs(x[:GAP]).max()
    else:
        x *= min(target / rms(x), .66 / np.abs(x).max())
    path = DEST / f"{name}.ogg"
    with sf.SoundFile(path, "w", OUT, 1, subtype="VORBIS", compression_level=.32) as out:
        for i in range(0, len(x), 4096):
            out.write(x[i:i + 4096])
    y, rate = sf.read(path)
    assert rate == OUT and y.shape == (round(OUT * seconds),) and np.abs(y).max() < .88
    if loop:
        assert abs(y[-1] - y[0]) < 5 * rms(np.diff(y))
    print(f"{name:12} {len(y) / rate:5.2f}s  peak {np.abs(y).max():.4f}  RMS {rms(y):.4f}")
    return y


def main():
    DEST.mkdir(parents=True, exist_ok=True)
    keys = render("wrong_keys", 8, wrong_keys, 1732)
    for frame, frequency in zip(NOTES, (440, 554.37, 659.26) * 2):
        start = frame * OUT // 30
        voice = keys[start:start + OUT // 4]
        peak = np.argmax(abs(np.fft.rfft(voice * np.hanning(len(voice)), OUT)))
        assert abs(peak - frequency) < 2 and rms(voice[:800]) > 5 * rms(keys[start - 800:start])
    clear = render("chimes", 1.65, lambda rng, t: cups(rng, t, False), 207)
    dull = render("contrast", 1.65, lambda rng, t: cups(rng, t, True), 207)
    assert np.corrcoef(clear[:10000], dull[:10000])[0, 1] > .99
    for take in (clear, dull):
        assert np.argmax(abs(take[:96])) == np.argmax(abs(take[GAP:GAP + 96]))
    assert rms(dull[GAP + 4800:]) < .2 * rms(clear[GAP + 4800:])
    knocks = render("heel", 1.95, heel, 708)
    for start in (0, 6720, 22080):
        assert rms(knocks[start:start + 240]) > .1
    assert rms(knocks[24960:26880]) > 3 * rms(knocks[2880:4800])
    for name, seconds, make, seed in (
            ("strike", .62, strike, 705), ("breath", 2.2, breath, 1546),
            ("roll", 2.4, roll, 122), ("chair", 1.26, chair, 121),
            ("turn_key", .75, turn_key, 801), ("brass", .66, brass, 97),
            ("sleeve", .91, sleeve, 601)):
        render(name, seconds, make, seed)
    render("hearth", 19, hearth, 971, loop=True)
    render("steam", 17, steam, 972, loop=True)


if __name__ == "__main__":
    main()
