"""从原创玻璃拟音制作握住第二只杯身的变体，保留两个起音位置。"""
import subprocess
from pathlib import Path

import numpy as np
from scipy import signal

MUSIC = Path(__file__).resolve().parents[3] / "game/cinema/music"
RATE = 32_000


def ffmpeg(*args, data=None):
    command = ["ffmpeg", "-nostdin", "-v", "error", *args]
    return subprocess.run(command, input=data, stdout=subprocess.PIPE, check=True,
                          creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0)).stdout


def read(name):
    raw = ffmpeg("-i", MUSIC / name, "-f", "f32le", "-ar", str(RATE), "-ac", "1", "-")
    return np.frombuffer(raw, dtype="<f4")


def render():
    x = read("glass.ogg")
    t = np.arange(len(x)) / RATE - .48
    # 碰击前 15 毫秒渐入低通，第二下的杯沿基频仍在，只截短高频和余振。
    band = signal.butter(3, 1250, fs=RATE, output="sos")
    held = signal.sosfilt(band, x) * np.exp(-np.maximum(t, 0) / .070)
    weight = np.clip((t + .015) / .015, 0, 1)
    out = (1 - weight) * x + weight * held
    ffmpeg("-f", "f32le", "-ar", str(RATE), "-ac", "1", "-i", "-",
           "-c:a", "libvorbis", "-q:a", "6", "-y", MUSIC / "dull.ogg",
           data=out.astype("<f4").tobytes())
    y = read("dull.ogg")
    first = slice(0, round(.44 * RATE))
    second = slice(round(.48 * RATE), round(.52 * RATE))
    tail = slice(round(.70 * RATE), None)
    assert len(y) == len(x) and np.corrcoef(x[first], y[first])[0, 1] > .99
    assert np.max(np.abs(y[second])) > .15 and y[tail].std() < .08 * x[tail].std()
    print(f"dull {len(y) / RATE:.2f}s peak {np.max(np.abs(y)):.3f} RMS {y.std():.3f}")


if __name__ == "__main__":
    render()
