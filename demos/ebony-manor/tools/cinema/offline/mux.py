"""从同语种的实机分章 H.264 片段和两条完整母带合成正片或第一章。"""
import argparse
import filecmp
from fractions import Fraction
import json
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[3]
OFFLINE = ROOT / "tools/cinema/offline"
CHECKS = ROOT / "checks/cinema"
CHANNELS = {"zh": ("zho", "中文"), "en": ("eng", "English")}


def run(*command, read=False):
    result = subprocess.run(command, check=True, stdout=subprocess.PIPE if read else None,
                            creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
    return json.loads(result.stdout) if read else None


def verify_part(path, frames, fps):
    info = run("ffprobe", "-v", "error", "-select_streams", "v", "-show_entries",
               "stream=codec_name,width,height,avg_frame_rate,nb_frames,start_pts,time_base,duration_ts",
               "-of", "json", path, read=True)
    video, = info["streams"]
    if ((video["codec_name"], video["width"], video["height"]) != ("h264", 2560, 1440)
            or Fraction(video["avg_frame_rate"]) != fps or int(video["nb_frames"]) != frames
            or video["start_pts"] != 0 or Fraction(video["time_base"]) * video["duration_ts"] != Fraction(frames, fps)):
        raise ValueError(f"请核对 {path.name} 对应的 {frames} 帧实机画面，实际参数为 {video}")
    return video["time_base"]


def verify_masters(tracks, frames, fps):
    zh, en = tracks["zh"], tracks["en"]
    if zh.samefile(en) or filecmp.cmp(zh, en, shallow=False):
        raise ValueError("请选择两种配音的母带")
    for key, path in tracks.items():
        info = run("ffprobe", "-v", "error", "-select_streams", "a", "-show_entries",
                   "stream=codec_name,sample_rate,channels,time_base,duration_ts",
                   "-of", "json", path, read=True)
        track, = info["streams"]
        if (track["codec_name"] != "pcm_s24le" or int(track["sample_rate"]) != 48000
                or track["channels"] != 2
                or Fraction(track["time_base"]) * track["duration_ts"] != Fraction(frames, fps)):
            raise ValueError(f"{key} 请使用整片的 48 kHz、24 位立体声母带")


def source_list(file, parts, bounds, fps):
    rows = ["ffconcat version 1.0"]
    scale = None
    for path, first, end in zip(parts, bounds, bounds[1:]):
        unit = verify_part(path, end - first, fps)
        if scale is not None and unit != scale:
            raise ValueError("各章请采用相同的视频时间基")
        scale = unit
        name = path.resolve(strict=True).as_posix()
        if "\r" in name or "\n" in name:
            raise ValueError("片段路径不能含换行符")
        rows.append("file '" + name.replace("'", "'\\''") + "'")
        rows.append(f"duration {(end - first) / fps:.9f}")
    file.write_text("\n".join(rows) + "\n", encoding="utf-8")


def assemble(args, dest, work):
    plan = json.loads((ROOT / "game/cinema/cut.json").read_text(encoding="utf-8-sig"))
    fps = int(plan["fps"])
    bounds = [round(c["start"] * fps) for c in plan["chapters"]] + [int(plan["frames"])]
    if args.opening:
        bounds = bounds[:2]
    if len(args.parts) != len(bounds) - 1:
        raise ValueError(f"需要按顺序提供 {len(bounds) - 1} 个分章文件")
    playlist = work / "parts.ffconcat"
    source_list(playlist, args.parts, bounds, fps)
    primary = args.language
    second = "en" if primary == "zh" else "zh"
    tracks = {"zh": args.zh, "en": args.en}
    verify_masters(tracks, int(plan["frames"]), fps)
    movie = work / dest.name
    opts = ["-f", "concat", "-safe", "0", "-i", playlist, "-i", tracks[primary], "-i", tracks[second]]
    if args.opening:
        # 两条母带按第一章精确帧界裁切，只淡出独立预览的最后半秒。
        samples = Fraction(bounds[-1] * 48000, fps)
        if samples.denominator != 1:
            raise ValueError("章界没有对齐采样点")
        opts.extend(["-filter:a", f"atrim=end_sample={samples},afade=t=out:ss={samples - 24000}:ns=24000",
                     "-map_chapters", "-1"])
    else:
        run(sys.executable, "-B", OFFLINE / "chapters.py", work, "--voice", primary, "--chapter-language", primary)
        opts.extend(["-f", "ffmetadata", "-i", work / "chapters.ffmeta", "-map_chapters", "3"])
    opts.extend(["-map", "0:v:0", "-map", "1:a:0", "-map", "2:a:0"])
    for i, key in enumerate([primary, second]):
        code, label = CHANNELS[key]
        opts.extend([f"-metadata:s:a:{i}", f"language={code}", f"-metadata:s:a:{i}", f"handler_name={label}",
                     f"-disposition:a:{i}", "default" if not i else "0"])
    title = "Ebony Manor · Echoes in the Snow" if primary == "en" else plan["title"]
    if args.opening:
        title += " | Chapter 1" if primary == "en" else " | 第一章"
    run("ffmpeg", "-loglevel", "error", "-nostdin", "-n", *opts, "-c:v", "copy", "-c:a", "aac", "-b:a", "224k",
        "-metadata", "title=" + title, "-movie_timescale", "30000", "-video_track_timescale", "30000",
        "-movflags", "+faststart", movie)
    run(sys.executable, "-B", CHECKS / "streams/check.py", movie, "--primary", primary,
        *(["--opening"] if args.opening else []))
    if not args.opening:
        run(sys.executable, "-B", CHECKS / "video_index/check.py", movie, work / "dialogue.srt",
            "--en-srt", work / "dialogue.en.srt", "--voice", primary, "--chapter-language", primary)
    run("ffmpeg", "-v", "error", "-xerror", "-nostdin", "-threads", "6", "-i", movie,
        "-map", "0:v", "-map", "0:a", "-f", "null", "-")
    if not args.opening:
        # 避免播放器自动把外部字幕叠到游戏自带字幕之上。
        folder = dest.parent / "subtitles" / dest.stem
        sent = work / "captions"
        sent.mkdir()
        for lang in ("zh", "en"):
            src = work / ("dialogue.srt" if lang == "zh" else "dialogue.en.srt")
            src.rename(sent / f"dialogue.{lang}.srt")
        folder.parent.mkdir(parents=True, exist_ok=True)
        sent.rename(folder)
    try:
        movie.rename(dest)
    except OSError:
        if not args.opening:
            folder.rename(sent)
        raise
    print(dest, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("parts", nargs="+", type=Path, help="按章顺序排列的画面文件")
    parser.add_argument("--zh", type=Path, required=True, help="完整中文母带")
    parser.add_argument("--en", type=Path, required=True, help="完整英文母带")
    parser.add_argument("--language", choices=CHANNELS, default="zh", help="画面、章名和第一音轨语言")
    parser.add_argument("--opening", action="store_true", help="只封装第一章")
    args = parser.parse_args()
    dest = args.output.resolve()
    if dest.suffix.lower() != ".mp4" or dest.exists():
        parser.error("输出需为尚不存在的 MP4 文件")
    if not args.opening and (dest.parent / "subtitles" / dest.stem).exists():
        parser.error("对应的字幕目录已经存在")
    dest.parent.mkdir(parents=True, exist_ok=True)
    try:
        with tempfile.TemporaryDirectory(prefix="ebony-", dir=dest.parent) as temp:
            assemble(args, dest, Path(temp))
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"合成中止，{exc}\n")


if __name__ == "__main__":
    main()
