"""把剧本、对白和镜头按 30 帧时基剪成一条确定时间线。离线制作，无运行期依赖。"""
import argparse
import concurrent.futures
import json
import math
from rhythm import arrange, SCENES
from pathlib import Path
import subprocess
import wave

ROOT = Path(__file__).resolve().parents[3]
SCRIPTS = ROOT / "tools/cinema/script"
CINEMA = ROOT / "game/cinema"
FPS = 30
TARGET = FPS * 1800
CAST = {
    "D": ("detective", "罗伊", "侦探"), "B": ("butler", "马丁", "管家"),
    "P": ("pianist", "艾琳", "钢琴师"), "O": ("host", "维克多", "庄园主人"),
    "W": ("writer", "科尔", "作家"), "R": ("merchant", "费恩", "出版商"),
    "L": ("maid", "露西", "女佣"), "C": ("cook", "贝拉", "厨师"),
    "M": ("doctor", "格林", "医生"), "N": ("nurse", "安娜", "护士"),
    "A": ("old_lady", "玛莎", "姨妈"), "H": ("hunter", "哈特", "猎人"),
    "G": ("gardener", "老乔", "园丁"),
}
VIEWS = "snow gate door clock keys fire kitchen dinner study engine wheel still blackout court salon hall merchant window trail".split()
DETAILS = "disc scratch tea packet menu book draft weight case".split()
SHOTS = "talk enter hold wide side".split()
SCORES = "snow hearth blackout doubt danger truth".split()
SOUNDS = "cut shiver recall knock needle thud glass dull blow".split()


