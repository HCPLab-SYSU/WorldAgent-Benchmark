"""Original closing performances. Camera cues carry no state-changing effects."""

from __future__ import annotations

from ..kernel import NAMES
from .library import lines


def _account(g):
    """Cross-chapter callbacks, respecting the testimony and the witness's fate."""
    pieces = [
        (
            "detective",
            "只有大厅的钟快七分。十六点五十五，夜校的电话接进书房，主人说刚喝过药，身上难受。",
            "neutral",
            "turn",
            "wide",
        ),
        (
            "detective",
            "五十六分，护士当面听他答话。十七点零二分，医生验毕。作家先生，我要问您的是更早的那通电话。",
            "guarded",
            "point",
            "two",
        ),
        (
            "writer",
            "这回倒怪我太多嘴。要不是我写了那张条子，您知道该上哪儿找我吗？",
            "guarded",
            "refuse",
            "over",
        ),
        (
            "detective",
            "您签过字。十六点五十一，自己亲手按下校字键。您说用的是作家房墙上那一部。",
            "neutral",
            "read",
            "close",
        ),
        (
            "writer",
            "我连那边没人接都告诉您了。查一查我房里的五号机，您还指望查到什么？",
            "angry",
            "turn",
            "over",
        ),
        (
            "detective",
            "您的五号机没拨这通电话。呼叫从门廊六号发往餐厅七号，确实没人接。那一分，紧跟着窗边的交盘。",
            "neutral",
            "offer",
            "detail",
        ),
        (
            "narrator",
            "作家捏住那张纸的两个角。纸在他手里振动，旁边的一杯水却一圈波纹也没有。",
            "neutral",
            "none",
            "two",
        ),
        (
            "doctor",
            "一分钟。您说他来得及从窗边赶到话机旁？中间还得给人换一只杯子。",
            "guarded",
            "think",
            "close",
        ),
        (
            "detective",
            "连交还托盘一起试过两回，四十一秒，四十八秒。衬纸上的五格宽圈压住四格窄圈，撕角前杯子已经换过。",
            "neutral",
            "turn",
            "two",
        ),
        (
            "butler",
            "十六点五十，开山一响，我把盘子交了出去。那扇窗得用两只手扣。我背朝着人，玻璃里也看不见脸。",
            "sad",
            "hold",
            "close",
        ),
        (
            "detective",
            "这份证词由我具名转述。强音里，两只白杯一出一入。起盘时，右袖在银把上挂了一下，袖上银羽笔的笔尖有个结。"
            if g.flag(4) > 0
            else "公示的小图只画了笔尖留结的袖纹。另有目击原话，强音里，两只白杯一出一入。起盘时，右袖刮到了银把。",
            "neutral",
            "point",
            "over",
        ),
        (
            "detective",
            "银把内缝夹着靛蓝和米白的断绦。两股蓝绞一股白，三圈回一针。作家那件甲号礼服，右袖内侧正缺这么一截。",
            "guarded",
            "inspect",
            "detail",
        ),
        ("writer", "你们不是查到那件紫衣服借出去过？", "urgent", "turn", "close"),
        (
            "detective",
            "您提醒得好。医生借的也有三道横针，袖子跟甲号一样长。请医生自己说说，下摆到哪儿？",
            "neutral",
            "read",
            "over",
        ),
        (
            "doctor",
            "过了膝盖。归还卡上量过，那是乙号长外套。两点一刻已经还回去了。",
            "neutral",
            "think",
            "two",
        ),
        (
            "narrator",
            "作家把右手藏到了左臂下面。桌上那张袖口描图，他却遮不住。",
            "neutral",
            "none",
            "detail",
        ),
        (
            "detective",
            "您在琴边掉了颗扣子，还记得吗？您和钢琴家当面核过。十六点四十九，齐胯的甲号礼服就穿在您身上。",
            "soft",
            "think",
            "close",
        ),
        (
            "detective",
            "前一分钟，您穿着它。后一分，您就在门廊，却把自己写回了房间。中间那一分，我指认接盘换杯的人是您。",
            "neutral",
            "write",
            "wide",
        ),
        (
            "writer",
            "好。就算我在那儿。为什么我要伤害一个出钱让我写书的人？",
            "angry",
            "refuse",
            "over",
        ),
        (
            "detective",
            "十六点十七，您拆过那份启事。冬六正文只结八十，您却签领两袋，各八十。明早八点一到，多领的那袋就要追还。",
            "guarded",
            "offer",
            "two",
        ),
        (
            "narrator",
            "桌上的两份收据被推在一起。作家避开第一笔，又避开第二笔。最后他的手指搁在中间那道缝里。",
            "neutral",
            "none",
            "detail",
        ),
        (
            "writer",
            "老师给我的是一页页散纸。一半字还错着。我熬了多少个冬天，才让你们今天肯念上面的话。",
            "sad",
            "hold",
            "close",
        ),
        (
            "detective",
            "那您可还记得，她在末尾给自己留的是第几格？",
            "neutral",
            "think",
            "two",
        ),
        ("writer", "印厂说，只能有一个名字。", "guarded", "turn", "close"),
        (
            "detective",
            "第十三格。主人亲笔准了撤名，这笔账也记着。可甲一九、甲二一，两张领款单，又是谁签的？",
            "neutral",
            "refuse",
            "over",
        ),
        (
            "narrator",
            "没有人去看钟。直到一粒煤在炉子里炸开，作家才重新抬起头。",
            "neutral",
            "none",
            "wide",
        ),
        (
            "writer",
            "我自己签的。……他去扣窗的时候，我把盘子放在窄几上，拿走那只蓝点杯，换了我带来的那一只。",
            "sad",
            "hold",
            "close",
        ),
        ("butler", "我就在那儿。我只是背过了身。", "sad", "think", "over"),
        ("doctor", "写下他刚才说的原话。别替他多写一个字。", "urgent", "write", "two"),
    ]
    if g.flag(2) > 0:
        pieces += [
            (
                "butler",
                "下午那一回我放了手。我的口供上已经有这一句了。",
                "neutral",
                "nod",
                "close",
            ),
            (
                "detective",
                "它让调查绕了一段弯路。肯把它写进去，才有了今天这张图。",
                "soft",
                "offer",
                "two",
            ),
        ]
    else:
        pieces += [
            (
                "butler",
                "我在交班时只念过杯子出了差错。原件上没念的那一段，能不能现在当众补上？",
                "sad",
                "read",
                "close",
            ),
            (
                "detective",
                "可以。就照您当时写下的，从松开托盘的时候念起。",
                "soft",
                "nod",
                "two",
            ),
        ]
    if g.flag(6) > 0:
        pieces += [
            (
                "detective",
                "我还要附上大厅纪念照背后那道批示。死人也会留下该回答的问题。",
                "neutral",
                "offer",
                "detail",
            ),
            (
                "doctor",
                "那就原样交出去。别因为他躺在楼上，便给他一本干净的账。",
                "guarded",
                "write",
                "two",
            ),
        ]
    else:
        pieces += [
            (
                "detective",
                "相框背后的改样令已经封好了。明早启封时，请您也在旁边看看。",
                "neutral",
                "offer",
                "detail",
            ),
            (
                "doctor",
                "我记下了。封缝左边是她的字，右边是您的。明早我替两位核一遍。",
                "neutral",
                "nod",
                "two",
            ),
        ]
    return pieces


