"""直接从立体声母带核对每个道具动作与琴音，不需要另制去拟音母带。"""
import argparse
from collections import Counter
import json
from pathlib import Path

import numpy as np
import soundfile as sf
from scipy import signal

ROOT = Path(__file__).resolve().parents[3]
CINEMA = ROOT / "game/cinema"
RATE = 48000
FRAME = RATE // 30
META = {"name", "start", "frames", "gain", "speech_gain"}


def actions(take):
    """以 48 kHz 相对样点展开，保留鞋跟和杯响落在两帧之间的瞬态。"""
    points = []
    if take["name"].startswith("motifs/"):
        name = take["name"].removeprefix("motifs/")
        offsets = {"wrong_keys": [f * FRAME for f in (30, 50, 71, 142, 162, 183)],
                   "heel": [0, 13440, 44160], "contrast": [0, 21120], "chimes": [0, 21120]}
        return [(at, f"{name}[{i}]") for i, at in enumerate(offsets.get(name, [0]), 1)]
    for field, value in take.items():
        if field in META:
            continue
        values = value if isinstance(value, list) else [value]
        for i, item in enumerate(values, 1):
            frame = item[1] if field == "notes" else item
            if type(frame) is not int or not take["start"] <= frame < take["start"] + take["frames"]:
                raise ValueError(f"{take['name']} 的 {field} 动作帧无效 {frame}")
            points.append(((frame - take["start"]) * FRAME, f"{take['name']}.{field}[{i}]"))
    return sorted(points)


def reference(take):
    name = take["name"]
    folder = "sound" if name.startswith("motifs/") else "music"
    source, rate = sf.read(CINEMA / folder / (name + ".ogg"))
    ref = signal.resample_poly(source, RATE, rate)
    if not 0 <= take["frames"] * FRAME - len(ref) < (FRAME if folder == "sound" else 1):
        raise ValueError(f"{name} 音源长度与帧表不符")
    return ref


def remove_speech(actual, take, cuts):
    # 银币、剪刀和厨房里远听的杯声都可能被对白盖住。只消去与母带同相且增益
    # 符合对白轨的声音，未知语种时分别尝试两版干声，不动拟音的时间位置。
    for cut in cuts:
        if not cut["voice"]:
            continue
        start = (cut["start"] + cut["lead"] - take["start"]) * FRAME
        if start >= len(actual) or start + max(cut["length"], cut["length_en"]) * FRAME <= 0:
            continue
        for folder in ("voice", "voice/en"):
            source, rate = sf.read(CINEMA / folder / (cut["voice"] + ".ogg"))
            voice = signal.resample_poly(source, RATE, rate)
            a, b = max(start, 0), min(start + len(voice), len(actual))
            if a >= b:
                continue
            clip = voice[a - start:b - start]
            gain = np.dot(clip, actual[a:b]) / max(np.dot(clip, clip), 1e-12)
            if .8 < gain < 1.5:
                actual[a:b] -= gain * clip
                break


def measure(master, take, cuts):
    name = take["name"]
    ref = reference(take)
    master.seek(take["start"] * FRAME)
    actual = master.read(len(ref))
    if name == "keys":
        # 钢琴左右不等量，用差声道剔除居中的对白。
        ref = ref[:, 1] - ref[:, 0]
        actual = actual[:, 1] - actual[:, 0]
    else:
        actual = actual.mean(axis=1)
        remove_speech(actual, take, cuts)
    points = actions(take)
    if not points:
        raise ValueError(f"{name} 无动作帧")
    failures = []
    for index, (at, label) in enumerate(points):
        frame = take["start"] + at / FRAME
        # 只匹配本次动作的前沿，第二下敲门不能由第一下替代。
        next_at = points[index + 1][0] if index + 1 < len(points) else len(ref)
        span = 14400 if name.startswith("motifs/") else 6000
        window = slice(max(0, at - 1000), min(next_at, at + span))
        # 一阶差分削弱低频配乐，保留刀刃、纸边和木门的瞬态。
        a, b = np.diff(actual[window]), np.diff(ref[window])
        if b.size < FRAME or np.linalg.norm(b) < 1e-6:
            raise ValueError(f"{label} 第 {frame} 帧音源无有效起音")
        lag = int(signal.correlate(a, b, method="fft").argmax()) - len(b) + 1
        gain = np.dot(a, b) / np.dot(b, b)
        match = np.dot(a, b) / max(np.linalg.norm(a) * np.linalg.norm(b), 1e-12)
        print(f"{label} 第 {frame} 帧，偏移 {lag} 样点，相关度 {match:.4f}，增益 {gain:.3f}")
        if not (abs(lag) <= 2 and match > .70 and take["speech_gain"] <= gain <= take["gain"] * 1.4):
            failures.append(f"{label} 第 {frame} 帧")
    return failures


def check(path):
    cuts = json.loads((CINEMA / "cut.json").read_text(encoding="utf8"))["cuts"]
    takes = json.loads((CINEMA / "music/foley.json").read_text(encoding="utf8"))
    keys = json.loads((CINEMA / "mixing/arrangement.json").read_text(encoding="utf8"))["keys"]
    takes.append(dict(name="keys", **keys))
    counts = Counter()
    for take in takes:
        counts[take["name"]] += len(actions(take))
    for name, n in (("paper_cut", 3), ("latch", 1), ("visitor", 2), ("keys", 3),
                    ("motifs/wrong_keys", 6), ("motifs/heel", 9), ("motifs/chimes", 10),
                    ("motifs/contrast", 4), ("motifs/strike", 2), ("motifs/sleeve", 2),
                    ("motifs/brass", 2), ("motifs/chair", 1), ("motifs/roll", 1), ("motifs/turn_key", 1)):
        if counts.get(name) != n:
            raise ValueError(f"{name} 应有 {n} 次动作，实有 {counts.get(name, 0)} 次")
    with sf.SoundFile(path) as master:
        if master.samplerate != RATE or master.channels != 2:
            raise ValueError("需要 48 kHz 双声道母带")
        failures = [issue for take in takes for issue in measure(master, take, cuts)]
    if failures:
        raise ValueError("未通过波形核对 " + "、".join(failures))
    print(f"通过 {sum(counts.values())} 次道具与钢琴动作核对")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("master", type=Path)
    check(parser.parse_args().master)
