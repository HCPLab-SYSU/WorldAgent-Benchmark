"""逐句生成英文角色的 24 kHz 单声道干声。"""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from hashlib import sha256
import inspect
import json
import os
from pathlib import Path
import re
import sys
import wave

for var in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[var] = "1"

import numpy as np
import onnxruntime as ort
from pronounce import LEXICON, LEXICON_SHA256, load, phones

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent.parent / "production"))
from render import FILES, RATE, condition, digest, write_json

CAST = {
    "detective": ("zm_033", 0.98), "writer": ("zm_037", 1.00),
    "butler": ("zm_080", 1.07), "pianist": ("zf_022", 0.96),
    "merchant": ("zm_050", 0.97), "old_lady": ("zf_019", 1.04),
    "doctor": ("zm_025", 0.99), "nurse": ("zf_039", 1.00),
    "maid": ("af_maple", 0.93), "cook": ("zf_040", 1.02),
    "hunter": ("zm_014", 0.97), "gardener": ("zm_056", 1.02),
    "host": ("zm_031", 0.97), "vera": ("bf_vale", 0.93),
}
MASTER, REPRISE = "01_001", "04_026"
# 极短的呼唤容易在末尾产生多余音节。给合成器补一句引导词，按试音标出的
# 10 毫秒边界保留原句，舍弃引导词和个别音色冗长的前置底噪。
SHORT = {
    "Never mind.": (0, 103), "The whole line?": (0, 102), "Roy?": (0, 57),
    "Joe did it? When?": (0, 134), "And Cole?": (0, 94),
    "And the last note?": (0, 123), "Whose name?": (0, 87),
    "Enough.": (0, 68), "Roy. You promised.": (0, 122),
    "Liar!": (45, 102), "Brother?": (0, 65), "Roy.": (44, 103),
    "Of course.": (0, 75), "One more line.": (0, 107),
}


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def dialogue(args):
    if args.cuts:
        cuts = read(args.cuts)["cuts"]
    else:
        from assemble import parse
        cuts = parse()["cuts"]
    rows = {c["id"]: c for c in cuts if c.get("id")}
    lines = {}
    for chapter in args.chapters:
        english = read(args.lines / f"{chapter}.json")
        ids = {i for i in rows if i[:2] == chapter}
        if not ids or ids != set(english):
            raise ValueError(f"第 {chapter} 章台本编号不匹配 {sorted(ids ^ set(english))}")
        lines.update(english)
    takes = {}
    for code, text in lines.items():
        row = rows[code]
        voice = row["voice"]
        if not re.fullmatch(r"[0-9]{2}_[0-9]{3}", voice):
            raise ValueError(f"无效录音编号 {voice!r}")
        if voice != code:
            other = read(args.lines / f"{voice[:2]}.json")[voice]
            if other != text or row["speaker"] != rows[voice]["speaker"]:
                raise ValueError(f"{code} 与原声 {voice} 的台词或角色不同")
        takes[voice] = (rows[voice], text)
    if REPRISE in takes:
        if MASTER not in takes:
            takes[MASTER] = (rows[MASTER], read(args.lines / "01.json")[MASTER])
        src, excerpt = takes[MASTER], takes[REPRISE]
        if src[0]["speaker"] != excerpt[0]["speaker"] or not src[1].endswith(excerpt[1]):
            raise ValueError("唱片重复部分必须与原声的角色、结尾完全相同")
    return takes


def plan(model, takes):
    for name, expected in {**FILES, LEXICON: LEXICON_SHA256}.items():
        if digest(model / name) != expected:
            raise ValueError(f"模型包文件 {name} 与指定版本不符")
    lexicon = load(model)
    vocab = {c: int(n) for c, n in (line.rsplit(" ", 1) for line in
             (model / "tokens.txt").read_text(encoding="utf8").splitlines())}
    result = {}
    for code, (row, text) in takes.items():
        name, speed = CAST[row["speaker"]]
        parts = [text]
        pause = 0
        if code == "01_051":
            parts = text.split("… ")
            pause = 1.20
        if code == "08_009":
            parts = text.replace("! ", "!|", 1).replace(", ", ",|", 1).split("|")
            pause = .20
        tokens = []
        for part in parts:
            try:
                clip = SHORT.get(part)
                ps = phones(part, lexicon)
                if clip:
                    ps += " " + phones("Please come back.", lexicon)
            except ValueError as error:
                raise ValueError(f"{code} {error}") from error
            if not 1 <= len(ps) <= 510 or set(ps) - vocab.keys():
                raise ValueError(f"{code} 音素长度 {len(ps)}，未识别字符 {set(ps) - vocab.keys()}")
            tokens.append(([vocab[i] for i in ps], clip))
        speed *= {"sharp": 1.03, "afraid": 1.02, "sad": 0.96, "low": 0.98}.get(row.get("mood"), 1)
        result[code] = (row["speaker"], name, speed, text, tokens, pause)
    return result


