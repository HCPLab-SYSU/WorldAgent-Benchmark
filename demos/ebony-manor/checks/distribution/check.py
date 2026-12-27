"""只依赖 Python 标准库。直接验收 release.ps1 输出的 ZIP，无需 Godot 或图形设备。

python -B checks/distribution/check.py dist/EbonyManor-Native-v3.1.1-Win64.zip --bilingual
也可指定 PCK 仅检验游戏资源。旧中文包可省略 --bilingual，新剪辑自动按双语验收。
检查文件结构、引用与音频帧数，解码、播放与切换语言另做实机验收。
"""

import argparse
import hashlib
import json
import re
import struct
import tempfile
import zipfile
from pathlib import Path

EXE, PACK = "EbonyManor.exe", "EbonyManor.pck"
LAUNCHER = "播放剧情.cmd"
WINDOWED = "窗口启动.cmd"
DETECTIVE = "开始调查.cmd"
ENGLISH = {"Start Here.txt", "Play Story.cmd", "Windowed.cmd", "Start Investigation.cmd"}
NATIVE = {
    DETECTIVE, "runtime/ManorKernel.exe", "runtime/_internal/base_library.zip",
    "runtime/packs/snow-letter.json", "runtime/packs/borrowed-light.json",
    "runtime/packs/长卷创作.md", "runtime/licenses/NOTICE.txt",
    "runtime/licenses/PyInstaller.txt", "runtime/licenses/Python-and-components.txt",
}
LABELS = "atlas common film journal journal_ui menu observe salon world".split()
CACHE = ".godot/global_script_class_cache.cfg"
EXTENSIONS = {"glb", "gd", "gdshader", "tscn", "godot", "hdr", "json", "ogg", "bin", "webp", "png"}
LICENSES = {
    "CAST.md", "CINEMA-AMBIENCE.md", "CINEMA-MUSIC.md", "CINEMA-VOICE.md", "CREDITS.md",
    "DECOR.md", "GODOT-COPYRIGHT.txt", "GODOT-LICENSE.txt", "LICENSE-ROCKETBOX.md",
}
LOCAL = re.compile(rb"(?i)(?<![a-z0-9])(?:[a-z]:[\\/]|file:///|/(?:home|Users)/[^/\s]+/)")


def require(test, reason):
    if not test:
        raise ValueError(reason)


def require_files(names, expected, label="资源"):
    missing = sorted(set(expected) - set(names))
    require(not missing, f"{label}缺少 {len(missing)} 项，前几项为 {', '.join(missing[:6])}")


def exact(names, expected, label):
    require_files(names, expected, label)
    extra = sorted(set(names) - set(expected))
    require(not extra, f"{label}多出 {len(extra)} 项，前几项为 {', '.join(extra[:6])}")


def unique(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, f"JSON 键重复 {key}")
        result[key] = value
    return result


def check_name(name, seen):
    parts = name.split("/")
    if name != CACHE:
        require(not any(c in name for c in "\\:\0") and all(
            part and not part.startswith((".", "~")) and not part.endswith((" ", ".", "~"))
            and part.casefold() not in {"__macosx", "__pycache__", "backup", "backups", "logs", "tmp", "temp"}
            for part in parts
        ), "发现绝对路径、隐藏文件或临时文件")
    require(name.casefold() not in seen, f"重复文件名 {name}")
    seen.add(name.casefold())


