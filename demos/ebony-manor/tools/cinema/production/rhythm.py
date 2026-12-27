"""按动作逐场配时。台词、反应、物件特写和上下场共用同一份表。"""
# 稳定场号、入场帧和第一个表演段。改动场内对白不会把后半片推离章节。
SCENES = [
    ("call", 0, 0),
    ("news", 1800, 15),
    ("supper", 3510, 27),
    ("match", 4770, 37),
    ("tray", 5723, 46),
    ("exam", 7798, 62),
    ("iron", 8752, 70),
    ("goodnight", 10437, 82),
    ("sleeve", 11740, 94),
    ("rabbit", 12982, 103),
    ("page", 14289, 113),
    ("scribe", 16189, 126),
    ("oil", 18305, 143),
    ("steam", 19716, 156),
    ("press", 20916, 165),
    ("decoy", 22816, 181),
    ("butter", 25129, 200),
    ("bills", 27148, 214),
    ("blow", 28077, 222),
    ("watch", 29999, 239),
    ("coat", 31941, 253),
    ("prints", 33157, 263),
    ("latch", 34505, 271),
    ("soot", 35982, 283),
    ("flowers", 37164, 291),
    ("promise", 37875, 297),
    ("contract", 38896, 304),
    ("song", 41029, 317),
    ("cups", 42516, 329),
    ("ash", 44449, 342),
    ("letter", 45748, 352),
    ("testimony", 48099, 372),
    ("attack", 50021, 387),
    ("room", 50449, 391),
    ("brother", 51339, 399),
    ("thaw", 52042, 405),
    ("escape", 52370, 408),
    ("byline", 52863, 411),
]

# 触键与望门、火柴交接、托盘、冷茶、朗读邀请函、酒杯和重新确认借火。
# 每段帧长和开口前的等待。录音尾部的空间留给回答者。
FIRST = [
    (240, 0), (122, 9), (151, 4), (84, 18), (213, 10),
    (60, 0), (105, 15), (120, 0), (93, 3), (102, 10),
    (108, 0), (69, 0), (168, 11), (90, 0), (75, 0),
    (102, 0), (81, 0), (247, 15), (162, 5), (59, 4), (99, 11),
    (186, 10), (174, 0), (148, 23), (153, 14), (158, 31), (141, 5),
]
DINNER = [(115, 6), (167, 9), (124, 8), (146, 13), (104, 5),
          (146, 14), (54, 0), (130, 7), (148, 4), (126, 0)]
RECALL = [(105, 9), (42, 0), (115, 5), (84, 0), (60, 0),
          (153, 4), (138, 25), (95, 12), (161, 19)]

HOLDS = {**dict(enumerate(FIRST + DINNER + RECALL)), 192: (163, 6), 319: (127, 3), 409: (244, 12)}
# 两语较长者播完之后，仍须为反应留足时间。少数句先留入画动作。
PAUSE = {61: (2, 60), 84: (6, 12), 86: (5, 16), 155: (9, 21),
         165: (31, 26), 174: (43, 14), 179: (14, 24), 196: (6, 24),
         207: (8, 12), 227: (6, 16), 232: (20, 6), 237: (15, 12),
         246: (12, 23), 295: (5, 24), 320: (17, 16), 327: (10, 21),
         334: (14, 13), 338: (22, 24), 350: (12, 16), 359: (12, 10),
         369: (19, 12), 379: (8, 12), 403: (13, 15), 415: (8, 15)}
MINIMUM = {77: 162, 81: 140, 86: 96, 113: 134, 120: 145, 165: 109, 213: 182, 227: 86, 412: 106, 415: 75}


def arrange(data):
    cuts = data["cuts"]
    for j, (key, start, first) in enumerate(SCENES):
        scene = data["scenes"][j]
        assert scene["index"] == first and scene["key"] == key, (scene, first)
        _, end, last = (SCENES + [("end", data["frames"], len(cuts))])[j+1]
        flex = {}
        for i in range(first, last):
            row = cuts[i]
            row["cue"] = row["id"] or f"{key}.{i-first+1:02}"
            duration = max(row["length"], row["length_en"])
            if i in HOLDS:
                span, lead = HOLDS[i]
                if duration + lead > span:
                    raise ValueError(f"{row['cue']} 缺 {duration+lead-span} 帧")
                row.update(duration=span, lead=lead)
                continue
            if not row["voice"]:
                continue
            lead, tail = PAUSE.get(i, (4 if row["shot"] == "enter" else 2, 3))
            row.update(lead=lead, duration=max(36, MINIMUM.get(i, 0), duration + lead + tail))
            weight = {"sad": 1.6, "afraid": 1.1, "sharp": .3, "firm": .48, "low": 1.25,
                      "warm": .83, "think": 1.05, "shock": .55}.get(row["mood"], .8)
            if row["text"].endswith(("？", "！")):
                weight *= .62
            if row["shot"] == "enter":
                weight += .65
            if i == last - 1:
                weight += .72
            flex[i] = .2 if i in PAUSE else weight
        spare = end - start - sum(row["duration"] for row in cuts[first:last])
        if spare < 0 or (spare and not flex):
            raise ValueError(f"{key} 场可用余帧 {spare}，需调整本场")
        used = 0
        share = 0.
        for i, weight in flex.items():
            share += spare * weight / sum(flex.values())
            extra = round(share) - used
            used += extra
            cuts[i]["duration"] += extra
            cuts[i]["lead"] += min(round(extra * .32), 16)
        assert sum(row["duration"] for row in cuts[first:last]) == end - start
