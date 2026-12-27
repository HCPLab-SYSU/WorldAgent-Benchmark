"""用 ffprobe 核对 MP4 的章界、片长及中英文外挂字幕。"""
import argparse
from fractions import Fraction
import json
from pathlib import Path
import subprocess

GAME = Path(__file__).resolve().parents[3] / "game"
# 导演表中的选章帧，第四、五、六章都先看环境再出章名。
BOUNDS = [0, 7766, 14386, 21284, 28531, 35880, 43498, 50755, 59181]
# 独立于生成器的断句基准。前两列为中英母带相对发声帧，后两列为中英可见字符数。
REVEALS = {
    "01_051": [(0, 0, 12, 45), (107, 115, 15, 57)],
    "08_009": [(0, 0, 4, 5), (26, 23, 6, 10), (31, 40, 8, 21), (47, 55, 13, 46),
               (82, 107, 21, 72), (124, 156, 27, 89)],
}


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def probe(*args):
    return json.loads(subprocess.check_output(
        ["ffprobe", "-v", "error", "-of", "json", *args],
        creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0)))


def check_timeline(plan):
    cuts, spaces = plan["cuts"], plan["spaces"]
    if (plan["fps"], plan["frames"], len(cuts), len(spaces),
            sum(bool(c["voice"]) for c in cuts)) != (30, BOUNDS[-1], 420, 40, 327):
        raise ValueError("需要 30 fps、59181 帧、420 段演出、40 个空镜、327 句对白的正式剪辑")
    if len({s["space"] for s in spaces}) != 40 or sum(s["duration"] for s in spaces) != 5181:
        raise ValueError("空镜轨道应有 40 个独立镜头，共 5181 帧")
    # 按接入点独立还原两表的播放顺序，不依赖生成器对总表的排序。
    cursor = 0
    for i, cut in enumerate(cuts):
        if i == 0 or cut["card"] == "chapter":
            if cursor != BOUNDS[cut["chapter"]]:
                raise ValueError(f"第 {i} 段之前的章节起点错误")
        for space in sorted((s for s in spaces if s["before"] == i), key=lambda s: s["start"]):
            if (space["start"] != cursor or space["duration"] <= 0
                    or space["voice"] or space["text"] or space["card"]):
                raise ValueError(f"空镜 {space['space']} 的时钟或字幕不符")
            cursor += space["duration"]
        if cut["start"] != cursor or cut["duration"] <= 0:
            raise ValueError(f"第 {i} 段时钟不连续，预期第 {cursor} 帧")
        cursor += cut["duration"]
    if cursor != BOUNDS[-1] or [round(ch["start"] * plan["fps"]) for ch in plan["chapters"]] != BOUNDS[:-1]:
        raise ValueError("片长或选章时间与导演表不符")
    cards = [(c["card"], c["start"]) for c in cuts if c["card"]]
    if [k for k, _ in cards] != ["opening"] + ["chapter"] * 7 + ["ending"]:
        raise ValueError("须有片名、七张章卡和片尾")
    if cards[0][1] != 4335 or cards[-1][1] != 58866 or cuts[-1]["card"] != "ending":
        raise ValueError("请检查冷开场、片名及片尾卡")


def check_film(video, plan, labels=None):
    film = probe("-show_chapters", "-show_entries",
                 "stream=codec_type,avg_frame_rate,start_pts,duration_ts,time_base,nb_frames", video)
    streams = [s for s in film["streams"] if s["codec_type"] == "video"]
    if len(streams) != 1 or any(s["codec_type"] == "subtitle" for s in film["streams"]):
        raise ValueError("正片应有一路画面，字幕仅作外挂")
    movie = streams[0]
    if (movie["start_pts"] != 0 or Fraction(movie["avg_frame_rate"]) != 30
            or int(movie["nb_frames"]) != plan["frames"]
            or movie["duration_ts"] * Fraction(movie["time_base"]) != Fraction(plan["frames"], plan["fps"])):
        raise ValueError("视频应从零开始，30 fps，59181 帧，1972.7 秒")
    if len(film["chapters"]) != 8 or len(plan["chapters"]) != 8:
        raise ValueError("应有八章")
    for i, chapter in enumerate(film["chapters"]):
        scale = Fraction(chapter["time_base"]) * plan["fps"]
        name = plan["chapters"][i]["title"]
        if labels is None:
            title = "第" + "一二三四五六七八"[i] + "章　" + name
        else:
            title = f"Chapter {i + 1} · {labels[name]}"
        actual = chapter.get("tags", {}).get("title")
        if actual != title:
            raise ValueError(f"第 {i + 1} 章章名不符，预期 {title!r}，实际 {actual!r}")
        if [chapter[k] * scale for k in ("start", "end")] != BOUNDS[i:i + 2]:
            raise ValueError(f"{title} 的起止帧不符，请检查封装参数 -movie_timescale 30000")