def check_content(name, data):
    require(data and not data.startswith(b"version https://git-lfs"), f"空文件或 LFS 指针 {name}")
    # 常见的本机路径也可能嵌在导出素材中。报错只显示包内文件名。
    normalized = data.lower().replace(b"\\", b"/")
    for prefix in (b"/users/", b":/developer/", b":/temp/", b"file:///"):
        require(prefix not in normalized, f"疑似本机路径 {name}")
    if name != EXE:  # 官方 Windows 模板包含上游构建机 /home/runner 的路径。
        require(b"/home/" not in normalized, f"疑似本机路径 {name}")
    if name.endswith((".gd", ".godot", ".gdshader", ".tscn", ".json", ".md", ".txt")):
        require(not LOCAL.search(data), f"疑似本机路径 {name}")
    if name.endswith(".ogg"):
        require(data.startswith(b"OggS") and b"\x01vorbis" in data[:64], f"不是 Ogg Vorbis {name}")
        tail = data[data.rfind(b"OggS"):]
        require(len(tail) >= 27 and tail[5] & 4, f"Ogg 缺少末页 {name}")
        segments = 27 + tail[26]
        require(segments + sum(tail[27:segments]) == len(tail), f"Ogg 末页不完整 {name}")
        samples, = struct.unpack_from("<q", tail, 6)
        rate, = struct.unpack_from("<I", data, data.index(b"\x01vorbis") + 12)
        require(samples > 0 and rate > 0, f"Ogg 采样率或长度无效 {name}")
        return samples, rate
    if name.endswith(".glb"):
        require(data.startswith(b"glTF") and struct.unpack_from("<I", data, 8)[0] == len(data),
                f"GLB 长度或文件头有误 {name}")
        # GLB 的 JSON 块里不可依赖本机贴图或外部缓冲区。
        size, kind = struct.unpack_from("<I4s", data, 12)
        require(kind == b"JSON", f"GLB 缺少 JSON 块 {name}")
        model = json.loads(data[20:20 + size])
        for key in ("images", "buffers"):
            for item in model.get(key, []):
                require("uri" not in item or item["uri"].startswith("data:"), f"GLB 外链 {name}")


def unpack(stream, fmt):
    return struct.unpack(fmt, stream.read(struct.calcsize(fmt)))


def read_pack(stream, timings=None, expected_version=None):
    # pack.gd 使用 Godot 4.5.1 的未加密 PCK v3，条目相对数据区寻址。
    stream.seek(0)
    magic, version, major, minor, patch, flags, base, directory = unpack(stream, "<4s5I2Q")
    require((magic, version, major, minor, patch, flags) == (b"GDPC", 3, 4, 5, 1, 2),
            "PCK 版本或格式与项目不符")
    stream.seek(directory)
    count, = unpack(stream, "<I")
    index, seen = {}, set()
    for _ in range(count):
        length, = unpack(stream, "<I")
        require(0 < length <= 4096, "PCK 路径长度有误")
        name = stream.read(length).rstrip(b"\0").decode("utf-8")
        check_name(name, seen)
        offset, size, digest, flags = unpack(stream, "<QQ16sI")
        require(not flags and base + offset + size <= directory, f"PCK 条目越界或格式有误 {name}")
        index[name] = (base + offset, size, digest)
    require(not stream.read(1), "PCK 目录末尾存在额外数据")
    documents, references = {}, set()
    for name, (start, size, digest) in index.items():
        stream.seek(start)
        data = stream.read(size)
        require(hashlib.md5(data, usedforsecurity=False).digest() == digest, f"PCK 摘要不符 {name}")
        if name == CACHE:
            require(data.strip() == b"list=Array[Dictionary]([])", "PCK 含编辑器生成的类缓存")
            continue
        require(name.rsplit(".", 1)[-1] in EXTENSIONS, f"非发行资源 {name}")
        if name.startswith("art/people/"):
            require(name.endswith("_rig.glb"), f"包含角色源模型 {name}")
        timing = check_content(name, data)
        if expected_version and name == "project.godot":
            require(f'config/version="{expected_version}"'.encode() in data.splitlines(), "PCK 项目版本与 ZIP 文件名不符")
        if timing and timings is not None:
            timings[name] = timing
        if name.endswith(".json"):
            documents[name] = json.loads(data, object_pairs_hook=unique)
        if name.endswith((".gd", ".tscn", ".godot")):
            references.update(re.findall(r"""["']res://([\w./-]+\.\w+)["']""", data.decode("utf-8")))
    require_files(index, references | {CACHE, "project.godot", "main/game.tscn", "data/story.json",
                                       "cinema/cut.json", "cinema/music/foley.json", "cinema/mix.gd",
                                       "explore/clearance.bin", "cinema/mixing/arrangement.json",
                                       "art/finish/atlas.webp", "art/finish/estate-ao.png", "art/seal.png"})
    return set(index), documents


