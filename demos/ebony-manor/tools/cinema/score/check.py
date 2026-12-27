"""解码发行文件，核对时长、响度、循环接缝、关键拟音的实际起音。"""
from pathlib import Path

import numpy as np
import soundfile as sf
from scipy.signal import find_peaks

from parts import PIECES

DEST = Path(__file__).resolve().parents[3] / "game" / "cinema" / "music"
LENGTHS = {"snow": 84.2, "doubt": 71.2, "hearth": 83.4, "blackout": 70.7,
           "danger": 70.1, "truth": 100.2, "cut": 2.55, "shiver": 3.24,
           "recall": 4.75, "needle": 1.65, "glass": 1.9, "knock": 2.65, "thud": 1.28}
MONO = {"needle", "glass", "knock", "thud"}
HITS = {"knock": [4, 32, 96], "glass": [4, 48]}


def check_hits(x, name):
    # 以 10 ms 为一格，找能量突增的帧，区分新敲击和门板的余振。
    envelope = np.sqrt(np.mean(x.reshape(-1, 320)**2, axis=1))
    flux = np.maximum(0, np.diff(envelope, prepend=0))
    hits, _ = find_peaks(flux, height=flux.max() * .45, distance=12)
    assert len(hits) == len(HITS[name]) and np.allclose(hits, HITS[name], atol=1), (name, hits)
    if name == "knock":
        # 固定 280 ms 内能量除以起音功率，比较三次敲击的等效持续时间。
        widths = [np.sum(envelope[i:i+28]**2) / envelope[i]**2 for i in hits]
        assert widths[2] > 1.8 * max(widths[:2]), widths


def check(name, seconds):
    path = DEST / (name + ".ogg")
    x, rate = sf.read(path, always_2d=True)
    assert rate == 32000 and np.isfinite(x).all(), name
    assert x.shape == (round(seconds * rate), 1 if name in MONO else 2), name
    peak, rms = np.abs(x).max(), np.sqrt(np.mean(x**2))
    assert peak < .90 and .025 < rms < .095, (name, peak, rms)
    seam = np.abs(x[0] - x[-1]).max()
    if name in PIECES:
        assert seam < .0001 and np.abs(np.concatenate((x[:128], x[-128:]))).max() < .001, name
    if name in HITS:
        check_hits(x, name)
    print(f"{name:10} {seconds:6.2f} s   peak {peak:.3f}   RMS {rms:.3f}   seam {seam:.8f}")


if __name__ == "__main__":
    for clip, length in LENGTHS.items():
        check(clip, length)
