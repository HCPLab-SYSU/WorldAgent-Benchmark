"""从正式剪辑导出八章 FFmetadata 和跟随所选配音的中英文外挂 SRT。"""
import argparse
import ast
import json
from pathlib import Path
import re

GAME = Path(__file__).resolve().parents[3] / "game"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def timestamp(frame, fps):
    # 分别将绝对起止帧四舍五入到毫秒，避免逐句累积误差。
    seconds, ms = divmod((frame * 1000 + fps // 2) // fps, 1000)
    minutes, seconds = divmod(seconds, 60)
    hours, minutes = divmod(minutes, 60)
    return f"{hours:02}:{minutes:02}:{seconds:02},{ms:03}"


def chapter_name(i, chapter, labels=None):
    if labels:
        return f"Chapter {i + 1}  {labels[chapter['title']]}"
    return f"第{'一二三四五六七八'[i]}章　{chapter['title']}"


def metadata(plan, labels=None):
    cuts, chapters = plan["cuts"], plan["chapters"]
    # 场记号仍指向原演出段，选章则从这个场记号前的第一幅环境画面开始。
    indices = [0] + [i for i, c in enumerate(cuts) if c["card"] == "chapter"]
    if len(indices) != 8 or indices != [ch["index"] for ch in chapters]:
        raise ValueError("章节起点与剪辑索引不符")
    starts = [cuts[i]["start"] for i in indices]
    for space in plan.get("spaces", []):
        if space["before"] in indices:
            i = indices.index(space["before"])
            starts[i] = min(starts[i], space["start"])
    starts.append(plan["frames"])
    result = [";FFMETADATA1"]
    for i, ch in enumerate(chapters):
        if cuts[indices[i]]["chapter"] != i or abs(ch["start"] * plan["fps"] - starts[i]) > 1e-6:
            raise ValueError(f"章节时间不符：{ch['title']}")
        # 播放器的英文选章用间隔号，外挂字幕的章卡仍沿用双空格。
        title = f"Chapter {i + 1} · {labels[ch['title']]}" if labels is not None else chapter_name(i, ch)
        title = re.sub(r"([\\=;#\n])", r"\\\1", title)
        result.extend(("", "[CHAPTER]", f"TIMEBASE=1/{plan['fps']}", f"START={starts[i]}",
                       f"END={starts[i + 1]}", f"title={title}"))
    return "\n".join(result) + "\n"


def segments(game):
    # 直接复用游戏的双语断句常量。只解析字面量，保留英文片段开头的空格。
    source = (game / "cinema/titles/caption.gd").read_text(encoding="utf-8-sig")
    match = re.search(r"^const LINES := (\{.*?^\})", source, re.M | re.S)
    if not match:
        raise ValueError("未找到 caption.gd 中的 LINES，无法校对断句")
    return ast.literal_eval(match[1])


def card_text(plan, cut, labels):
    title = plan["title"]
    if labels:
        title = labels[title]
    if cut["card"] == "opening":
        return title
    if cut["card"] == "ending":
        return (labels["终"] if labels else "终") + "\n" + title
    i = cut["chapter"]
    ch = plan["chapters"][i]
    stamp = labels[ch["stamp"]] if labels else ch["stamp"]
    return chapter_name(i, ch, labels) + "\n" + stamp


def byline(plan, cut, labels):
    # 对应 player.gd 的匿名门后人声及不在 cast 名单内的薇拉。
    if cut["door"]:
        return labels["门后的声音"] if labels else "门后的声音"
    name = "薇拉" if cut["speaker"] == "vera" else plan["cast"][cut["speaker"]]["name"]
    name = labels[name] if labels else name
    if cut["gramophone"]:
        name += " · " + (labels["留声机录音"] if labels else "留声机录音")
    return name


def subtitles(plan, splits, voice, labels=None, lines=None):
    fps = plan["fps"]
    cues = []
    cursor = 0
    # 两表共用绝对帧。空镜只推进时钟，上一句在原演出段结束时即收起。
    timeline = sorted(plan["cuts"] + plan.get("spaces", []), key=lambda c: c["start"])
    for cut in timeline:
        start = cut["start"]
        if start != cursor or cut["duration"] <= 0:
            raise ValueError(f"剪辑不连续：第 {cursor} 帧")
        cursor = start + cut["duration"]
        if cut.get("space"):
            if cut["card"] or cut["voice"] or cut["text"]:
                raise ValueError(f"空镜误带字幕：{cut['space']}")
            continue
        key = cut["id"]
        if cut["card"]:
            parts = [(start, card_text(plan, cut, labels))]
        elif cut["voice"]:
            spoken = start + cut["lead"]
            length = cut["length_en" if voice == "en" else "length"]
            if not start <= spoken < spoken + length <= cursor:
                raise ValueError(f"配音超出镜头：{key}")
            prefix = byline(plan, cut, labels) + (": " if labels else "：")
            text = lines[key] if labels else cut["text"]
            if key in splits:
                visible = ""
                parts = []
                for zh, en, frame_zh, frame_en in splits[key]:
                    offset = frame_en if voice == "en" else frame_zh
                    visible += en if labels else zh
                    if not 0 <= offset < length or (not parts and offset != 0):
                        raise ValueError(f"断句超出配音：{key}")
                    parts.append((spoken + offset, prefix + visible))
                if visible != text:
                    raise ValueError(f"断句与对白原文不符：{key}")
            else:
                parts = [(start if cut["lead"] <= 8 else spoken - 2, prefix + text)]
        else:
            continue
        # 与游戏相同，显示至下一段或切镜。片尾卡占满最后一个镜头。
        for i, (first, text) in enumerate(parts):
            end = parts[i + 1][0] if i + 1 < len(parts) else cursor
            if not start <= first < end <= cursor:
                raise ValueError(f"字幕时间不符：{key}")
            cues.append(f"{len(cues) + 1}\n{timestamp(first, fps)} --> {timestamp(end, fps)}\n{text}\n\n")
    if cursor != plan["frames"] or timeline[-1]["card"] != "ending":
        raise ValueError("片尾卡与总帧数不符")
    return "".join(cues), len(cues)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("out_directory", type=Path)
    parser.add_argument("--voice", choices=("zh", "en"), default="zh", help="配音语言，默认中文")
    parser.add_argument("--chapter-language", choices=("zh", "en"), default="zh", help="播放器章名语言，默认中文")
    parser.add_argument("--game", type=Path, default=GAME)
    parser.add_argument("--cut", type=Path, help="默认读取 game/cinema/cut.json")
    args = parser.parse_args()
    plan = read(args.cut or args.game / "cinema/cut.json")
    locale = args.game / "locale/en"
    labels = read(locale / "common.json") | read(locale / "film.json")
    lines = {k: v for file in (locale / "lines").glob("*.json") for k, v in read(file).items()}
    splits = segments(args.game)
    chapters = metadata(plan, labels if args.chapter_language == "en" else None)
    zh, count = subtitles(plan, splits, args.voice)
    en, _ = subtitles(plan, splits, args.voice, labels, lines)
    out = args.out_directory
    out.mkdir(parents=True, exist_ok=True)
    for name, text in (("chapters.ffmeta", chapters), ("dialogue.srt", zh), ("dialogue.en.srt", en)):
        (out / name).write_text(text, encoding="utf-8", newline="\n")
    print(f"已导出 {len(plan['chapters'])} 章，按 {args.voice} 配音断句，中英文字幕各 {count} 条。")


if __name__ == "__main__":
    main()