FIRST = {
    "F1": [
        ("butler", "名单怎么办？", "guarded", "hold", "close"),
        (
            "detective",
            "先收好原件。明早谁愿意来核数，谁就坐在这张桌边。十三号那一栏，留着代号就行。",
            "neutral",
            "turn",
            "over",
        ),
        ("doctor", "我以为雪停了，就会有人急着走。", "soft", "think", "wide"),
        ("narrator", "医生说完，先把自己的大衣又挂回了门后。"),
    ],
    "F2": [
        (
            "narrator",
            "签字时，剩下的第三支笔滚到了桌边。管家下意识地伸手去接。",
            "sad",
            "none",
            "detail",
        ),
        (
            "butler",
            "商人总把笔搁在这儿。说那块木头洼了一点儿，不会滚下来。",
            "sad",
            "hold",
            "close",
        ),
        (
            "detective",
            "他约的是九点。我们知道他害怕。刚才认下的是下午那只杯子。九点进过他门的人，我还要查。",
            "sad",
            "read",
            "over",
        ),
        (
            "doctor",
            "把两件事分开记吧。九点那一页，我先签下赶到时看到的情形。",
            "neutral",
            "nod",
            "two",
        ),
        (
            "narrator",
            "你在未能救回的那个人名下写完最后一行。墨水在凹处积成了一个小点。",
        ),
    ],
    "F3": [
        (
            "narrator",
            "管家往前走了一步。你抬手，请众人先听完自己的依据。",
            "urgent",
            "none",
            "wide",
        ),
        (
            "doctor",
            "请把这个人有机会做的事，和确实做过的事，分在两栏写。",
            "guarded",
            "write",
            "two",
        ),
        ("detective", "好。第一栏……", "guarded", "read", "close"),
        (
            "narrator",
            "第一栏很快就写满了。第二栏的题头下面，一个字也没有。",
            "sad",
            "none",
            "detail",
        ),
        (
            "narrator",
            "天亮后，门外有人叫你的名字。这回要你解释的，是昨晚写在别人名下的罪。",
        ),
    ],
    "F4": [
        (
            "narrator",
            "门外有一阵铃声。医生站起来，向门缝张望。",
            "urgent",
            "none",
            "wide",
        ),
        ("doctor", "车走了？", "urgent", "turn", "two"),
        (
            "detective",
            "我只叫人看住门，没有叫他们把它锁上。",
            "guarded",
            "think",
            "close",
        ),
        ("butler", "行李少了一件。号码签还挂在这儿。", "urgent", "offer", "detail"),
        ("narrator", "风把签子吹向门外。你第一次听见马蹄声时，车已经绕过路口。"),
    ],
    "F5": [
        (
            "narrator",
            "大厅早已敲过十二下。又过了七分钟，怀表的两根针在顶上合拢。你把笔尖在纸上蹭干净。",
            "sad",
            "none",
            "wide",
        ),
        (
            "butler",
            "园丁守着内闩，大门还关着。赶车的人也都留下了。",
            "guarded",
            "hold",
            "close",
        ),
        (
            "detective",
            "是的。可光把人留下，不会让一份缺口供的案子长出口供。",
            "sad",
            "write",
            "over",
        ),
        ("doctor", "这页别撕。后来的人也该知道哪条路走不通。", "soft", "offer", "two"),
    ],
    "F6": [
        (
            "narrator",
            "机房的钟敲响了。地脚灯只够照亮一只鞋。第二声响时，那只鞋退回了黑暗。",
            "urgent",
            "none",
            "detail",
        ),
        ("detective", "把门锁上！不要出来。", "urgent", "refuse", "close"),
        (
            "narrator",
            "里面的门闩插进槽里。你听见了，很清楚。那是你最后听清的一件事。",
            "sad",
            "none",
            "wide",
        ),
    ],
    "F7": [
        (
            "narrator",
            "管家把原账放在两份收据上。上了年头的皮面干得发白，只有一个地方留着手印。",
            "neutral",
            "none",
            "detail",
        ),
        (
            "butler",
            "我在这儿守了二十多年。今天头一回看懂，为什么他们舍不得烧那几页。",
            "soft",
            "read",
            "close",
        ),
        ("doctor", "追偿数额可以念。人名该由谁念？", "guarded", "turn", "over"),
        (
            "detective",
            "允许公开的，就照本人写的念。剩下的交回他们自己手里。",
            "neutral",
            "nod",
            "two",
        ),
    ],
    "F8": [
        (
            "doctor",
            "十三号。见证用的回执只写了编号和应付栏。两份都对得上。",
            "neutral",
            "write",
            "close",
        ),
        ("detective", "代领人的名字、住处，还有亲笔呢？", "neutral", "think", "two"),
        ("doctor", "都封着。我只能替面前这两栏作证。", "soft", "nod", "close"),
        (
            "narrator",
            "你们把两张回执拆开。送去夜校的那张纸上，连墨色也和留在庄园的一样深。",
            "soft",
            "none",
            "detail",
        ),
    ],
    "F9": [
        (
            "narrator",
            "钢琴家把一页手稿放在账册旁。她把长桌边一把空椅推近一点，给明早来核账的人腾出地方。",
            "soft",
            "none",
            "wide",
        ),
        (
            "pianist",
            "这是老师写给我们的。她说，写完了就大声念，念不顺的地方，是笔尖在替人撒谎。",
            "sad",
            "read",
            "close",
        ),
        ("detective", "您想先念哪一句？", "soft", "nod", "over"),
        ("pianist", "先念她的名字。念完了，再念书。", "relieved", "hold", "two"),
        (
            "narrator",
            "她把第一页递给下一个人。这页纸周游了整间大厅，最后才回到她手里。",
            "soft",
            "none",
            "detail",
        ),
    ],
}


