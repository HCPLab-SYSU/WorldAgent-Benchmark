"""从 cut.json 按帧合成 48 kHz 立体声电影母带。使用 Python 3.13、NumPy、SciPy 和 FFmpeg。"""
import argparse
import hashlib
import json
import re
import shutil
import subprocess
import tempfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import numpy as np
from scipy import signal
from scipy.io import wavfile

ROOT = Path(__file__).resolve().parents[3]
GAME = ROOT / "game"
RATE = 48_000
FPS = 30
FRAME = RATE // FPS
CTRL = 300  # 每帧 10 个增益点，点间按采样插值。
STEP = RATE // CTRL
PER_FRAME = CTRL // FPS
SCORES = {"snow", "doubt", "hearth", "blackout", "danger", "truth"}
SFX = {"cut": .30, "shiver": .33, "recall": .32, "knock": .41, "needle": .46,
       "thud": .43, "glass": .36, "dull": .36}
SPOTLIGHT = {"knock": (.26, 1.18), "glass": (.22, 1.4), "dull": (.22, 1.4),
             "cut": (.15, 2.6), "needle": (.22, 1.6)}
LAYERS = ("wind", "snow", "fire", "clock", "motor", "hearth", "steam")
MOTIFS = {"hearth": .084, "steam": .078}
ROOMS = {
    "hall":     (.041, .053, .140, .038, .000),
    "winter":   (.139, .195, .000, .000, .000),
    "quiet":    (.021, .024, .000, .035, .000),
    "engine":   (.035, .018, .000, .000, .105),
    "blackout": (.057, .075, .000, .030, .000),
}


def run(*args):
    return subprocess.run(args, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                          creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))


def decode(path, stereo=False):
    channels = 2 if stereo else 1
    if not path.is_file():
        raise FileNotFoundError(path)
    cmd = run("ffmpeg", "-nostdin", "-v", "error", "-threads", "1", "-i", path,
              "-ac", str(channels), "-ar", str(RATE), "-f", "f32le", "-")
    x = np.frombuffer(cmd.stdout, "<f4").reshape(-1, channels)
    if not x.size or not np.isfinite(x).all() or np.abs(x).max() < .0001:
        raise ValueError(f"音频损坏或全静音 {path}")
    return x


def smooth(x):
    x = np.clip(x, 0., 1.)
    return x * x * (3. - 2. * x)


def spans(cuts, key):
    """相邻同源区间合并，镜头切换不打断正在播放的唱片与乐曲。"""
    prior = None
    for row in cuts:
        value = key(row)
        if value != prior:
            if prior is not None:
                yield first, row["start"], prior
            first, prior = row["start"], value
    yield first, cuts[-1]["start"] + cuts[-1]["duration"], prior


def place(mix, clip, start, gain):
    left, right = max(start, 0), min(len(mix), start + len(clip))
    if right > left:
        mix[left:right] += clip[left - start:right - start] * gain


