"""将中文对白清单逐句渲染成 24 kHz 单声道 WAV。运行时无需联网。"""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from hashlib import sha256
import json
from pathlib import Path
import re
import time
import wave

import numpy as np
import onnxruntime as ort
import pyloudnorm
from scipy.signal import butter, sosfilt


RATE = 24000
# 音色名称对应 ONNX 元数据 speaker_names。速度按每个原声的自然语速调整。
CAST = {
    "detective": ("zm_033", 1.01),
    "writer": ("zm_037", 1.07),
    "butler": ("zm_080", 1.04),
    "pianist": ("zf_022", 1.02),
    "merchant": ("zm_050", 1.08),
    "old_lady": ("zf_019", 0.96),
    "doctor": ("zm_025", 1.03),
    "nurse": ("zf_039", 1.09),
    "maid": ("zf_003", 1.00),
    "cook": ("zf_040", 1.04),
    "hunter": ("zm_014", 0.97),
    "gardener": ("zm_056", 1.06),
    "host": ("zm_031", 0.97),
    "vera": ("zf_026", 0.95),
}
FILES = {
    "model.onnx": "99db0bc8fd0c5033d249fe922db16768b71b4a6b26cfd93d206fbf66c76efb5f",
    "voices.bin": "e64a5a581d8c2a350d848f51c3121657cd83aa07ed6109172177345874a7244c",
    "tokens.txt": "931ab2df2400cd65d580a22402024c2347ced8ae9ea300e545144b1aacc48e14",
}


def load_dialogue(path):
    rows = json.loads(path.read_text(encoding="utf-8-sig"))
    if not isinstance(rows, list) or not rows:
        raise ValueError("请提供非空的对白数组")
    readings = json.loads(Path(__file__).with_name("readings.json").read_text(encoding="utf-8-sig"))
    seen = set()
    for row in rows:
        name = row["id"]
        if not re.fullmatch(r"[A-Za-z0-9_-]+", name) or name.lower() in seen:
            raise ValueError(f"无效或重复的台词编号 {name!r}")
        seen.add(name.lower())
        if row["speaker"] not in CAST or not row["text"].strip():
            raise ValueError(f"{name} 缺少有效的说话人或台词")
        # 可选的同音改写只用于校正多音字和停顿，原台词交由字幕层独立处理。
        if "spoken" in row:
            row["text"] = row["spoken"]
        elif name in readings:
            original, spoken = readings[name]
            row["text"] = row["text"].replace(original, spoken)
    return rows


def write_json(path, data):
    temp = path.with_suffix(".tmp")
    temp.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf8")
    temp.replace(path)


def digest(path):
    with path.open("rb") as stream:
        h = sha256()
        while block := stream.read(1024 * 1024):
            h.update(block)
        return h.hexdigest()