def write(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")


def parse():
    chapters, scenes, cuts = [], [], []
    takes = {}
    for c in range(8):
        prefix = f"{c+1:02d}"
        for raw in (SCRIPTS / f"{prefix}.txt").read_text(encoding="utf-8-sig").splitlines():
            raw = raw.strip()
            if not raw or raw.startswith("//"):
                continue
            left, _, text = raw.partition("|")
            text = text.strip()
            parts = left.split()
            head = parts[0]
            if head == "#":
                assert len(chapters) == c and text
                chapters.append(dict(title=left[1:].strip(), stamp=text, index=len(cuts)))
                continue
            if head == "@":
                _, place, order, hour, music = parts
                assert 2 <= len(set(order)) == len(order) <= 4 and music in SCORES
                scenes.append(dict(key=SCENES[len(scenes)][0], place=place, actors=[CAST[k][0] for k in order],
                                   time=round(3600 * float(hour)), score=music, stamp=text, index=len(cuts)))
                continue
            line = dict(chapter=c, scene=len(scenes)-1, shot=parts[1], id="", speaker="", peer="",
                        text=text, voice="", lead=0, length=0, mouth="", action="still", mood="calm",
                        record=False, vo=False, card="", sfx="", offset=0, duration=0)
            if head.startswith("-"):
                line["duration"] = round(-float(head) * FPS)
                for flag in parts[2:]:
                    if flag in ("opening", "chapter", "ending"):
                        line["card"] = flag
                    elif flag in SOUNDS:
                        line["sfx"] = flag
                    elif flag in ("strike", "shove", "flee", "blackout"):
                        line["action"] = flag
                        if flag in ("strike", "shove"):
                            line.update(sfx="blow", offset=17)
                    else:
                        raise ValueError(raw)
                if line["sfx"] == "needle" and line["shot"] == "prop:scratch":
                    line["offset"] = max(0, round(.53 * line["duration"] - .458 * FPS))
                if line["sfx"] == "knock":
                    # 管家得走到门前才能敲门。重述和供述从同一动作的后半截切入。
                    line["offset"] = {0: 42, 1: 24, 7: 12}[c]
            else:
                code, = [flag[3:] for flag in parts if flag.startswith("id:")]
                assert code.startswith(prefix + "_") and len(code) == 6, raw
                who, _, other = head.partition(">")
                line.update(id=code, voice=code, speaker="vera" if who == "V" else CAST[who][0], mood=parts[2], action=parts[3],
                            record="record" in parts, vo="vo" in parts or "record" in parts)
                if other:
                    line["peer"] = CAST[other][0]
                if not line["vo"]:
                    assert who in order and other in order and who != other, raw
                assert text and line["mood"] in "calm low warm sharp afraid sad think firm shock".split(), raw
                if line["record"]:
                    line["voice"] = takes.setdefault((who, text), code)
            shot = line["shot"]
            assert shot in SHOTS or shot.removeprefix("view:") in VIEWS or shot.removeprefix("prop:") in DETAILS, raw
            line["door"] = line["id"] == "01_001"
            line["gramophone"] = (line["record"] and not line["door"]) or line["speaker"] == "vera"
            line["foley"] = ""
            if line["sfx"] in ("knock", "glass", "dull"):
                line["foley"], line["sfx"] = line["sfx"], ""
            cuts.append(line)
    assert len(chapters) == 8 and set(x["speaker"] for x in cuts if x["speaker"] and x["speaker"] != "vera") == {v[0] for v in CAST.values()}
    ids = [x["id"] for x in cuts if x["id"]]
    assert len(ids) == len(set(ids)) and len(scenes) == len(SCENES)
    return dict(fps=FPS, frames=TARGET, title="乌木庄园 · 雪夜回响",
                cast={v[0]: dict(name=v[1], role=v[2]) for v in CAST.values()},
                chapters=chapters, scenes=scenes, cuts=cuts)

def encode(code, directory, compress, language):
    import numpy as np
    path = directory / code[:2] / (code + ".wav")
    with wave.open(str(path)) as source:
        assert (source.getnchannels(), source.getsampwidth(), source.getframerate()) == (1, 2, 24000)
        audio = np.frombuffer(source.readframes(source.getnframes()), dtype="<i2").astype(np.float32)
    block = 24000 // FPS
    frames = math.ceil(len(audio) / block)
    energy = np.pad(audio, (0, frames * block - len(audio))).reshape(frames, block)
    level = np.sqrt(np.mean(energy ** 2, axis=1))
    top = max(np.percentile(level, 87), 1800.)
    envelope = np.clip((level - .036 * top) / top, 0, 1) ** .64
    envelope = np.convolve(envelope, [.15, .72, .13], mode="same")
    if compress:
        output = CINEMA / "voice" / language / (code + ".ogg")
        subprocess.run(["ffmpeg", "-v", "error", "-nostdin", "-y", "-i", str(path),
                        "-map_metadata", "-1", "-c:a", "libvorbis", "-q:a", "4",
                        "-fflags", "+bitexact", "-flags:a", "+bitexact", str(output)],
                       check=True, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
    return frames, "".join(str(x) for x in np.rint(9 * envelope).astype(int))


def edit(data, wav, english, compress):
    scenes, cuts = data["scenes"], data["cuts"]
    (CINEMA / "voice" / "en").mkdir(parents=True, exist_ok=True)
    voices = sorted(set(c["voice"] for c in cuts if c["voice"]))
    with concurrent.futures.ThreadPoolExecutor(max_workers=5) as pool:
        zh = dict(zip(voices, pool.map(lambda code: encode(code, wav, compress, ""), voices)))
        en = dict(zip(voices, pool.map(lambda code: encode(code, english, compress, "en"), voices)))
    for cut in cuts:
        voice = cut["voice"]
        cut["length"], cut["mouth"] = zh.get(voice, (0, ""))
        cut["length_en"] = en.get(voice, (0, ""))[0]
    arrange(data)
    translations = CINEMA.parent / "locale" / "en"
    for i in range(1, 9):
        keys = [x["id"] for x in cuts if x["chapter"] == i-1 and x["id"]]
        book = json.loads((translations / "lines" / f"{i:02}.json").read_text(encoding="utf-8-sig"))
        assert keys == list(book) and all(book.values()), f"第 {i} 章字幕与对白不匹配"
    write(translations / "mouth.json", {k: value[1] for k, value in en.items()})
    seen = set()
    now = 0
    previous_score = None
    outage = None
    for i, cut in enumerate(cuts):
        scene = scenes[cut["scene"]]
        if i == scene["index"]:
            scene["start"] = now
        if i == data["chapters"][cut["chapter"]]["index"]:
            data["chapters"][cut["chapter"]]["start"] = now / FPS
        if previous_score != scene["score"]:
            previous_score = scene["score"]
            score_start = now
        if cut["chapter"] == 7 and scene["place"] == "piano":
            # 让片尾音乐的最后一个音符恰好落在片尾字幕上。
            score_start = TARGET - 3006
        if cut["sfx"] == "cut":
            outage = cut["scene"]
        if cut["scene"] == outage:
            # 同一场楼梯问话横跨停电，跳到后半段也必须停机。
            cut["world_time"] = 48 * 3600
        if i == 212:
            cut["world_time"] = 76 * 3600
        elif i == 213:
            cut["world_time"] = 76 * 3600 + 600
        elif 232 <= i <= 238:
            cut["world_time"] = 80 * 3600 + 600
        elif 254 <= i <= 262:
            cut["world_time"] = 98 * 3600 + 600
        ambience = "blackout" if cut.get("world_time", scene["time"]) >= 48 * 3600 else "hall"
        cut["ambience_base"] = ambience
        if scene["place"] == "kitchen":
            ambience = "steam"
        elif scene["place"] in ("hearth", "dinner"):
            ambience = "hearth"
        outside = scene["place"] in ("gate", "court") or (scene["place"] == "arch" and cut["chapter"] == 5)
        if outside or cut["shot"] in ("view:trail", "view:snow", "view:window", "view:gate"):
            ambience = "winter" if scene["time"] < 152 * 3600 else "quiet"
        elif cut["shot"] in ("view:engine", "view:wheel") and scene["time"] < 48 * 3600:
            ambience = "engine"
        elif scene["place"] in ("sick", "study", "merchant", "salon"):
            ambience = "quiet"
        introduce = (cut["speaker"] and cut["speaker"] not in seen and not cut["vo"]
                     and cut["shot"] in ("talk", "enter"))
        cut.update(start=now, score=scene["score"], score_start=score_start,
                   ambience=ambience, intro=cut["speaker"] if introduce else "")
        if introduce:
            seen.add(cut["speaker"])
        now += cut["duration"]
        if cut["shot"] == "enter":
            # 入场前不显示后来者，入场后留在同一站位。时间直接跳至中段时也保持一致。
            scene.setdefault("arrivals", {})[cut["speaker"]] = cut["start"]
    assert now == TARGET and seen == set(data["cast"]), set(data["cast"])-seen
    from weather import insert
    insert(data)
    from score_map import build
    build(data, CINEMA)
    count = sum(bool(c["voice"]) for c in cuts)
    print(f"{len(cuts)} cues / {len(scenes)} scenes / {count} lines / {len(voices)} takes")
    print(f"voice {sum(c['length'] for c in cuts) / FPS:.2f}s, "
          f"silence {sum(c['duration'] for c in cuts if not c['voice'])/FPS:.2f}s, "
          f"breaths {sum(c['duration']-c['length'] for c in cuts if c['voice'])/count/FPS:.2f}s per line")
    print("seconds", [round(c["start"], 2) for c in data["chapters"]])


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("--dialogues", type=Path, help="输出每章的配音清单")
    args.add_argument("--wav", type=Path, help="包含 01 至 08 目录的录音根目录")
    args.add_argument("--english", type=Path, help="英文母带目录，编号与中文对应")
    args.add_argument("--timing-only", action="store_true", help="使用已有语音资源，只更新剪辑时间")
    params = args.parse_args()
    film = parse()
    if params.dialogues:
        params.dialogues.mkdir(parents=True, exist_ok=True)
        for i in range(8):
            write(params.dialogues / f"dialogue{i+1:02d}.json",
                  [{key: c[key] for key in ("id", "speaker", "text")} for c in film["cuts"]
                   if c["chapter"] == i and c["id"]])
    if params.wav:
        if not params.english:
            args.error("装配需要 --english 指定英文母带目录")
        edit(film, params.wav, params.english, not params.timing_only)
        write(CINEMA / "cut.json", film)
    if not (params.wav or params.dialogues):
        args.error("请指定 --dialogues 或 --wav")


if __name__ == "__main__":
    main()