def bounds(pcm):
    block = RATE // 100
    samples = pcm[:len(pcm) // block * block].astype(float).reshape(-1, block)
    levels = np.sqrt(np.mean(samples ** 2, axis=1))
    active = np.flatnonzero(levels >= 100)
    return int(active[0]) * block, int(active[-1] + 1) * block, levels


class Studio:
    def __init__(self, model):
        opts = ort.SessionOptions()
        opts.intra_op_num_threads = opts.inter_op_num_threads = 1
        opts.add_session_config_entry("session.intra_op.allow_spinning", "0")
        self.engine = ort.InferenceSession(str(model / "model.onnx"), opts,
                                           providers=["CPUExecutionProvider"])
        info = self.engine.get_modelmeta().custom_metadata_map
        self.names = info["speaker_names"].split(",")
        self.styles = np.memmap(model / "voices.bin", dtype="<f4", mode="r").reshape(-1, 510, 256)
        if int(info["sample_rate"]) != RATE or len(self.styles) != len(self.names):
            raise ValueError("音色表或采样率不匹配")

    def synthesise(self, spec):
        _, name, speed, _, tokens, pause = spec
        pcm = np.empty(0, dtype="<i2")
        onsets = []
        for ids, clip in tokens:
            inputs = {
                "tokens": np.array([[0, *ids, 0]], dtype=np.int64),
                "style": self.styles[self.names.index(name), len(ids)-1:len(ids)],
                "speed": np.array([speed], dtype=np.float32),
            }
            chunk = condition(self.engine.run(["audio"], inputs)[0].ravel(), None)
            if clip:
                a, b = (i * RATE // 100 for i in clip)
                if b >= len(chunk):
                    raise ValueError("短句边界与录音不匹配")
                chunk = chunk[a:b].copy()
                n = RATE // 50
                chunk[:n] = chunk[:n] * np.linspace(0, 1, n)
                chunk[-n:] = chunk[-n:] * np.linspace(1, 0, n)
                chunk = np.pad(chunk, (0, RATE // 8))
            start, end, _ = bounds(chunk)
            if onsets:
                gap = max(0, stop + round(RATE * pause) - len(pcm) - start)
                pcm = np.pad(pcm, (0, gap))
            onsets.append(len(pcm) + start)
            stop = len(pcm) + end
            pcm = np.concatenate((pcm, chunk))
        return pcm, {"onsets": onsets}


def excerpt(pcm):
    # 取中部最长停顿，保留第二句词首之前 70 毫秒。
    quiet = bounds(pcm)[2] < 100
    quiet[:int(len(quiet) * .32)] = quiet[int(len(quiet) * .70):] = False
    edges = np.diff(np.r_[0, quiet, 0].astype(int))
    starts, ends = np.flatnonzero(edges == 1), np.flatnonzero(edges == -1)
    if len(starts) == 0 or max(ends - starts) < 10:
        raise ValueError("未找到唱片中部的句间停顿，请重新校对")
    k = np.argmax(ends - starts)
    pos = int(ends[k] - 7) * (RATE // 100)
    return pcm[pos:], {"parent": MASTER, "sample_offset": pos}


def save(path, pcm):
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_suffix(".part")
    with wave.open(str(temp), "wb") as out:
        out.setparams((1, 2, RATE, 0, "NONE", "not compressed"))
        out.writeframes(pcm.tobytes())
    temp.replace(path)


def bake(args, specs):
    folder = args.output
    folder.mkdir(parents=True, exist_ok=True)
    manifest = folder / ".speech.json"
    cache = read(manifest) if manifest.exists() else {}
    version = digest(Path(__file__)) + inspect.getsource(condition)
    paths = {code: folder / code[:2] / f"{code}.wav" for code in specs}

    def fingerprint(code):
        data = [version, specs[code]]
        if code == REPRISE:
            data.append(cache[MASTER]["sha256"])
        return sha256(json.dumps(data).encode()).hexdigest()

    def pending(code):
        old = cache.get(code, {})
        return (old.get("source") != fingerprint(code) or not paths[code].is_file()
                or digest(paths[code]) != old.get("sha256"))

    def put(code, pcm, meta):
        save(paths[code], pcm)
        seconds = round(len(pcm) / RATE, 6)
        cache[code] = dict(source=fingerprint(code), sha256=digest(paths[code]),
                           seconds=seconds, speaker=specs[code][0], **meta)
        write_json(manifest, cache)
        print(f"{code} {seconds:.3f}s", flush=True)

    todo = [code for code in specs if code != REPRISE and pending(code)]
    print(f"{len(specs)} 条录音，需合成 {len(todo)} 条", flush=True)
    if todo:
        studio = Studio(args.model)
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            work = {pool.submit(studio.synthesise, specs[code]): code for code in todo}
            for future in as_completed(work):
                put(work[future], *future.result())
    if REPRISE in specs and pending(REPRISE):
        with wave.open(str(paths[MASTER]), "rb") as src:
            pcm = np.frombuffer(src.readframes(src.getnframes()), dtype="<i2")
        put(REPRISE, *excerpt(pcm))
    write_json(folder / "durations.json", {k: cache[k]["seconds"] for k in specs})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--model", required=True, type=Path)
    parser.add_argument("--lines", type=Path, default=ROOT / "game/locale/en/lines")
    parser.add_argument("--cuts", type=Path, help="指定含 cuts 的 JSON，默认解析最新剧本")
    parser.add_argument("--chapters", nargs="+", default=[f"{n:02}" for n in range(1, 9)],
                        choices=[f"{n:02}" for n in range(1, 9)])
    parser.add_argument("--jobs", type=int, default=5, choices=range(1, 6))
    parser.add_argument("--check", action="store_true", help="仅检查台本、词典和模型包")
    args = parser.parse_args()
    specs = plan(args.model, dialogue(args))
    if args.check:
        print(f"台本和词典通过，共 {len(specs)} 条录音")
    else:
        bake(args, specs)


if __name__ == "__main__":
    main()
