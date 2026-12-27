"""剧情声音的剪辑点。用场号、台词号和相邻动作定位，两版混音共用同一份帧表。"""
import json
from pathlib import Path


# 从前一段内淡出，到右端所指镜头才开始渐入。两个斜坡的时长分别以帧计。
RESTS = (
    ("错音、门后的回答、艾琳改口", "call", "opening", 128, 91),
    ("封面上的名字、失手和空火柴", "01_060", "01_066", 61, 83),
    ("试杯、鞋跟与门把手", "02_004", "02_015", 52, 98),
    ("翻袖，露出落款", "02_029", "02_032", 41, 77),
    ("费恩复述半句话，印刷机停下", "02_036", "sleeve", 63, 105),
    ("拆护封、黄铜落桌，念第二十七页", "03_012", "03_020", 54, 97),
    ("父亲卖书的收据", "03_024", "scribe", 67, 103),
    ("琴盖上的名字", "03_036", "03_038", 52, 83),
    ("飞轮停转，楼上的杯声、母亲的声音与计时", "04_006", "decoy", 55, 98),
    ("合刃与纸屑", "04_038", "04_040", 49, 66),
    ("别碰！", "05_005", "05_007", 12, 79),
    ("走廊上只留下脚步和门闩", "05_010", "bills", 57, 74),
    ("背后的来人，空箱落地", "05_019", "05_020", 36, 70),
    ("脚步走远，罗伊叫不出名字", "05_024", "05_034", 43, 110),
    ("留给费恩的面包", "05_040", "coat", 62, 106),
    ("雪里脚印的方向", "prints", "06_003", 77, 80),
    ("温水和没伸出的锁舌", "latch", "06_020", 61, 84),
    ("只见过外套，琴前两人的等待", "06_036", "contract", 56, 110),
    ("童年的三音，等不到第四音", "07_011", "07_016", 80, 117),
    ("没有答应，试杯与重听原盘", "07_021", "ash", 57, 91),
    ("说到这里就停", "07_038", "letter", 52, 69),
    ("失约、蓝鲸失言和承认拆封", "08_004", "testimony", 16, 80),
    ("落针、借火、门后声与第二种敲门", "08_021", "08_029", 39, 66),
    ("还叫哥哥，风止、逃离与署名", "08_035", "ending", 78, 72),
)


def _arrangement(cuts, marks):
    rests = []
    end = -2
    for cue, first, after, fall, rise in RESTS:
        b, c = marks[first], marks[after]
        a, d = b - fall, c + rise
        if not end < a < b < c < d:
            raise ValueError(f"配乐淡入淡出重叠或倒置：{cue}")
        end = d
        # 放映机以当前曲名选曲线。跨场仍沿用同一条，切曲的余音也一起退下。
        scores = dict.fromkeys(cut["score"] for cut in cuts
                               if cut["start"] <= d and cut["start"] + cut["duration"] > a)
        for score in scores:
            rests.append(dict(cue=cue, score=score, frames=[a, b, c, d]))
    hand = marks["07_013"]
    keys = dict(start=hand + 68, frames=105, gain=.36, speech_gain=.21,
                notes=[["A4", hand + 76, 10, 40], ["D5", hand + 95, 10, 36],
                       ["E5", hand + 115, 12, 32]])
    return dict(keys=keys, rests=rests, wind_stop=[marks["window"], marks["thaw"]])


# 原声单位为毫秒。整帧向上取整，仅给不满一帧的混响尾部补静音。
MILLISECONDS = dict(wrong_keys=8000, breath=2200, strike=620, chair=1260, roll=2400, sleeve=910,
                    brass=660, turn_key=750, heel=1950, chimes=1650, contrast=1650)


