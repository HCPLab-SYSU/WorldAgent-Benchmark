"""用 ffprobe 检查成片和第一章 MP4 的逐帧时钟与中英双音轨。"""
import argparse
from fractions import Fraction
import json
from pathlib import Path
import subprocess

FPS = 30
RATE = 48000
AAC_FRAME = 1024
TRACKS = {"zh": ("zho", "eng"), "en": ("eng", "zho")}


def probe(video):
    entries = ("format=format_name:chapter=id:"
               "stream=index,codec_name,codec_type,width,height,avg_frame_rate,nb_frames,"
               "time_base,start_pts,duration_ts,sample_rate,channels:"
               "stream_tags=language:stream_disposition=default:"
               "packet=stream_index,pts,dts,duration:packet_side_data=skip_samples,discard_padding")
    result = subprocess.run(
        ["ffprobe", "-v", "error", "-of", "json=compact=1", "-show_entries", entries, video],
        capture_output=True, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
    # 截断文件可能让 ffprobe 写出错误后仍以 0 退出。
    if result.returncode or result.stderr:
        raise ValueError(result.stderr.decode("utf-8", "replace").strip() or "ffprobe 读取失败")
    return json.loads(result.stdout)


def check_video(stream, packets, frames):
    if (stream["codec_name"], stream["width"], stream["height"]) != ("h264", 2560, 1440):
        raise ValueError("画面应为 H.264，2560×1440")
    step = 1 / (Fraction(stream["time_base"]) * FPS)
    if (stream["start_pts"] != 0 or Fraction(stream["avg_frame_rate"]) != FPS
            or stream["duration_ts"] != frames * step or int(stream["nb_frames"]) != frames):
        raise ValueError(f"画面应从零开始，{FPS} fps，共 {frames} 帧")
    if len(packets) != frames:
        raise ValueError(f"视频包数 {len(packets)} 与预期帧数 {frames} 不符")
    # H.264 的 B 帧会让 PTS 在文件中乱序，DTS 则可从负数开始。
    first = packets[0]["dts"]
    for i, packet in enumerate(packets):
        if packet["dts"] != first + i * step or packet["duration"] != step:
            raise ValueError(f"视频包 {i} 的 DTS 或时长异常，预期 {first + i * step}、{step}")
    for i, pts in enumerate(sorted(p["pts"] for p in packets)):
        if pts != i * step:
            raise ValueError(f"画面第 {i} 帧 PTS 为 {pts}，预期 {i * step}，请检查拼接点")


def check_audio(stream, packets, language, samples):
    if (stream["codec_name"], int(stream["sample_rate"]), stream["channels"]) != ("aac", RATE, 2):
        raise ValueError(f"{language} 应为 48 kHz 立体声 AAC")
    if stream["start_pts"] != 0 or not packets:
        raise ValueError(f"{language} 音轨须有声音包并从零开始")
    scale = Fraction(stream["time_base"]) * RATE
    delta = stream["duration_ts"] * scale - samples
    if abs(delta) > AAC_FRAME:
        raise ValueError(f"{language} 音轨与画面相差 {delta} 个采样，超过一帧 AAC")
    # 编码预留可使首包 PTS 为负。按解复用器的裁剪信息核对实际播放起点和尾部。
    skip = sum(s.get("skip_samples", 0) for s in packets[0].get("side_data_list", []))
    padding = sum(s.get("discard_padding", 0) for s in packets[-1].get("side_data_list", []))
    if packets[0]["pts"] * scale + skip != 0:
        raise ValueError(f"{language} 扣除编码预留后首包未对齐画面")
    cursor = packets[0]["pts"]
    for i, packet in enumerate(packets):
        if packet["pts"] != cursor or packet["duration"] <= 0:
            raise ValueError(f"{language} 第 {i} 个音频包不连续，预期 PTS 为 {cursor}")
        cursor += packet["duration"]
    if abs(cursor * scale - padding - samples) > AAC_FRAME:
        raise ValueError(f"{language} 音频包未与画面同时结束")
    return delta


def check(film, opening, primary="zh"):
    frames, chapters = (7766, 0) if opening else (59181, 8)
    if "mp4" not in film["format"]["format_name"].split(",") or len(film["chapters"]) != chapters:
        raise ValueError(f"应为含 {chapters} 个章节的 MP4")
    streams = film["streams"]
    video = [s for s in streams if s["codec_type"] == "video"]
    audio = [s for s in streams if s["codec_type"] == "audio"]
    if len(video) != 1 or any(s["codec_type"] == "subtitle" for s in streams):
        raise ValueError("须有一路画面，字幕仅作外挂")
    first, second = TRACKS[primary]
    if [s.get("tags", {}).get("language") for s in audio] != [first, second]:
        raise ValueError(f"应依次提供 {first}、{second} 两条音轨")
    if [s["disposition"]["default"] for s in audio] != [1, 0]:
        raise ValueError(f"应仅将第一条音轨（{first}）设为默认")
    packets = {s["index"]: [] for s in streams}
    for packet in film["packets"]:
        packets[packet["stream_index"]].append(packet)
    check_video(video[0], packets[video[0]["index"]], frames)
    for stream in audio:
        language = stream["tags"]["language"]
        delta = check_audio(stream, packets[stream["index"]], language, frames * RATE // FPS)
        print(f"{language} 音轨与画面的时长差为 {delta} 个采样。")
    print(f"{frames} 帧画面时间戳连续，双音轨从零对齐，默认音轨为 {first}。")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("video", type=Path)
    parser.add_argument("--opening", action="store_true", help="验收无章节的第一章独立版")
    parser.add_argument("--primary", choices=TRACKS, default="zh", help="第一条且唯一默认的音轨，默认中文")
    args = parser.parse_args()
    try:
        check(probe(args.video), args.opening, args.primary)
    except (OSError, ValueError, KeyError, ZeroDivisionError) as error:
        parser.exit(1, f"{args.video} 检查失败，{error}\n")


if __name__ == "__main__":
    main()