def expected(plan, game, voice, english):
    locale = game / "locale/en"
    labels = read(locale / "common.json") | read(locale / "film.json") if english else {}
    lines = {}
    if english:
        for n in range(1, 9):
            lines.update(read(locale / f"lines/{n:02}.json"))

    def tr(text):
        return labels[text] if english else text

    for c in plan["cuts"]:
        first = c["start"]
        end = first + c["duration"]
        key = c["id"]
        if c["card"]:
            title = tr(plan["title"])
            if c["card"] == "ending":
                title = tr("终") + "\n" + title
            elif c["card"] == "chapter":
                i = c["chapter"]
                chapter = plan["chapters"][i]
                number = f"Chapter {i + 1}  " if english else f"第{'一二三四五六七八'[i]}章　"
                title = number + tr(chapter["title"]) + "\n" + tr(chapter["stamp"])
            yield c["card"], first, end, title
        if not c["text"]:
            continue
        if c["record"] and c["chapter"] == 0:
            name = tr("门后的声音")
        else:
            name = tr("薇拉" if c["speaker"] == "vera" else plan["cast"][c["speaker"]]["name"])
            if c["record"] or c["speaker"] == "vera":
                name += " · " + tr("留声机录音")
        prefix = name + (": " if english else "：")
        text = lines[key] if english else c["text"]
        onset = first + c["lead"]
        if key not in REVEALS:
            yield key, first if c["lead"] <= 8 else onset - 2, end, prefix + text
            continue
        rows = REVEALS[key]
        starts = [onset + row[int(voice == "en")] for row in rows] + [end]
        for j, row in enumerate(rows):
            yield key, starts[j], starts[j + 1], prefix + text[:row[3 if english else 2]]


def check_srt(path, plan, game, voice, english):
    cues = path.read_text(encoding="utf-8-sig").rstrip("\n").split("\n\n")
    packets = probe("-show_entries", "packet=pts,duration:stream=time_base", path)
    scale = Fraction(packets["streams"][0]["time_base"]) * 1000
    reference = list(expected(plan, game, voice, english))
    if not len(reference) == len(packets["packets"]) == len(cues) == 342:
        raise ValueError(f"{path.name} 应有 333 条对白字幕和 9 条卡页")
    for i, (row, packet, cue) in enumerate(zip(reference, packets["packets"], cues, strict=True), 1):
        key, first, last, text = row
        actual = [packet["pts"] * scale, (packet["pts"] + packet["duration"]) * scale]
        if actual != [round(Fraction(frame * 1000, plan["fps"])) for frame in (first, last)]:
            raise ValueError(f"{path.name} 第 {i} 条 {key} 时间不符，预期帧区间 [{first}, {last})")
        number, _, body = cue.split("\n", 2)
        if number != str(i) or body != text:
            raise ValueError(f"{path.name} 第 {i} 条 {key} 序号、署名、断句或原文不符")
    print(f"{path.name} 的 327 句对白、6 次分段续显、9 张卡页均匹配 {voice} 配音时间。")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("video", type=Path)
    parser.add_argument("srt", type=Path, help="中文字幕")
    parser.add_argument("--en-srt", type=Path, help="同时核对英文字幕")
    parser.add_argument("--voice", choices=("zh", "en"), default="zh", help="配音语言，默认中文")
    parser.add_argument("--chapter-language", choices=("zh", "en"), default="zh", help="播放器章名语言，默认中文")
    parser.add_argument("--game", type=Path, default=GAME)
    parser.add_argument("--cut", type=Path, help="默认读取 game/cinema/cut.json")
    args = parser.parse_args()
    plan = read(args.cut or args.game / "cinema/cut.json")
    check_timeline(plan)
    locale = args.game / "locale/en"
    labels = read(locale / "common.json") | read(locale / "film.json") if args.chapter_language == "en" else None
    check_film(args.video, plan, labels)
    print("420 段演出与 40 个空镜无缝，片长、帧数、八章起止帧及章名正确。")
    check_srt(args.srt, plan, args.game, args.voice, False)
    if args.en_srt:
        check_srt(args.en_srt, plan, args.game, args.voice, True)


if __name__ == "__main__":
    main()
