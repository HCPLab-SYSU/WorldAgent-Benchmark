"""对比有、无剪刀和两扇门的同版母带。含新增拟音的整片检查用 waveforms.py。"""
import json
from pathlib import Path
import sys

import numpy as np
import soundfile as sf
from scipy import signal

ROOT = Path(__file__).resolve().parents[3]
MUSIC = ROOT / "game/cinema/music"
RATE = 48000
FRAME = RATE // 30


def check(old, new):
    for take in json.loads((MUSIC / "foley.json").read_text(encoding="utf8")):
        if take["name"].startswith("motifs/"):
            continue
        x, rate = sf.read(MUSIC / (take["name"] + ".ogg"))
        reference = signal.resample_poly(x, RATE, rate)
        assert len(reference) == take["frames"] * FRAME
        start = take["start"] * FRAME
        before, rate = sf.read(old, start=start, frames=len(reference))
        after, rate2 = sf.read(new, start=start, frames=len(reference))
        assert rate == rate2 == RATE
        delta = (after - before).mean(axis=1)
        if "snips" in take:
            frames = take["snips"] + [take["paper"]]
        elif "knocks" in take:
            frames = take["knocks"]
        else:
            frames = [take["close"]]
        events = []
        for frame in frames:
            at = (frame - take["start"]) * FRAME
            window = slice(at - FRAME * 3, at + FRAME * 6)
            source, isolated = reference[window], delta[window]
            lag = np.argmax(signal.correlate(isolated, source, method="fft")) - len(source) + 1
            peak = np.argmax(np.abs(isolated)) - FRAME * 3
            corr = np.corrcoef(isolated, source)[0, 1]
            gain = np.dot(isolated, source) / np.dot(source, source)
            print(frame, "偏移", lag, "采样，峰值", round(np.abs(isolated).max(), 4),
                  "增益", round(gain, 3), "相关度", round(corr, 4))
            assert abs(lag) <= 2 and abs(peak) < FRAME and corr > .98
            # 母带固定增益约 +1.8 dB。重复叠放会越过单次增益上界。
            assert take["speech_gain"] * 1.17 < gain < take["gain"] * 1.29
            events.append(np.abs(isolated).max())
        if "snips" in take:
            assert events[2] < min(events[:2])


if __name__ == "__main__":
    check(*sys.argv[1:])
