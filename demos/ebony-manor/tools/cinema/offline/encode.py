"""将一章实机连续帧编码成供 mux.py 拼接的无声 H.264 片段。"""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

from mux import ROOT, run, verify_part


def chapter_range(plan, chapter):
    fps = plan["fps"]
    bounds = [round(c["start"] * fps) for c in plan["chapters"]] + [plan["frames"]]
    if not 1 <= chapter < len(bounds):
        raise ValueError("章号超出剪辑表")
    return bounds[chapter - 1], bounds[chapter]


def check_frames(folder, start, stop):
    # 多线程写盘时中间可能缺帧，不能只检查尾帧或数量。
    for number in range(start, stop):
        path = folder / f"{number:06d}.jpg"
        try:
            with path.open("rb") as frame:
                if frame.read(2) != b"\xff\xd8":
                    raise ValueError(f"无效的 JPEG 文件 {path.name}")
                frame.seek(-2, 2)
                if frame.read(2) != b"\xff\xd9":
                    raise ValueError(f"帧尚未写完 {path.name}")
        except OSError as error:
            raise ValueError(f"无法读取第 {number} 帧 {path}") from error


def encode(folder, first, stop, fps, output, threads):
    if output.suffix.lower() != ".mp4" or output.exists():
        raise ValueError("输出应为新建的 MP4 文件")
    check_frames(folder, first, stop)
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent, prefix="ebony-encode-") as tmp:
        part = Path(tmp) / output.name
        # Godot 保存全范围 JPEG。按实际色域转换后再标记 BT.709。
        run("ffmpeg", "-loglevel", "error", "-xerror", "-nostdin", "-n", "-framerate", str(fps),
            "-start_number", str(first), "-start_number_range", "1", "-threads", "3", "-i",
            folder / "%06d.jpg", "-an", "-frames:v", str(stop - first),
            "-vf", "scale=in_range=full:out_range=tv:in_color_matrix=bt601:out_color_matrix=bt709,format=yuv420p",
            "-c:v", "libx264", "-threads", str(threads), "-preset", "fast", "-crf", "16", "-g", str(3 * fps),
            "-colorspace", "bt709", "-color_primaries", "bt709", "-color_trc", "bt709",
            "-fps_mode", "passthrough", "-movie_timescale", str(fps * 1000),
            "-video_track_timescale", str(fps * 1000), "-movflags", "+faststart", part)
        verify_part(part, stop - first, fps)
        part.rename(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("frames", type=Path, help="按原片帧号保存 JPEG 的目录")
    parser.add_argument("output", type=Path)
    parser.add_argument("--chapter", required=True, type=int, help="章号从 1 开始")
    parser.add_argument("--threads", type=int, default=8, help="H.264 编码线程数")
    args = parser.parse_args()
    if args.threads < 1:
        parser.error("编码线程数须为正整数")
    try:
        plan = json.loads((ROOT / "game/cinema/cut.json").read_text(encoding="utf-8-sig"))
        first, stop = chapter_range(plan, args.chapter)
        encode(args.frames, first, stop, plan["fps"], args.output, args.threads)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"编码中止，{exc}\n")
    print(f"第 {args.chapter} 章 [{first}, {stop})，{stop - first} 帧，{args.output}", flush=True)


if __name__ == "__main__":
    main()