def loop(mix, clip, begin, end, origin, curve, pan=0.):
    """以绝对采样数回绕，长段也不累计帧率或毫秒取整误差。"""
    stereo = np.sqrt(np.array([1. - pan, 1. + pan], dtype=np.float32))
    while begin < end:
        offset = (begin - origin) % len(clip)
        size = min(end - begin, len(clip) - offset, 10 * RATE)
        point, phase = divmod(begin, STEP)
        segment = curve[point:point + (phase + size) // STEP + 2]
        if np.any(segment):
            pos = (phase + np.arange(size, dtype=np.float32)) / STEP
            ramp = np.interp(pos, np.arange(len(segment)), segment).astype(np.float32)
            mix[begin:begin + size] += clip[offset:offset + size] * ramp[:, None] * stereo
        begin += size


def gramophone(x):
    # 收窄频带并轻微软饱和。补回部分响度，低沉的声音仍需保留可懂度。
    band = signal.butter(2, [170., 3900.], btype="bandpass", fs=RATE, output="sos")
    filtered = np.tanh(1.55 * signal.sosfilt(band, x, axis=0))
    gain = min(1.5, .875 * x.std() / max(filtered.std(), 1e-8))
    return (filtered * gain).astype(np.float32)


def surface():
    # 78 转唱片，四圈一组。细碎针噪与连续沙声都经过相同的频带。
    rng = np.random.default_rng(7843)
    count = round(4 * 60 * RATE / 78)
    grains = np.zeros(count)
    grains[rng.choice(count, 19, replace=False)] = rng.uniform(-.5, .5, 19)
    bed = signal.lfilter([1.], [1., -.948], grains) + rng.uniform(-.1, .1, count)
    noise = gramophone(bed[:, None])
    fade = np.linspace(0., 1., 480, dtype=np.float32)[:, None]
    noise[:480] *= fade
    noise[-480:] *= fade[::-1]
    return noise * (.0037 / noise.std())


def behind_door(x):
    wood = signal.butter(2, 2450., btype="lowpass", fs=RATE, output="sos")
    return (.82 * signal.sosfilt(wood, x, axis=0)).astype(np.float32)


def voice_clip(row, cinema, lang):
    directory = cinema / "voice"
    if lang == "en":
        directory /= "en"
    x = decode(directory / (row["voice"] + ".ogg"))
    budget = row["length_en" if lang == "en" else "length"] * FRAME
    if budget <= 0 or len(x) > budget + FRAME:
        raise ValueError(f"台词帧数不足 {lang}/{row['voice']}: {len(x)} > {budget}")
    x = x[:budget]
    # record 留给角色署名。隔门和唱片可单独使用，也可叠加。
    x = gramophone(x) if row["gramophone"] else x * .94
    if row["door"]:
        x = behind_door(x)
    edge = min(240, len(x) // 2)
    fade = np.linspace(0., 1., edge, dtype=np.float32)[:, None]
    x[:edge] *= fade
    x[-edge:] *= fade[::-1]
    return x


def dialogue(mix, cuts, cinema, duck, lang):
    lines = [row for row in cuts if row["voice"]]

    def prepare(row):
        return voice_clip(row, cinema, lang)

    with ThreadPoolExecutor(max_workers=3) as pool:
        for row, audio in zip(lines, pool.map(prepare, lines)):
            frame = row["start"] + row["lead"]
            if frame < 0 or frame * FRAME + len(audio) > len(mix):
                raise ValueError(f"台词超出电影范围 {row['voice']}")
            place(mix, audio, frame * FRAME, 1.)
            # 预留 120 毫秒渐弱配乐，近邻台词共享一个闪避包络。
            a = frame * PER_FRAME
            b = a + len(audio) // STEP
            window = np.arange(max(0, a - 36), min(len(duck), b + 450))
            weight = smooth((window - a + 36) / 36) * np.exp(-np.maximum(window - b, 0) * 2.1 / CTRL)
            duck[window] = np.maximum(duck[window], weight)
    print(f"{lang} 对白 {len(lines)} 句，唱片 {sum(bool(r['gramophone']) for r in lines)} 句，"
          f"隔门 {sum(bool(r['door']) for r in lines)} 句", flush=True)


def listening(row):
    return row["ambience"] == "quiet" and row["score"] == "doubt" and not row["voice"] and not row["sfx"]


def spotlight(cuts, count):
    # 与游戏使用相同的起落时间和拟音窗口，线索声之后缓慢恢复配乐。
    level = np.ones(count, np.float32)
    for row in cuts:
        a = row["start"] * PER_FRAME
        b = a + row["duration"] * PER_FRAME
        if listening(row):
            level[a:b] = .12
        if row["sfx"] in SPOTLIGHT:
            gain, hold = SPOTLIGHT[row["sfx"]]
            at = a + row["offset"] * PER_FRAME
            level[max(a, at - round(.12 * CTRL)):min(b, at + round(hold * CTRL))] = gain
    attack, release = np.exp(-32. / CTRL), np.exp(-2.25 / CTRL)
    current = 1.
    for i, target in enumerate(level):
        current = target + (current - target) * (attack if target < current else release)
        level[i] = current
    return level


def beds(mix, cuts, game, duck, arrangement):
    room = np.zeros((len(LAYERS), len(duck)), np.float32)
    for row in cuts:
        a = row["start"] * PER_FRAME
        b = a + row["duration"] * PER_FRAME
        name = row["ambience"]
        if name in MOTIFS:
            room[LAYERS.index(name), a:b] = MOTIFS[name]
            name = row.get("ambience_base", "blackout" if name == "steam" else "hall")
        room[:5, a:b] = np.asarray(ROOMS[name])[:, None]
        if listening(row):
            room[3, a:b] = .11
    room[:, -1] = room[:, -2]
    decay = np.exp(-3.5 / CTRL)
    tracks = {"snow": "cinema/music/snow_window", "fire": "cinema/music/hearth_fire",
              "hearth": "cinema/sound/motifs/hearth", "steam": "cinema/sound/motifs/steam"}
    for i, (name, values, pan) in enumerate(zip(LAYERS, room, (0., .16, -.18, .12, -.09, -.18, .14))):
        if not np.any(values):
            continue
        track = game / (tracks.get(name, "audio/" + name) + ".ogg")
        x = decode(track, name == "wind")
        volume, _ = signal.lfilter([1 - decay], [1, -decay], values, zi=[values[0] * decay])
        if i < 2 and "wind_stop" in arrangement:
            a, b = (frame * PER_FRAME for frame in arrangement["wind_stop"])
            volume[a:] = ROOMS["blackout"][i] * (1 - smooth(np.arange(len(volume[a:])) / (b - a)))
        loop(mix, x, 0, len(mix), 0, volume * (1. - .40 * duck), pan)
    noise = surface()
    muffled = behind_door(noise)
    for start, end, (on, door) in spans(cuts, lambda c: (c["gramophone"], c["door"])):
        if not on:
            continue
        a, b = start * PER_FRAME, end * PER_FRAME
        points = np.arange(a, b + 1)
        curve = np.zeros_like(duck)
        curve[a:b + 1] = smooth((points - a) / 16.) * smooth((b - points) / 30.)
        loop(mix, muffled if door else noise, start * FRAME, end * FRAME, 0, curve)


def score_envelope(arrangement, count):
    """与 Godot 同一帧表，留白只影响配乐，琴声、唱针和人声仍在。"""
    level = np.ones(count, np.float32)
    for rest in arrangement["rests"]:
        a, b, c, d = (frame * PER_FRAME for frame in rest["frames"])
        points = np.arange(max(a, 0), min(d + 1, count))
        level[points] = 1. - smooth((points - a) / (b - a)) + smooth((points - c) / (d - c))
    return level


def performance(mix, cinema, duck, take):
    name = take.get("name", "keys")
    motif = name.startswith("motifs/")
    clip = decode(cinema / ("sound" if motif else "music") / (name + ".ogg"), stereo=name == "keys")
    start = take["start"] * FRAME
    gap = take["frames"] * FRAME - len(clip)
    # FFmpeg 解码单页 Vorbis 偶尔省掉末端 128 个 32 kHz 采样。仅补静音尾部，保持起音位置。
    if (motif and 0 < gap < FRAME) or (gap == 192 and np.abs(clip[-gap:]).max() < .001):
        clip = np.pad(clip, ((0, gap), (0, 0)))
    elif abs(gap) > 1:
        raise ValueError(f"{name} 声音长度与动作帧表不符")
    points = (start + np.arange(len(clip))) / STEP
    control = np.interp(points, np.arange(len(duck)), duck)
    gain = take["gain"] + (take["speech_gain"] - take["gain"]) * control
    place(mix, clip, start, gain[:, None])


def music(mix, cuts, cinema, duck, arrangement):
    tracks = {}
    level = spotlight(cuts, len(duck)) * score_envelope(arrangement, len(duck))
    groups = list(spans(cuts, lambda r: (r["score"], r["score_start"])))
    for i, (start, end, (name, origin)) in enumerate(groups):
        if not name:
            continue
        if name not in SCORES:
            raise ValueError(f"未知配乐 {name}")
        if name not in tracks:
            tracks[name] = decode(cinema / "music" / (name + ".ogg"), True)
        begin = max(start, origin)
        if begin >= end:
            continue
        a, b = begin * PER_FRAME, end * PER_FRAME
        fade = round(1.45 * CTRL)
        tail = min(len(duck) - 1, b + fade)
        if i + 1 < len(groups):
            tail = min(tail, groups[i + 1][1] * PER_FRAME)
        points = np.arange(a, tail + 1)
        volume = np.ones_like(points, dtype=np.float32)
        if i > 0:
            volume *= np.sqrt(smooth((points - a) / min(b - a, fade)))
        if tail > b:
            volume *= np.sqrt(1 - smooth((points - b) / (tail - b)))
        curve = np.zeros_like(duck)
        curve[a:tail + 1] = volume * (.365 - .182 * duck[a:tail + 1]) * level[a:tail + 1]
        loop(mix, tracks[name], a * STEP, tail * STEP, origin * FRAME, curve)
    print(f"配乐 {len(tracks)} 首，共 {len(groups)} 段", flush=True)


def accents(mix, cuts, cinema, duck):
    clips = {}
    seen = Counter()
    for row in cuts:
        name = row["sfx"]
        if not name:
            continue
        seen[name] += 1
        if name == "blow":
            name = "thud"
        if name not in SFX:
            raise ValueError(f"未知拟音 {name}")
        if name not in clips:
            clips[name] = decode(cinema / "music" / (name + ".ogg"), name in ("cut", "shiver", "recall"))
        frame = row["start"] + row["offset"]
        if not 0 <= frame * FRAME < len(mix):
            raise ValueError(f"拟音起点越界 {name} {frame}")
        gain = SFX[name] * (1. - .26 * duck[frame * PER_FRAME])
        place(mix, clips[name], frame * FRAME, gain)
    print(f"转场及拟音 {dict(seen)}", flush=True)


def read_steps(path, cut_path, plan, lang="zh"):
    data = json.loads(path.read_text(encoding="utf-8-sig"))
    # 旧版默认在隔离目录按中文采集。英语片中的脚步不能沿用中文的对白闪避。
    if data.get("voice", "zh") != lang:
        raise ValueError(f"脚步与配音语言不匹配，请使用 steps.gd 重新采集 --voice={lang}")
    if (data["fps"] != FPS or data["frames"] != plan["frames"]
            or data["cut_sha256"] != hashlib.sha256(cut_path.read_bytes()).hexdigest()):
        raise ValueError("脚步记录与剪辑表不匹配，请重新运行 steps.gd")
    events = data["events"]
    if not events:
        raise ValueError("没有落脚记录")
    previous = 0
    for step in events:
        frame = step["frame"]
        if (not isinstance(frame, int) or not previous <= frame < plan["frames"]
                or step["actor"] not in plan["cast"] or step["surface"] not in ("drift", "oak", "stone", "rug")
                or not isinstance(step["variant"], int) or step["variant"] not in range(4)
                or not .9 <= step["pitch"] <= 1.1 or not 0 < step["gain"] <= .30):
            raise ValueError(f"无效的脚步记录 {step}")
        previous = frame
    return events


def footsteps(mix, game, events):
    # 游戏的 Footfalls 已计算遮幅、距离、对白和道具闪避。离线只重现变调及发声帧。
    raw, pitched = {}, {}
    for event in events:
        name = f'{event["surface"]}{event["variant"]}'
        if name not in raw:
            raw[name] = decode(game / "audio" / (name + ".ogg"))
        pitch = round(event["pitch"] * 1000)
        key = (name, pitch)
        if key not in pitched:
            pitched[key] = signal.resample_poly(raw[name], 1000, pitch, axis=0)
        place(mix, pitched[key], event["frame"] * FRAME, event["gain"])
    print(f"脚步 {len(events)} 次，前 81 秒 {sum(e['frame'] < 2430 for e in events)} 次", flush=True)


def render(plan, game, draft, steps=None, lang="zh"):
    if plan["fps"] != FPS:
        raise ValueError("只接受 30 fps 剪辑表")
    cuts = sorted(plan["cuts"] + plan.get("spaces", []), key=lambda c: c["start"])
    frames = plan["frames"]
    cursor = 0
    for row in cuts:
        if row["start"] != cursor or row["duration"] <= 0:
            raise ValueError(f"剪辑表在 {cursor} 帧处有断档或重叠")
        cursor += row["duration"]
    if cursor != frames:
        raise ValueError(f"总帧数 {frames} 与镜头合计 {cursor} 不符")
    mix = np.zeros((frames * FRAME, 2), np.float32)
    duck = np.zeros(frames * PER_FRAME + 1, np.float32)
    cinema = game / "cinema"
    arrangement = json.loads((cinema / "mixing/arrangement.json").read_text(encoding="utf8"))
    dialogue(mix, cuts, cinema, duck, lang)
    beds(mix, cuts, game, duck, arrangement)
    music(mix, cuts, cinema, duck, arrangement)
    performance(mix, cinema, duck, arrangement["keys"])
    for take in json.loads((cinema / "music/foley.json").read_text(encoding="utf8")):
        performance(mix, cinema, duck, take)
    accents(mix, cuts, cinema, duck)
    if steps is not None:
        footsteps(mix, game, steps)
    edge = min(len(mix) // 2, RATE // 4)
    mix[:edge] *= smooth(np.linspace(0., 1., edge))[:, None]
    edge = min(len(mix) // 2, RATE * 4)
    mix[-edge:] *= smooth(np.linspace(1., 0., edge))[:, None]
    if not np.isfinite(mix).all():
        raise ValueError("混音中有非有限值")
    wavfile.write(draft, RATE, mix)


def meter(path, true_peak):
    mode = "true" if true_peak else "sample"
    result = run("ffmpeg", "-nostdin", "-hide_banner", "-nostats", "-i", path,
                 "-af", f"ebur128=peak={mode}:framelog=verbose", "-f", "null", "-")
    text = result.stderr.decode("utf8", errors="replace").split("Summary:")[-1]
    loudness = float(re.search(r"I:\s+([-\d.]+) LUFS", text)[1])
    peak = float(re.search(r"Peak:\s+([-\d.]+) dBFS", text)[1])
    lra = float(re.search(r"LRA:\s+([\d.]+) LU", text)[1])
    print(f"{path.name}  I {loudness:.1f} LUFS  LRA {lra:.1f} LU  "
          f"峰值 {peak:.1f} {'dBTP' if true_peak else 'dBFS'}", flush=True)
    return loudness, peak


def master(draft, final, samples):
    # 全片只施加一个固定增益，避免持续自动增益抬高安静场景。二倍采样限幅并补偿前瞻延迟。
    loudness, _ = meter(draft, False)
    boost = -16. - loudness
    for attempt in range(3):
        filters = (f"volume={boost:.3f}dB,aresample=96000,"
                   "alimiter=limit=0.805:attack=5:release=100:level=0:latency=1,"
                   f"aresample=48000,apad=whole_len={samples},atrim=end_sample={samples}")
        run("ffmpeg", "-nostdin", "-v", "error", "-i", draft, "-af", filters,
            "-c:a", "pcm_s24le", "-y", final)
        integrated, peak = meter(final, True)
        if peak >= -1.:
            raise ValueError("真峰值达到或超过 -1 dBTP")
        if abs(integrated + 16.) <= .2:
            break
        boost += -16. - integrated
    else:
        raise ValueError("全片响度偏离 -16 LUFS")
    info = json.loads(run("ffprobe", "-v", "error", "-of", "json", "-show_streams", final).stdout)
    track, = info["streams"]
    if (track["channels"], track["sample_rate"], track["codec_name"], track["time_base"],
            track["duration_ts"]) != (2, str(RATE), "pcm_s24le", "1/48000", samples):
        raise ValueError(track)
    print(f"立体声 24 bit，每声道 {samples} 个采样，时长 {samples / RATE:.6f} 秒")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--game", type=Path, default=GAME)
    parser.add_argument("--lang", choices=("zh", "en"), default="zh", help="配音语言，默认中文")
    parser.add_argument("--cut", type=Path, help="默认读取 game/cinema/cut.json")
    parser.add_argument("--steps", type=Path, help="steps.gd 按正片摄影逐帧导出的脚步 JSON")
    parser.add_argument("--scratch", type=Path, help="临时目录，默认使用系统临时目录")
    args = parser.parse_args()
    cut_path = args.cut or args.game / "cinema/cut.json"
    plan = json.loads(cut_path.read_text(encoding="utf-8-sig"))
    steps = read_steps(args.steps, cut_path, plan, args.lang) if args.steps else None
    if args.output.exists():
        raise FileExistsError(args.output)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    if args.scratch:
        args.scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.scratch) as temp:
        draft, final = Path(temp) / "mix.wav", Path(temp) / "master.wav"
        render(plan, args.game, draft, steps, args.lang)
        master(draft, final, plan["frames"] * FRAME)
        shutil.move(final, args.output)


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as error:
        raise RuntimeError(error.stderr.decode("utf8", errors="replace")) from error