def curtain(g, ending):
    success = ending in {"F1", "F2", "F7", "F8", "F9"}
    seq = _account(g) if success else []
    seq += FIRST[ending]
    if success:
        if g.flag(1) > 0:
            seq.extend(
                [
                    ("pianist", "护士说，您替我留了半句话。", "soft", "turn", "over"),
                    (
                        "detective",
                        "等您想听的时候，问话和回答两句都在。",
                        "soft",
                        "nod",
                        "two",
                    ),
                    (
                        "pianist",
                        "我明天请她亲口念。今天先让我坐一坐。",
                        "sad",
                        "hold",
                        "close",
                    ),
                ]
            )
        else:
            seq.extend(
                [
                    (
                        "pianist",
                        "护士写下的那两句话，我读了好多遍。",
                        "sad",
                        "read",
                        "close",
                    ),
                    (
                        "detective",
                        "我不该替您猜他当时的语气。",
                        "soft",
                        "refuse",
                        "over",
                    ),
                    (
                        "pianist",
                        "您没写。我后来想起来了，他说话时总是先吸一小口气。",
                        "soft",
                        "nod",
                        "two",
                    ),
                ]
            )
    if ending == "F3":
        named = NAMES[g.k.facts["deposition"]["suspect"]]
        seq.insert(
            0,
            (
                "detective",
                "我要指认的是" + named + "。这是我愿意签名的结论。",
                "guarded",
                "write",
                "close",
            ),
        )
    if ending == "F2":
        seq.append(
            (
                "detective",
                "留下的账还可以查。空下的椅子不能再交代一句话。",
                "sad",
                "turn",
                "wide",
            )
        )
    if success and not g.data["original"]:
        seq.append(
            (
                "narrator",
                "商人的副联、东翼旧柜取出的银灰底联和两张正单都装进了袋子。目录里写着原账的那一行，永远缺了页数。",
                "sad",
                "write",
                "detail",
            )
        )
    return lines(seq)