def check_frames(timings, path, fps, frames):
    # 制作工具按整帧向上取整。使用 Vorbis 末页的采样位置，避免浮点比较误差。
    if timings is not None:
        samples, rate = timings[path]
        require((samples * fps + rate - 1) // rate == frames, f"录音与标注帧长不符 {path}")


def check_language(names, docs, movie, timings):
    chapters, cuts = movie["chapters"], movie["cuts"]
    parts = [f"locale/en/lines/{i + 1:02d}.json" for i in range(len(chapters))]
    tables = [f"locale/en/{name}.json" for name in LABELS]
    exact({n for n in names if n.startswith("locale/")},
          {"locale/language.gd", "locale/en/mouth.json", *parts, *tables}, "语言资源")
    labels = {}
    for path in tables + parts:
        entries = docs[path]
        require(isinstance(entries, dict) and entries and all(
            key.strip() and isinstance(v, str) and v.strip() for key, v in entries.items()
        ), f"空白或无效的译文 {path}")
        if path in tables:
            for key, value in entries.items():
                require(labels.setdefault(key, value) == value, f"英文译名冲突 {key}")
    titles = {movie["title"], *(s["stamp"] for s in movie["scenes"])}
    for member in movie["cast"].values():
        titles.update((member["name"], member["role"]))
    for chapter in chapters:
        titles.update((chapter["title"], chapter["stamp"]))
    require_files(labels, titles - {""}, "英文题字和角色名")

    mouths = docs["locale/en/mouth.json"]
    lines, takes = set(), {}
    for cut in cuts:
        line, voice = cut["id"], cut["voice"]
        if not line:
            require(not any(cut[k] for k in ("voice", "text", "mouth", "length", "length_en")),
                    f"无台词编号的镜头带有对白数据，起始帧 {cut['start']}")
            continue
        require(line not in lines and voice and cut["text"].strip() and cut["lead"] >= 0
                and 0 <= cut["chapter"] < len(parts), f"台词重复或数据不完整 {line}")
        lines.add(line)
        timing = cut["length"], cut["length_en"], cut["mouth"]
        require(takes.setdefault(voice, timing) == timing, f"复用录音的口型或时长冲突 {voice}")
        for prefix, length, mouth in (("", cut["length"], cut["mouth"]),
                                      ("en/", cut["length_en"], mouths.get(voice, ""))):
            path = f"cinema/voice/{prefix}{voice}.ogg"
            require(re.fullmatch("[0-9]+", mouth) and len(mouth) == length
                    and cut["lead"] + length <= cut["duration"], f"口型、配音帧长或镜头时间不符 {path}")
            check_frames(timings, path, movie["fps"], length)
    exact(mouths, takes, "英文口型")
    for index, path in enumerate(parts):
        exact(docs[path], {c["id"] for c in cuts if c["chapter"] == index and c["id"]}, path)


def check_timeline(movie):
    cuts, spaces, chapters, fps = movie["cuts"], movie["spaces"], movie["chapters"], movie["fps"]
    require(isinstance(spaces, list) and spaces and fps == 30, "缺少环境镜头轨道或帧率有误")
    tracks = set()
    cursor = acting = scenery = chapter = 0
    for shot in sorted(cuts + spaces, key=lambda item: item["start"]):
        duration = shot["duration"]
        require(shot["start"] == cursor and type(duration) is int and duration > 0,
                f"第 {cursor} 帧衔接或时长有误")
        require(acting < len(cuts) and shot["chapter"] == cuts[acting]["chapter"],
                f"第 {cursor} 帧的接入点或章节有误")
        if shot["chapter"] == chapter:
            require(chapter < len(chapters) and chapters[chapter]["index"] == acting and
                    abs(chapters[chapter]["start"] * fps - cursor) <= .001,
                    f"第 {chapter + 1} 章未从首幅画面开始")
            chapter += 1
        require(chapter and shot["chapter"] == chapter - 1, f"第 {cursor} 帧章节不连续")
        if shot.get("space"):
            name = shot["space"]
            require(scenery < len(spaces) and spaces[scenery] is shot and shot["before"] == acting
                    and shot["scene"] == cuts[acting]["scene"], f"环境镜头接入点、场次或顺序有误 {name}")
            require(name.strip() and name not in tracks and shot["shot"] == "space:" + name,
                    f"环境镜头轨道名重复或不符 {name}")
            tracks.add(name)
            require(type(shot["dawn"]) is type(shot["dusk"]) is int and 0 <= shot["dawn"] <= shot["dusk"] < 86400,
                    f"环境镜头日内秒数有误 {name}")
            require(not any(shot[k] for k in ("id", "speaker", "card", "text", "voice", "mouth", "length", "length_en")),
                    f"环境镜头混入对白或章卡 {name}")
            scenery += 1
        else:
            require(cuts[acting] is shot, f"演出段 {acting} 顺序有误或空镜缺少轨道名")
            acting += 1
        cursor += duration
    require(chapter == len(chapters) and cursor == movie["frames"], "章节或影片总帧数不符")


def check_movie(names, docs, bilingual, timings=None):
    movie = docs["cinema/cut.json"]
    cast, cuts = movie["cast"], movie["cuts"]
    lines = {cut["id"] for cut in cuts if cut["id"]}
    voices = {cut["voice"] for cut in cuts if cut["voice"]}
    require(cast and lines and voices, "剪辑表缺少演员、台词或配音")
    bilingual = bilingual or any("length_en" in c for c in cuts) or any(
        n.startswith(("locale/", "cinema/voice/en/")) for n in names)
    if bilingual or "spaces" in movie:
        check_timeline(movie)
    required = {f"art/estate/{item['id']}.bin" for item in docs["art/estate/manor.json"]["assets"]}
    for actor in cast:
        required.update({f"art/people/{actor}_rig.glb", f"portraits/{actor}.png",
                         f"cinema/portraits/{actor}.png"})
    for actor in ("maid", "butler"):
        required.update(f"cinema/portraits/free/{mood}{actor}.png" for mood in ("", "warm/", "worried/"))
    sounds = "nocturne wind snow clock fire motor relay page talk accept".split()
    required.update(f"audio/{s}.ogg" for s in sounds)
    required.update(f"audio/{s}{i}.ogg" for s in ("stone", "oak", "rug", "drift") for i in range(4))
    tracks = {"keys", "hearth_fire", "snow_window"}
    for cut in cuts + movie.get("spaces", []):
        # 标记过的原杯声、敲门声仍是混音器 SFX 表中的对照音。
        tracks.update((cut["score"], "thud" if cut["sfx"] == "blow" else cut["sfx"], cut.get("foley")))
    props = docs["cinema/music/foley.json"]
    require(props, "拟音表为空")
    for cue in props:
        folder = "sound" if cue["name"].startswith("motifs/") else "music"
        path = f"cinema/{folder}/{cue['name']}.ogg"
        required.add(path)
        if bilingual:
            require(0 <= cue["start"] < cue["start"] + cue["frames"] <= movie["frames"],
                    f"拟音时间越界 {path}")
            check_frames(timings, path, movie["fps"], cue["frames"])
    required.update(f"cinema/music/{s}.ogg" for s in tracks if s)
    required.update(f"cinema/voice/{voice}.ogg" for voice in voices)
    if bilingual:
        required.update(f"cinema/voice/en/{voice}.ogg" for voice in voices)
        required.update(f"cinema/sound/motifs/{name}.ogg" for name in ("hearth", "steam"))
        exact({n for n in names if n.endswith(".ogg")}, {n for n in required if n.endswith(".ogg")}, "音频")
        check_language(names, docs, movie, timings)
    require_files(names, required)
    language = "中英双语" if bilingual else "中文"
    return (f"{language}，资源 {len(names)}，角色 {len(cast)}，对白 {len(lines)}，每种语言配音 {len(voices)}，"
            f"演出 {len(cuts)} 段，空镜 {len(movie.get('spaces', []))} 段，共 {movie['frames']} 帧")


def check_pack(stream, bilingual, files=None, expected_version=None):
    timings = {}
    names, docs = read_pack(stream, timings, expected_version)
    if files is not None and "cinema/progress.gd" in names:
        require_files(files, {LAUNCHER}, "支持接续放映的发行包")
    if "main/display.gd" in names:
        require_files(names, {"main/video.gd", "main/options.gd", "ui/settings.gd"})
        if files is not None:
            require_files(files, {WINDOWED}, "支持显示模式切换的发行包")
    for slug in ("01-bureau", "02-gramophone", "03-range", "04-typewriter", "05-teacart", "06-sewing"):
        if files is not None:
            require_files(files, {f"licenses/dot/{slug}.json", f"licenses/dot/{slug}.md"})
        require_files(names, {f"art/commissions/{slug}.glb", f"portraits/{slug}.webp"})
    if "detective/session.gd" in names or (files is not None and DETECTIVE in files):
        if files is not None:
            require_files(files, NATIVE, "侦探篇运行文件")
        require_files(names, {"detective/" + key for key in (
            "session.gd", "bridge.gd", "lab/lab.gd", "notebook/notebook.gd", "stage/director.gd",
            "artifact/inspector.gd", "desk/desk.gd", "short/quick.gd", "film/film.gd",
            "sound/score.json", "sound/instruments.bin", "sound/soundscape.gd",
        )}, "侦探篇内容")
    return check_movie(names, docs, bilingual, timings)


def check_archive(path, bilingual):
    label = re.fullmatch(r"EbonyManor-Native-v(\d+\.\d+\.\d+)-Win64\.zip", path.name)
    version = label.group(1) if label else None
    with zipfile.ZipFile(path) as archive, tempfile.TemporaryFile() as pack:
        files, seen = {}, set()
        native = any(it.filename.startswith("EbonyManor-Native/") for it in archive.infolist())
        for entry in archive.infolist():
            name = entry.filename.replace("\\", "/")
            if native:
                require(name.startswith("EbonyManor-Native/"), "发行根目录之外的文件")
                name = name.removeprefix("EbonyManor-Native/")
            check_name(name.rstrip("/"), seen)
            if entry.is_dir() and name.startswith("licenses/"):
                continue
            component = name.startswith("runtime/_internal/") and name.endswith((".dll", ".pyd"))
            require(name in {EXE, PACK, LAUNCHER, WINDOWED, "开始游戏.txt", "SHA256SUMS.txt"} or
                    (native and (name in NATIVE or name in ENGLISH or component)) or
                    (name.startswith("licenses/") and name.endswith((".md", ".txt", ".json"))),
                    f"意外的 ZIP 条目 {name}")
            files[name] = entry
        require_files(files, {EXE, PACK, "开始游戏.txt", "SHA256SUMS.txt"} |
                      {f"licenses/{name}" for name in LICENSES})
        if native:
            require_files(files, NATIVE)
            if version and tuple(map(int, version.split("."))) >= (3, 1, 1):
                require_files(files, ENGLISH, "英文启动文件")
        for shortcut in (LAUNCHER, WINDOWED, DETECTIVE, *ENGLISH):
            if shortcut in files:
                script = Path(__file__).resolve().parents[2] / "tools/build" / shortcut
                require(archive.read(files[shortcut]).splitlines() == script.read_bytes().splitlines(),
                        f"{shortcut} 与发行源码不符")
        checksums = archive.read(files["SHA256SUMS.txt"]).decode("utf-8").splitlines()
        require(len(checksums) == (len(files)-1 if native else 2), "SHA256SUMS.txt 条目数错误")
        for name in files.keys() - {PACK}:
            data = archive.read(files[name])
            if name == "SHA256SUMS.txt" or not name.startswith("runtime/_internal/"):
                check_content(name, data)
            if name == EXE or (native and name != "SHA256SUMS.txt"):
                require(f"{hashlib.sha256(data).hexdigest()}  {name}" in checksums, f"SHA-256 不匹配 {name}")
            if name in (EXE, "runtime/ManorKernel.exe"):
                pe, = struct.unpack_from("<I", data, 60)
                require(data[:2] == b"MZ" and data[pe:pe + 6] == b"PE\0\0\x64\x86", "程序不是 Windows x64")
                if version:
                    require((version + "\0").encode("utf-16le") in data, f"{name} 版本与 ZIP 文件名不符")
            if version and name in ("开始游戏.txt", "Start Here.txt"):
                require(data.decode("utf-8-sig").splitlines()[0].endswith(" " + version), "游戏指南版本与 ZIP 文件名不符")
            del data
        # 避免在内存中同时保存整个压缩包和解压后的资产。上下文退出即清理临时文件。
        digest = hashlib.sha256()
        with archive.open(files[PACK]) as source:
            while block := source.read(1024 * 1024):
                digest.update(block)
                pack.write(block)
        require(f"{digest.hexdigest()}  {PACK}" in checksums, "PCK SHA-256 不匹配")
        return check_pack(pack, bilingual, files, version)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("path", type=Path, help="发行 ZIP 或独立 PCK")
    parser.add_argument("--bilingual", action="store_true", help="另核对英语配音、口型、字幕与界面词表")
    args = parser.parse_args()
    try:
        if args.path.suffix.lower() == ".pck":
            with args.path.open("rb") as stream:
                result = check_pack(stream, args.bilingual)
        else:
            result = check_archive(args.path, args.bilingual)
    except (OSError, ValueError, KeyError, AttributeError, TypeError, struct.error, zipfile.BadZipFile) as error:
        parser.exit(1, f"EBONY_DISTRIBUTION FAIL {error}\n")
    print("EBONY_DISTRIBUTION PASS", args.path.suffix.upper().lstrip("."), result)
