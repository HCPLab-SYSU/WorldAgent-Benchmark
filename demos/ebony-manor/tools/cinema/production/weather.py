"""剪辑中的无人物镜头。接入点、镜头名、帧长、银幕起止钟点见 docs/screenplay/weather.md。"""
from collections import defaultdict

SHOTS = (
    (0, "track", 162, "06:55", "07:00"),
    (0, "avenue", 168, "07:00", "07:01"),
    (0, "lantern", 108, "07:01", "07:02"),
    (0, "chimney", 138, "07:02", "07:03"),
    (0, "threshold", 144, "07:03", "07:04"),
    (0, "fanlight", 132, "07:04", "07:04"),
    (0, "lacquer", 108, "07:04", "07:04"),
    (5, "landing", 93, "07:04", "07:05"),
    (10, "westpass", 129, "07:06", "07:07"),
    (15, "winter_window", 174, "07:07", "07:18"),
    (15, "fanlight_later", 138, "07:18", "07:30"),
    (17, "ember", 105, "07:30", "07:36"),
    (23, "pier", 102, "07:36", "07:36"),
    (27, "winter_night", 144, "19:36", "19:36"),
    (30, "seat", 96, "19:36", "19:36"),
    (43, "westreturn", 102, "07:48", "07:48"),
    (50, "breakfast", 102, "09:48", "09:48"),
    (62, "handle", 111, "09:48", "10:48"),
    (70, "range", 123, "10:48", "12:36"),
    (82, "east_sun", 147, "12:36", "16:45"),
    (82, "east_night", 120, "17:30", "23:06"),
    (103, "ice", 144, "07:36", "10:06"),
    (116, "seat_day", 93, "12:36", "12:36"),
    (137, "lacquer_day", 96, "15:48", "15:48"),
    (143, "engine_smoke", 162, "07:08", "07:21"),
    (156, "range_cold", 138, "07:36", "10:36"),
    (181, "salon_door", 123, "20:09", "20:48"),
    (200, "blue_table", 162, "05:02", "05:36"),
    (212, "backlight", 156, "05:36", "11:36"),
    (214, "east_late", 117, "11:46", "14:42"),
    (222, "rail", 102, "14:42", "15:36"),
    (253, "morning_table", 153, "01:36", "09:36"),
    (271, "frost", 135, "09:54", "12:36"),
    (283, "pantry", 102, "12:36", "15:36"),
    (291, "greenhouse", 123, "15:36", "17:36"),
    (297, "winter_dusk", 150, "17:36", "20:36"),
    (329, "west_eve", 138, "11:36", "19:36"),
    (342, "cold_glass", 135, "19:36", "21:00"),
    (342, "glass_morrow", 132, "08:15", "13:36"),
    (411, "release", 174, "17:36", "17:36"),
)
WEATHER = {"track", "avenue", "lantern", "chimney", "winter_window", "pier", "winter_night",
           "ice", "engine_smoke", "greenhouse", "winter_dusk", "cold_glass", "glass_morrow", "frost"}


def clock(line):
    h, m = map(int, line.split(":"))
    if not (0 <= h < 24 and 0 <= m < 60):
        raise ValueError(line)
    return 3600 * h + 60 * m


def insert(data):
    """保留动作的场记号，更新所有母带、场次、入场、章节共用的绝对帧。"""
    fps, scenes, cuts = data["fps"], data["scenes"], data["cuts"]
    before = defaultdict(list)
    for index, name, duration, a, b in SHOTS:
        assert 0 <= index < len(cuts) and duration > 0
        before[index].append((name, duration, clock(a), clock(b)))
    assert len({s[1] for s in SHOTS}) == len(SHOTS)
    old_frames = data["frames"]
    data["frames"] += sum(x[2] for x in SHOTS)
    spaces = data["spaces"] = []
    now = 0
    music, start = "", 0
    for index, row in enumerate(cuts):
        scene = scenes[row["scene"]]
        chapter = data["chapters"][row["chapter"]]
        if index == chapter["index"]:
            chapter["start"] = now / fps
        if row["score"] != music and index != 411:
            music, start = row["score"], now
        for name, span, dawn, dusk in before[index]:
            # 布景实况查世界时间，日内天光另算。开场和昨晚在世界采样起点以前。
            origin = (scene["time"] + 27360) // 86400
            if name in {"cold_glass", "winter_night", "seat"}:
                origin -= 1
            world = max(0, origin * 86400 + dawn - 27360)
            base = "blackout" if world >= 172800 else "hall"
            room = "winter" if name in WEATHER else base
            if name in {"release", "threshold", "salon_door", "handle", "lacquer", "lacquer_day", "westpass", "rail"}:
                room = "quiet"
            elif name in {"ember", "seat", "seat_day", "fanlight"}:
                room = "hearth"
            elif name in {"range", "range_cold"}:
                room = "steam"
            spaces.append(dict(space=name, before=index, start=now, duration=span,
                               chapter=row["chapter"], scene=row["scene"], shot="space:" + name,
                               cue="space." + name, world_time=world, dawn=dawn, dusk=dusk,
                               score=music, score_start=start, ambience_base=base, ambience=room,
                               id="", speaker="", peer="", text="", voice="", lead=0, length=0,
                               length_en=0, mouth="", action="still", mood="calm", record=False,
                               vo=False, door=False, gramophone=False, card="", intro="",
                               foley="", sfx="", offset=0))
            now += span
        if index == scene["index"]:
            scene["start"] = now
        if row["shot"] == "enter":
            scene["arrivals"][row["speaker"]] = now
        if index == 411:
            music, start = row["score"], data["frames"] - (old_frames - row["score_start"])
        row.update(start=now, score_start=start)
        now += row["duration"]
    assert now == data["frames"] and 25 * 60 * fps <= now <= 50 * 60 * fps
    print(f"{len(spaces)} landscape shots / {now} frames / {now / fps:.2f}s")
