"""第八章后廊来客。依照动作帧表生成双叩木门声，解码核对两处起音。"""
import argparse
import json

import numpy as np
import soundfile as sf
from scipy import signal

from foley import DEST, RATE, axis, modes, noise, put
from studio import room

FPS = 30
PATH = DEST / "visitor.ogg"
SEED = 50499  # 沿用原版双叩的种子，镜头平移不改变木门音色。


def render(take):
    rng = np.random.default_rng(SEED)
    tape = np.zeros(round(take["frames"] * RATE / FPS))
    # 同一扇门，保留第五章合门时的四处木板共振。指节落在门板中部，
    # 降低最底部的箱体声，不带闩舌金属声，也没有鞋跟的第三下长音。
    panel = [(102, .22, .066), (224, .72, .055), (407, .41, .032), (721, .13, .018)]
    t = axis(.43)
    for frame, level, grip in zip(take["knocks"], (1., .91), (1., .86), strict=True):
        strike = modes(t, panel, sustain=grip)
        strike += .29 * noise(rng, t, 154, 780) * np.exp(-79 * t)
        strike += .18 * noise(rng, t, 470, 1710) * np.exp(-169 * t)
        strike *= 1 - np.exp(-t * 1320)
        put(tape, (frame - take["start"]) / FPS, level * strike)
    tape = room(tape, rng, decay=.58, wet=.18)
    tape = signal.sosfilt(signal.butter(3, [79, 1370], "band", fs=RATE, output="sos"), tape)
    tape *= .575 / np.abs(tape).max()
    tape[-2560:] *= np.linspace(1., 0., 2560) ** 2
    with sf.SoundFile(PATH, "w", RATE, 1, subtype="VORBIS", compression_level=.52) as out:
        for i in range(0, len(tape), 4096):
            out.write(tape[i:i+4096])


def check(take):
    x, rate = sf.read(PATH)
    assert rate == RATE and x.shape == (round(take["frames"] * RATE / FPS),)
    assert np.isfinite(x).all() and .43 < np.abs(x).max() < .7
    # 按毫秒找首次越过起音门限的时刻。门板自身的短促振动计为同一声。
    env = np.sqrt(np.mean(x.reshape(-1, RATE // 1000)**2, axis=1))
    starts = np.flatnonzero(np.diff((env > env.max() * .10).astype(int), prepend=0) > 0)
    hits = starts[np.r_[True, np.diff(starts) > 120]]
    frames = take["start"] + np.rint(hits * FPS / 1000).astype(int)
    assert frames.tolist() == take["knocks"], (frames, take["knocks"])
    assert np.allclose(hits, (frames - take["start"]) * 1000 / FPS, atol=2., rtol=0)
    assert np.abs(x[-RATE//10:]).max() < .002
    print(f"{PATH.name} {len(x)/rate:.2f}s peak {np.abs(x).max():.3f} "
          f"RMS {np.sqrt(np.mean(x*x)):.3f} hits_ms={hits} frames={frames}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="只验证已有文件")
    props = json.loads((DEST / "foley.json").read_text(encoding="utf8"))
    cue = next(p for p in props if p["name"] == "visitor")
    if not parser.parse_args().check:
        render(cue)
    check(cue)