def condition(x, short_call):
    """保留齿音与换气，用短淡入淡出处理首尾底噪，不剪句内停顿。"""
    x = sosfilt(butter(2, 48, "highpass", fs=RATE, output="sos"), x)
    block = RATE // 100
    rms = np.sqrt(np.mean(x[:len(x) // block * block].reshape(-1, block) ** 2, axis=1))
    active = np.flatnonzero(rms > max(0.0006, rms.max() * 0.009))
    if len(active) < 6 or not np.isfinite(x).all():
        raise ValueError("合成信号过短、静音或无效")
    x = x[max(0, active[0] - 7) * block:(active[-1] + 15) * block]
    if short_call:
        # 特短的呼唤可能多出尾音。在校对过的停顿区间内找最低能量点收尾。
        onset = int(np.argmax(np.std(x[:len(x)//block*block].reshape(-1, block), axis=1) > rms.max() * .15))
        lo, hi = (onset + offset for offset in short_call)
        energy = np.mean(x[lo * block:hi * block].reshape(-1, block) ** 2, axis=1)
        stop = (lo + 1 + np.argmin(energy)) * block
        x = np.pad(x[:stop], (0, 12 * block))
        x[stop - 4 * block:stop] *= np.linspace(1, 0, 4 * block)
    x[:block] *= np.linspace(0, 1, block)
    x[-3 * block:] *= np.linspace(1, 0, 3 * block)
    loudness = pyloudnorm.Meter(RATE).integrated_loudness(np.pad(x, (0, max(0, 9600 - len(x)))))
    x *= 10 ** ((-20 - loudness) / 20)
    # 少数爆破音会抬高峰值。只对高于 -5 dBFS 的采样做软限幅，最高 -2 dBFS。
    knee, ceiling = 10 ** (-5 / 20), 10 ** (-2 / 20)
    peak = np.abs(x) > knee
    over = np.abs(x[peak]) - knee
    x[peak] = np.sign(x[peak]) * (knee + (ceiling - knee) * np.tanh(over / (ceiling - knee)))
    return np.rint(x * 32767).astype("<i2")


def pause_bounds(pcm):
    """按 1 毫秒分窗，返回最长句内停顿的首样本和后一个短语的首样本。"""
    block = RATE // 1000
    energy = np.std(pcm[:len(pcm)//block*block].reshape(-1, block), axis=1)
    voiced = np.flatnonzero(energy > .001 * 32768)
    if len(voiced) < 2:
        raise ValueError("录音没有足够的有效语音")
    i = np.argmax(np.diff(voiced))
    return (voiced[i] + 1) * block, voiced[i + 1] * block


def save_pcm(dest, pcm):
    temp = dest.with_suffix(".part")
    with wave.open(str(temp), "wb") as out:
        out.setparams((1, 2, RATE, 0, "NONE", "not compressed"))
        out.writeframes(pcm.tobytes())
    temp.replace(dest)
    return {"seconds": round(len(pcm) / RATE, 6), "sha256": digest(dest)}


def reprise(folder, version):
    """唱片跳针的半句话直接来自第一章母带，保留原始响度及所有采样点。"""
    master = folder / "01_001.wav"
    if not master.is_file():
        master = folder.parent / "01" / master.name
    if not master.is_file():
        raise ValueError("请先制作第一章的 01_001.wav，再从母带截取 04_026")
    with wave.open(str(master), "rb") as w:
        if (w.getnchannels(), w.getsampwidth(), w.getframerate()) != (1, 2, RATE):
            raise ValueError("请检查 01_001 的声道数、位深和采样率")
        pcm = np.frombuffer(w.readframes(w.getnframes()), dtype="<i2")
    a, b = pause_bounds(pcm)
    if not 1.8 * RATE < a < b < 2.7 * RATE or b - a < RATE // 10:
        raise ValueError("请复核 01_001 中‘让我’的起音")
    return {"source": sha256((version + digest(master)).encode()).hexdigest(),
            "first_sample": int(b), **save_pcm(folder / "04_026.wav", pcm[b:])}


class Studio:
    def __init__(self, model, threads):
        from misaki.zh import ZHG2P

        for name, expected in FILES.items():
            if digest(model / name) != expected:
                raise ValueError(f"模型文件 {name} 不匹配，请核对版本或重新下载")
        self.g2p = ZHG2P(version="1.1", en_callable=str)
        self.vocab = dict(line.rsplit(" ", 1) for line in
                          (model / "tokens.txt").read_text(encoding="utf8").splitlines())
        opt = ort.SessionOptions()
        opt.intra_op_num_threads = threads
        opt.inter_op_num_threads = 1
        opt.add_session_config_entry("session.intra_op.allow_spinning", "0")
        self.model = ort.InferenceSession(str(model / "model.onnx"), opt,
                                          providers=["CPUExecutionProvider"])
        info = self.model.get_modelmeta().custom_metadata_map
        self.names = info["speaker_names"].split(",")
        self.styles = np.memmap(model / "voices.bin", dtype="<f4", mode="r").reshape(-1, 510, 256)
        if int(info["sample_rate"]) != RATE or len(self.names) != len(self.styles):
            raise ValueError("模型与音色库不匹配")

    def phonemes(self, row):
        text = re.sub(r"[…]+|\.{3,}", "…", row["text"].strip())
        text = re.sub(r"—+", "，", text)
        if re.search("[a-zA-Z]", text):
            raise ValueError(f"{row['id']} 请将外语改写为中文读法")
        row["short_call"] = {
            ("pianist", "罗伊？"): (48, 66),
            ("pianist", "他人呢？"): (66, 71),
            ("pianist", "谁的？"): (45, 51),
            ("pianist", "够了。"): (51, 57),
            ("pianist", "哥哥？"): (48, 54),
            ("pianist", "会啊。"): (43, 50),
            ("writer", "罗伊。"): (44, 51),
            ("vera", "雪一停…"): (82, 97),
            ("pianist", "三分钟整。"): (104, 111),
        }.get((row["speaker"], text))
        if row["speaker"] == "pianist" and text == "罗伊？":
            text += "怎么了？"
        elif row["speaker"] == "vera" and text == "雪一停…":
            text += "我就把路还给你。"
        elif row["speaker"] == "pianist" and text == "三分钟整。":
            text += "爸爸。"
        ps, _ = self.g2p(text)
        # 只校正相邻音节，避免改掉同一行里的“的”或其他助词。
        ps = ps.replace("ㄕ为4/ㄉㄜ5/ㄓㄜ5", "ㄕ为4/ㄉㄜ5/ㄓㄠ2")
        ps = ps.replace("ㄒ压4/ㄓㄜ5/ㄋㄧ3", "ㄒ压4/ㄓㄠ2/ㄋㄧ3")
        ps = ps.replace("ㄊㄤ4/ㄓ我2ㄕㄡ3", "ㄊㄤ4/ㄓㄠ2ㄕㄡ3")
        ps = ps.replace("ㄎ外4/ㄉㄜ5/我3", "ㄎ外4/ㄉㄧ4/我3")
        ps = ps.replace("ㄐ言4/ㄓㄜ5", "ㄐ言4/ㄓㄠ2")
        ps = ps.replace("ㄓ十1ㄐ言4/ㄓㄠ2", "ㄓ十3ㄐ言4/ㄓㄠ2")
        if "教我" in text:
            ps = re.sub(r"ㄐ要4/(我[23])", r"ㄐ要1/\1", ps)
        # “得”表必须时读 děi，两个三声相邻时前一个字变调。
        ps = ps.replace("我3/ㄉㄜ5/ㄗ我4ㄌㄠ2", "我2/ㄉㄟ3/ㄗ我4ㄌㄠ2")
        ps = ps.replace("ㄐ又4/ㄉㄜ5/ㄅㄚ3", "ㄐ又4/ㄉㄟ2/ㄅㄚ3")
        ps = ps.replace("ㄐ又4/ㄉㄜ5/", "ㄐ又4/ㄉㄟ3/")
        ps = ps.replace("ㄊ言1/ㄉㄜ5/ㄌㄠ2ㄈㄢ2", "ㄊ言1/ㄉㄟ3/ㄌㄠ2ㄈㄢ2")
        ps = ps.replace("ㄓ十3ㄉㄜ5/ㄗㄡ3", "ㄓ十3ㄉㄜ2/ㄗㄡ3")
        ps = re.sub(r"ㄓㄠ3(/?)ㄓㄜ5", r"ㄓㄠ3\1ㄓㄠ2", ps)
        ps = ps.replace("ㄕ为4ㄅㄨ5ㄓㄜ5", "ㄕ为4ㄅㄨ5ㄓㄠ2")
        unknown = set(ps) - self.vocab.keys()
        if unknown or not 1 <= len(ps) <= 510 or not any(i in ps for i in "12345"):
            raise ValueError(f"{row['id']} 音素长度 {len(ps)}，未识别字符 {unknown}")
        return ps

    def record(self, row, ps, dest):
        name, speed = CAST[row["speaker"]]
        # 长台词容易越说越快，按模型作者的中文示例降低语速。
        speed *= 1 - min(0.2, max(0, len(ps) - 83) / 500)
        if "！" in row["text"]:
            speed *= 1.045
        elif "…" in row["text"]:
            speed *= 0.975
        tokens = np.array([[0, *(int(self.vocab[p]) for p in ps), 0]], dtype=np.int64)
        args = {"tokens": tokens, "style": self.styles[self.names.index(name), len(ps)-1:len(ps)],
                "speed": np.array([speed], dtype=np.float32)}
        pcm = condition(self.model.run(["audio"], args)[0].ravel(), row["short_call"])
        if row["id"] == "01_051" and row["text"] == "马丁，给爸爸换壶热的……。算了。":
            # 只延长“热的”和“算了”间的静音，保留同一次表演的尾音、语调与换气。
            a, b = pause_bounds(pcm)
            if not 1.9 * RATE < a < b < 2.7 * RATE or b-a < RATE // 10:
                raise ValueError("请核对艾琳改口处的停顿")
            mid = (a + b) // 2
            pcm = np.concatenate([pcm[:mid], np.zeros(31200 - (b-a), dtype="<i2"), pcm[mid:]])
        return save_pcm(dest, pcm)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("dialogue", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--model", type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=4, help="同时渲染的句数")
    parser.add_argument("--threads", type=int, default=1, help="ONNX 算子线程数")
    args = parser.parse_args()
    if min(args.jobs, args.threads) < 1:
        parser.error("线程和并发数须为正整数")
    start = time.monotonic()
    # 这三次回放在剪辑表中都指向 01_001。若后来改词或换人，则正常另录。
    rows = [row for row in load_dialogue(args.dialogue)
            if not (row["id"] in {"04_025", "07_028", "08_024"}
                    and row["speaker"] == "host"
                    and row["text"] == "马丁，把茶端下去吧。让我一个人待一会儿。")]
    folder = args.output
    folder.mkdir(parents=True, exist_ok=True)
    manifest = folder / ".speech.json"
    cache = json.loads(manifest.read_text(encoding="utf8")) if manifest.exists() else {}
    # 指纹不保存对白原文。中断后仅复用文本、角色、渲染版本和音频均匹配的文件。
    version = digest(Path(__file__))
    todo = []
    need_reprise = False
    for row in rows:
        key = row["id"]
        if (key, row["speaker"], row["text"]) == ("04_026", "host", "让我一个人待一会儿。"):
            need_reprise = True
            continue
        path = folder / f"{key}.wav"
        record = cache.get(key, {})
        fingerprint = sha256(f"{version}\0{row['speaker']}\0{row['text']}".encode()).hexdigest()
        if (record.get("source") != fingerprint or not path.exists()
                or record.get("sha256") != digest(path)):
            todo.append((row, path, fingerprint))

    print(f"待渲染 {len(todo)} / {len(rows)} 句", flush=True)
    if todo:
        studio = Studio(args.model, args.threads)
        work = [(row, studio.phonemes(row), path, fp) for row, path, fp in todo]
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            futures = {pool.submit(studio.record, row, ps, path): (row["id"], fp)
                       for row, ps, path, fp in work}
            for index, future in enumerate(as_completed(futures), 1):
                key, fp = futures[future]
                try:
                    cache[key] = {"source": fp, **future.result()}
                except Exception as error:
                    raise RuntimeError(f"{key} 合成失败") from error
                write_json(manifest, cache)
                print(f"{index}/{len(work)} {key} {cache[key]['seconds']:.3f}s", flush=True)
    if need_reprise:
        cache["04_026"] = reprise(folder, version)
        write_json(manifest, cache)
    durations = {row["id"]: cache[row["id"]]["seconds"] for row in rows}
    write_json(folder / "durations.json", durations)
    print(f"合计 {sum(durations.values()):.2f} 秒，耗时 {time.monotonic() - start:.2f} 秒")


if __name__ == "__main__":
    main()
