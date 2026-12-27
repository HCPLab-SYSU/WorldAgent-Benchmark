"""剧情片的窗雪和木火。固定种子合成，按原环境层的实测响度校准。"""
import argparse
import io
from pathlib import Path
import re
import subprocess
import sys

import numpy as np
from scipy import signal
import soundfile as sf

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "audio"))
from studio import RATE, axis, join_ends, noise, put, rms

DEST = ROOT / "game/cinema/music"
OLD = ROOT / "game/audio"
OVERLAP = 5


def motion(rng, t, seconds):
    # 半余弦连接随机控制点，避免等间隔的阶跃和脉动。
    u = t / seconds
    k = u.astype(int)
    values = rng.uniform(-1, 1, k[-1] + 2)
    return values[k] + (values[k + 1] - values[k]) * (.5 - .5 * np.cos(np.pi * (u - k)))


def breath(t, peak, attack, retreat):
    return np.exp(-.5 * ((t - peak) / np.where(t < peak, attack, retreat))**2)


def window(rng, seconds):
    t = axis(seconds)
    # 双层窗压去风里的锐声。风压增强时，窗框漏进来的一股气流渐渐变亮。
    gust = .74 + .24 * motion(rng, t, 3.14) + .13 * motion(rng, t, .92)
    for peak in (6.2, 15.7, 29.4, 36.5, 49.2, 57.6):
        gust += rng.uniform(.24, .56) * breath(t, peak, rng.uniform(.6, 1.7), rng.uniform(1.4, 2.65))
    bend = .5 + .36 * motion(rng, t, 2.45) + .13 * motion(rng, t, .43)
    panel = .52 * noise(rng, t, 91, 228) + .69 * noise(rng, t, 196, 442)
    air = (1 - bend) * noise(rng, t, 248, 372) + bend * noise(rng, t, 370, 563)
    x = panel * gust + .46 * air * gust**1.68
    x += .17 * noise(rng, t, 510, 1010) * gust**2 * (1 + .14 * motion(rng, t, .12))

    # 每阵细雪先在一小块玻璃上散开，再向窗沿扫去。雪簇内部没有硬起音。
    for at in (5.4, 13.9, 16.1, 27.9, 35.8, 42.4, 48.1, 49.3, 56.4):
        size = rng.uniform(.46, 1.68)
        s = axis(size)
        press = np.sin(np.pi * s / size)**1.58
        scatter = np.zeros_like(s)
        for _ in range(rng.integers(16, 38)):
            length = rng.uniform(.033, .159)
            u = axis(length)
            grain = noise(rng, u, 415, rng.uniform(690, 1720))
            put(scatter, rng.uniform(0, size), grain * np.sin(np.pi * u / length)**2)
        brush = .36 * noise(rng, s, 205, 594) + .26 * scatter
        put(x, at, press * brush * gust[round(at * RATE)] * rng.uniform(.64, 1.32))
    return x


def hearth(rng, seconds):
    t = axis(seconds)
    # 烟道吸气、炉腔回声和翻卷火舌各有自己的时间尺度，尽量避开人声辅音。
    draw = .79 + .22 * motion(rng, t, 2.03) + .12 * motion(rng, t, .47)
    roll = draw * (1 + .21 * motion(rng, t, .155) + .11 * motion(rng, t, .054))
    x = .72 * noise(rng, t, 78, 164) * draw
    x += .56 * noise(rng, t, 148, 333) * roll
    x += .27 * noise(rng, t, 320, 625) * roll**1.8
    x += .052 * noise(rng, t, 642, 1280) * roll**2
    # 木纹透气，细小热流攒起后散开。稀落的火星带有短促的尾气。
    for at in (3.3, 7.8, 12.5, 15.6, 22.5, 31.3, 39.2, 41.5, 48.5, 55.2):
        s = axis(2.55)
        plume = breath(s, .63, .16, rng.uniform(.28, .59))
        plume *= 1 + .27 * motion(rng, s, .054)
        put(x, at, plume * (.38 * noise(rng, s, 154, 368) + .22 * noise(rng, s, 420, 938)))
        for delay in sorted(rng.uniform(.2, 1.4, rng.integers(1, 4))):
            u = axis(.34)
            ember = noise(rng, u, 375, 1150) + .26 * noise(rng, u, 1080, 2580)
            burst = (1 - np.exp(-u * rng.uniform(155, 380))) * np.exp(-u * rng.uniform(19, 44))
            put(x, at + delay, ember * burst * rng.uniform(.46, 1.07))
    return x


def loop(rng, source, seconds):
    x = source(rng, seconds + OVERLAP)
    sos = signal.butter(3, [68, 2310], "band", fs=RATE, output="sos")
    x = join_ends(signal.sosfilt(sos, x), OVERLAP)
    # 在自然过零且斜率低的一点切开。在接口两侧各用 6 ms 平滑，最内 3 ms 再压低噪声。
    k = RATE + np.argmin(np.abs(x[RATE:4*RATE]) + 3 * np.abs(np.diff(x[RATE:4*RATE+1])))
    x = np.roll(x, -k)
    for n in (round(.003 * RATE), round(.006 * RATE)):
        fade = .5 - .5 * np.cos(np.linspace(0, np.pi, n))
        x[:n] *= fade
        x[-n:] *= fade[::-1]
    return x * (.025 / rms(x))


def encode(x):
    out = io.BytesIO()
    with sf.SoundFile(out, "w", RATE, 1, format="OGG", subtype="VORBIS", compression_level=.43) as writer:
        for i in range(0, len(x), 4096):
            writer.write(x[i:i+4096])
    return out.getvalue()


def lufs(data):
    proc = subprocess.run(["ffmpeg", "-hide_banner", "-nostats", "-i", "pipe:0", "-af",
                           "ebur128=framelog=verbose", "-f", "null", "-"], input=data,
                          capture_output=True, check=True, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
    return float(re.findall(rb"I:\s*([-\d.]+) LUFS", proc.stderr)[-1])


def check(data, seconds, original):
    x, rate = sf.read(io.BytesIO(data))
    assert x.shape == (seconds * RATE,) and rate == RATE and np.isfinite(x).all()
    delta = abs(x[-1] - x[0])
    level = lufs(data)
    assert 4 <= original - level <= 7 and np.max(np.abs(x)) < .4
    assert delta < .0002 and delta < rms(np.diff(x))
    print(f"{seconds}s  {original:.1f} -> {level:.1f} LUFS   peak {np.max(np.abs(x)):.4f}"
          f"   RMS {rms(x):.4f}   seam {delta:.7f}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="只检查已有声音")
    checking = parser.parse_args().check
    for name, old, source, seconds, seed in [
        ("snow_window", "snow", window, 59, 14129), ("hearth_fire", "fire", hearth, 53, 27409)
    ]:
        print(name, end=" ", flush=True)
        path = DEST / f"{name}.ogg"
        old_level = lufs((OLD / f"{old}.ogg").read_bytes())
        if checking:
            check(path.read_bytes(), seconds, old_level)
        else:
            tape = loop(np.random.default_rng(seed), source, seconds)
            shift = old_level - 5.5 - lufs(encode(tape))
            ogg = encode(tape * 10**(shift / 20))
            check(ogg, seconds, old_level)
            path.write_bytes(ogg)
