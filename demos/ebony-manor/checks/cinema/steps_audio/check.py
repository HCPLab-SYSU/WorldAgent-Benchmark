"""传入脚步 JSON、无脚步对照母带和带脚步母带。--full 同时复核拟音、琴声和对白。"""
import argparse
import json
import os
import subprocess
from pathlib import Path
import sys

import numpy as np
import soundfile as sf
from scipy.ndimage import uniform_filter1d

ROOT = Path(__file__).resolve().parents[3]
OFFLINE = ROOT / "tools/cinema/offline"
sys.path.insert(0, str(OFFLINE))
from mix import FRAME, GAME, RATE, read_steps


def center_difference(base, master, scale):
    # 脚步等量送入左右声道，相减后只剩底声。峰值限幅会在强对白处短时改变两版
    # 母带的相对增益。用 2 ms 侧声道估算该变化，侧声道近乎静音时沿用片头增益。
    a = base[:, 0] - base[:, 1]
    b = master[:, 0] - master[:, 1]
    window = RATE // 500
    power = uniform_filter1d(a * a, size=window)
    cross = uniform_filter1d(a * b, size=window)
    ratio = (cross + 1e-10 * scale) / (power + 1e-10)
    return master.mean(axis=1) - ratio * base.mean(axis=1)


def check(steps, old, new, lang="zh"):
    cut = GAME / "cinema/cut.json"
    data = json.loads(cut.read_text(encoding="utf-8-sig"))
    events = read_steps(Path(steps), cut, data, lang)
    if len({(e["frame"], e["actor"]) for e in events}) != len(events):
        raise ValueError("同一角色在同一帧重复落脚")
    # 按原 32 kHz 采样和实际音高插值，与混音器的多相重采样独立。
    raw = {}
    strikes = {}
    expected = np.zeros(data["frames"] * FRAME, np.float32)
    for e in events:
        clip = f'{e["surface"]}{e["variant"]}'
        if clip not in raw:
            x, rate = sf.read(ROOT / "game/audio" / (clip + ".ogg"))
            raw[clip] = (x, rate, np.arange(len(x)))
        x, rate, points = raw[clip]
        at = FRAME * e["frame"]
        t = np.arange(0, len(x) - 1, rate * e["pitch"] / RATE)
        size = min(len(t), len(expected) - at)
        wave = np.interp(t[:size], points, x) * e["gain"]
        expected[at:at + size] += wave
        strikes.setdefault(e["frame"], []).append(wave[:5 * FRAME])
    lags, matches, gains = [], [], []
    with sf.SoundFile(old) as base, sf.SoundFile(new) as master:
        for track in (base, master):
            if (track.samplerate, track.channels, len(track)) != (RATE, 2, len(expected)):
                raise ValueError("母带长度、采样率或声道数不符")
        # 增加脚步会改变全片响度的取整结果。由第一步前的片头测量母带固定增益差。
        prefix = events[0]["frame"] * FRAME - 2 * FRAME
        a = base.read(prefix).ravel()
        b = master.read(prefix).ravel()
        scale = np.dot(a, b) / np.dot(a, a)
        for frame, group in strikes.items():
            at = FRAME * frame
            size = min(5 * FRAME, len(expected) - at - 4)
            ref = expected[at:at + size]
            base.seek(at - 4)
            master.seek(at - 4)
            diff = center_difference(base.read(size + 8), master.read(size + 8), scale)
            offset = np.argmax(np.correlate(diff, ref, mode="valid"))
            here = diff[offset:offset + size]
            lags.append(abs(int(offset) - 4))
            matches.append(float(np.corrcoef(here, ref)[0, 1]))
            gains.append(float(np.dot(here, ref) / np.dot(ref, ref)))
            if not (lags[-1] <= 2 and matches[-1] > .93 and .85 < gains[-1] < 1.5):
                raise ValueError(f"第 {frame} 帧脚步与对照不符，请核对两条母带的底声是否相同")
            if len(group) > 1:
                # 同帧先扣除前一步的尾音，再分别估计两名演员的起音增益。
                voices = np.column_stack([wave[:size] for wave in group])
                tail = ref - voices.sum(axis=1)
                levels = np.linalg.lstsq(voices, here - tail * gains[-1], rcond=None)[0]
                if not np.all((levels > .8) & (levels < 1.55)):
                    raise ValueError(f"第 {frame} 帧同步落脚声部不齐 {levels}")
    print(f"检查 {len(events)} 步，前 81 秒 {sum(e['frame'] < 2430 for e in events)} 步，"
          f"最大偏移 {max(lags)} 样点，最低相关度 {min(matches):.4f}，"
          f"母带相对增益 {min(gains):.3f} 至 {max(gains):.3f}")


def full(master, lang="zh"):
    # 沿用原片的音高、制音、对白和唱片检查。各脚本保持独立的模块加载路径。
    for command in ([ROOT / "checks/cinema/props_audio/waveforms.py", master],
                    [ROOT / "checks/cinema/keys_audio/check.py", master],
                    [OFFLINE / "check.py", master, "--lang", lang]):
        result = subprocess.run([sys.executable, "-B", *command], text=True, encoding="utf8",
                                env=dict(os.environ, PYTHONIOENCODING="utf-8"),
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
        print(result.stdout, end="", flush=True)
        result.check_returncode()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("steps", type=Path)
    parser.add_argument("plain", type=Path)
    parser.add_argument("master", type=Path)
    parser.add_argument("--full", action="store_true")
    parser.add_argument("--lang", choices=("zh", "en"), default="zh", help="脚步和母带的配音语言")
    args = parser.parse_args()
    check(args.steps, args.plain, args.master, args.lang)
    if args.full:
        full(args.master, args.lang)
