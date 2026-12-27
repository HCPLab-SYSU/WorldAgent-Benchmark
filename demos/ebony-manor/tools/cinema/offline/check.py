"""核对交付母带或双语 MP4 中每句对白的实际落点，包括留声机和重复出现的台词。"""
import argparse
import json
import subprocess
import tempfile
import wave
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from pathlib import Path

import numpy as np
from scipy import signal

from mix import FPS, FRAME, GAME, RATE, voice_clip


@contextmanager
def soundtrack(path, lang):
    if path.suffix.lower() != ".mp4":
        yield path
        return
    # 依语言标识选轨，不假设中文一定在首轨。完整解码，不能把整片截短后当作首章。
    code = "eng" if lang == "en" else "zho"
    with tempfile.TemporaryDirectory(prefix="ebony-speech-") as tmp:
        wav = Path(tmp) / "voice.wav"
        subprocess.run(["ffmpeg", "-nostdin", "-n", "-v", "error", "-xerror", "-i", str(path),
                        "-map", f"0:a:m:language:{code}",
                        "-c:a", "pcm_s24le", str(wav)], check=True,
                       creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
        yield wav


def read_pcm24(source, start, count):
    source.setpos(start)
    data = np.frombuffer(source.readframes(count), dtype=np.uint8).reshape(-1, 2, 3)
    signed = (data[:, :, 2].astype(np.int32) << 24) | (data[:, :, 1].astype(np.int32) << 16)
    signed |= data[:, :, 0].astype(np.int32) << 8
    return signed.mean(axis=1) / 2 ** 31


def measure(source, row, reference):
    at = (row["start"] + row["lead"]) * FRAME
    margin = min(FRAME, at, source.getnframes() - at - len(reference))
    if margin < 0:
        raise ValueError(f"语音越界 {row['voice']}")
    actual = read_pcm24(source, at - margin, len(reference) + 2 * margin)
    correlation = signal.correlate(actual, reference, mode="valid", method="fft")
    best = np.argmax(correlation)
    same = actual[best:best + len(reference)]
    similarity = correlation[best] / (np.linalg.norm(same) * np.linalg.norm(reference))
    return int(best - margin), float(similarity)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("master", type=Path)
    parser.add_argument("--game", type=Path, default=GAME)
    parser.add_argument("--lang", choices=("zh", "en"), default="zh", help="配音语言，默认中文")
    parser.add_argument("--opening", action="store_true", help="仅检查独立第一章的对白与片长")
    parser.add_argument("--cut", type=Path, help="默认读取 game/cinema/cut.json")
    args = parser.parse_args()
    cinema = args.game / "cinema"
    plan = json.loads((args.cut or cinema / "cut.json").read_text(encoding="utf-8-sig"))
    frames = round(plan["chapters"][1]["start"] * FPS) if args.opening else plan["frames"]
    rows = [row for row in plan["cuts"] if row["voice"] and row["start"] < frames]

    def load(row):
        return voice_clip(row, cinema, args.lang)[:, 0]

    with (soundtrack(args.master, args.lang) as wav,
          wave.open(str(wav), "rb") as source, ThreadPoolExecutor(3) as pool):
        # MP4 解码后的最后一个 AAC 包可能含少量补零。母带须精确到采样。
        trailing = source.getnframes() - frames * FRAME
        padding = 1023 if args.master.suffix.lower() == ".mp4" else 0
        if ((plan["fps"], source.getframerate(), source.getsampwidth(), source.getnchannels())
                != (FPS, RATE, 3, 2) or not 0 <= trailing <= padding):
            raise ValueError("母带的时间基准、格式或总长不匹配")
        results = []
        for row, voice in zip(rows, pool.map(load, rows)):
            lag, match = measure(source, row, voice)
            if abs(lag) > 2 or not .75 <= match <= 1.001:
                raise ValueError(f"{row['voice']} 第 {row['start']} 帧，偏移 {lag} 个样点，相关度 {match:.4f}")
            results.append((abs(lag), match))
        print(f"{args.lang} 核对 {len(rows)} 次对白，最大偏移 {max(x[0] for x in results)} 个样点，"
              f"最低相关度 {min(x[1] for x in results):.4f}")


if __name__ == "__main__":
    main()