def _foley(cuts, marks):
    takes = []

    def sound(name, start, gain, speech):
        frames = (MILLISECONDS[name] * 30 + 999) // 1000
        takes.append(dict(name=f"motifs/{name}", start=start, frames=frames,
                          gain=gain, speech_gain=speech))

    sound("wrong_keys", marks["call"], .36, .21)
    sound("strike", marks["strike"] + 75, .34, .22)
    sound("sleeve", marks["01_053"], .19, .11)
    sound("brass", marks["01_053"] + 20, .26, .15)
    sound("chair", marks["supper"] - 17, .24, .13)
    sound("roll", marks["spill"] + 46, .39, .24)
    sound("strike", marks["repeat"] + 39, .31, .19)
    sound("brass", marks["02_027"] + 72, .21, .12)  # 熨衣桌上的银币
    sound("sleeve", marks["02_031"] + 80, .23, .13)
    sound("chimes", marks["04_011"] - 12, .115, .085)  # 厨房里远听楼上
    sound("breath", marks["gasp"] + 4, .32, .21)
    sound("turn_key", marks["release"] + 29, .29, .18)
    for cut in cuts:
        effect = cut["foley"]
        start = cut["start"] + cut["offset"]
        if effect == "knock":
            sound("heel", start, .41, .27)
        elif effect == "glass":
            # 首次和供述隔门听，重放时唱机就在身边。
            distant = cut["shot"] == "prop:tea"
            sound("chimes", start, .285 if distant else .36, .19 if distant else .24)
        elif effect == "dull":
            # 杯勺落点 .04s、.48s。两击的 10,560 样本间距保留在同一条原声内。
            sound("contrast", start + 1, .36, .24)
        elif effect:
            raise ValueError(f"没有绑定的拟音：{effect}")

    # 剪刀相对菜单特写的首帧，门闩与敲门相对各自走廊长镜头的首帧。
    menu, shut, visit = marks["menu"], marks["return"] + 313, marks["room"]
    takes.extend([
        dict(name="paper_cut", start=menu - 52, frames=114, gain=.27, speech_gain=.16,
             snips=[menu - 43, menu + 4], paper=menu + 42),
        dict(name="latch", start=shut - 18, frames=33, gain=.31, speech_gain=.21, close=shut),
        dict(name="visitor", start=visit + 62, frames=33, gain=.38, speech_gain=.17,
             knocks=[visit + 68, visit + 79]),
    ])
    return sorted(takes, key=lambda take: take["start"])


def build(data, cinema: Path):
    """装配剪辑后调用。写表前先检查动作归属，防止改稿把音效留在旧位置。"""
    cuts = data["cuts"]
    marks = {scene["key"]: cuts[scene["index"]]["start"] for scene in data["scenes"]}
    lines = {cut["id"]: i for i, cut in enumerate(cuts) if cut["id"]}
    marks.update({code: cuts[i]["start"] for code, i in lines.items()})
    for mark, code, delta, shot in (
        ("strike", "01_044", 1, "hold"), ("opening", "01_051", 1, "view:snow"),
        ("gasp", "05_030", 1, "view:blackout"), ("spill", "01_062", 1, "hold"), ("repeat", "01_064", 1, "hold"),
        ("menu", "04_038", 1, "prop:menu"), ("return", "05_011", -1, "view:merchant"),
        ("window", "08_037", 1, "view:window"), ("release", "08_046", -1, "hold"),
        ("ending", "08_046", 1, "view:snow"),
    ):
        cut = cuts[lines[code] + delta]
        if cut["shot"] != shot or cut["id"]:
            raise ValueError(f"{mark} 与 {code} 的动作衔接已改变")
        marks[mark] = cut["start"]
    arrangement = _arrangement(cuts, marks)
    takes = _foley(cuts, marks)
    for path, table in (("mixing/arrangement.json", arrangement), ("music/foley.json", takes)):
        target = cinema / path
        target.parent.mkdir(exist_ok=True, parents=True)
        target.write_text(json.dumps(table, ensure_ascii=False, indent=1) + "\n",
                          encoding="utf-8", newline="\n")
