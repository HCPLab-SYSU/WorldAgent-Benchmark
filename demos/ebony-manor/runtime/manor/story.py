"""Chinese player-facing prose for the six-room and full-estate cases.

Only the host passes information the detective may reference.  This module never
evaluates an accusation, runs NPC behaviour, or queries the private world.
"""

EVIDENCE = {
    "E1": {
        "title": "半张账页",
        "source": "书房 · 书桌墨垫下",
        "text": "同一笔版税记了两次支取，金额被刮去了。纸背是主人的批注：“找作家问清楚。送药时再谈。”",
    },
    "B0": {
        "title": "管家的原话",
        "source": "管家 · 初次陈述",
        "text": "“从我端起药杯，到老爷亲手接过去，托盘一直在我手上。连过门槛，我也没腾出手来。”",
    },
    "E2": {
        "title": "更正口供",
        "source": "管家 · 送药交接",
        "text": "“16:50，我把托盘交给了作家。我回头时，看见他把上面的药杯拿走，换了另一只。”",
    },
    "E3": {
        "title": "商人的副联",
        "source": "商人 · 付款签收联",
        "text": "背面记着一通电话。“16:55，先生说刚喝下药，突然很不舒服。”另有一行小字：“今晚九点，请别让我一个人等。”",
    },
    "E4": {
        "title": "医生的检验报告",
        "source": "医生 · 现场药杯",
        "text": "书房杯底的残留物可以解释死者的症状。发作时间应在 16:50 至 17:00 之间。报告没有提到谁端过药。",
    },
    "E5": {
        "title": "红皮原账",
        "source": "大厅 · 管家当面移交",
        "text": "账目横跨数年。逐笔对照，许多本该由别人领取的版税都进了同一个人的口袋。末页保留了每一位受害人的签章。",
    },
    "PK": {
        "title": "药瓶的蜡封",
        "source": "厨房 · 出餐簿与送药托盘",
        "text": "出餐簿里夹着管家签收的标签。“16:45，收瓶一只，蜡封完好。”托盘上药瓶的半圈封蜡，恰能拼回标签上那一半。药瓶交出时还没拆封。",
    },
    "PD": {
        "title": "谱页上的休止符",
        "source": "餐厅 · 钢琴谱架",
        "text": "末曲旁记着起止时间“16:50—17:00”。一段用铅笔添上的休止符割断了长音，旁边画着两短一长的三道记号。",
    },
    "PY": {
        "title": "喷泉边的靴印",
        "source": "后庭 · 通往柴房的雪地",
        "text": "一行深靴印压在新扫出的路上，朝着柴房去。每隔一步，左靴跟都缺一角。来路上找不到同样的回程脚印。",
    },
    "PW": {
        "title": "装油登记簿",
        "source": "柴房 · 油壶旁",
        "text": "猎人签收空罐的时间是 16:46，交回满罐是 17:05。另有一行小字，“留一罐备用油，置柴垛旁”。",
    },
    "PC": {
        "title": "蓝牌下的铃线",
        "source": "东翼长廊 · 侍者铃板",
        "text": "蓝牌刻着“书房”。细线绕过门楣，铃旁注明“急唤，两短一长”。餐厅就在听得清铃声的地方。铃牌没有记下是谁拉了线。",
    },
    "PI": {
        "title": "送药前的医嘱",
        "source": "医生房 · 医嘱登记簿",
        "text": "今日一栏写着“16:45 送服，药液澄清，无沉淀”。护士在领药处签了字。喝药后那只杯子的情形，还得找她核实。",
    },
    "PA": {
        "title": "绣着羽笔的紫袖",
        "source": "女仆房 · 缝纫台",
        "text": "紫呢袖口沾了一小点褐色污迹，银线绣的羽笔在笔尖处打了一个结。缝补签上写着“作家礼服，左右袖同纹”。",
    },
    "PT": {
        "title": "一稿两领",
        "source": "作家房 · 打字机旁的票据",
        "text": "同一份手稿、同一个结算期，却有两张版税收据，都由作家签领。主人在第二张背后批了四个字，“明日追索”。",
    },
    "TC": {
        "title": "传菜窗里的空杯",
        "source": "厨师 · 厨房",
        "text": "“我递出去的是封好的瓶子和一只空杯。管家就在传菜窗那头拆蜡、倒药。我手里这把汤勺，从头到尾没离过灶台。”",
    },
    "TP": {
        "title": "被截断的长音",
        "source": "钢琴家 · 餐厅",
        "text": "“16:50 到 17:00，我只弹了半支曲子。两短一长，铃声截断了我手下的长音。接着我听到主人的声音，他说刚喝了药，难受得很。”",
    },
    "TG": {
        "title": "园丁清扫的时刻",
        "source": "园丁 · 后庭",
        "text": "“16:40 我扫净了喷泉到柴房的路。五点我还在那儿。只见一行脚印往柴房去，没人从这条路回来。”",
    },
    "TH": {
        "title": "左脚的旧靴",
        "source": "猎人 · 柴房",
        "text": "“缺了块跟的那双靴子是我的。进了柴房我就守着油泵，从签收第一只空罐到交回最后一罐，一步都没离开。”",
    },
    "TL": {
        "title": "一杯凉透的茶",
        "source": "老妇人 · 柴房",
        "text": "“猎人左靴缺的那角，我答应替他补。见他进来装油，我倒了杯热茶。一直到他交完罐子，茶都凉透了，他没出过这间屋。”",
    },
    "TN": {
        "title": "药液里的白渣",
        "source": "护士 · 医生房",
        "text": "“药送出去前我亲自验过，很清。16:50 到 17:00 之间，主人突然发病。我看了他喝过的杯子，杯底全是细细的白渣。”",
    },
    "TM": {
        "title": "女仆看见的手",
        "source": "女仆 · 亲眼所见",
        "text": "“我去收衣裳，隔着门缝，看见一只手把托盘上的药杯换了。是紫袖口，一支银羽笔，笔尖有个小结。那人的脸，我没看见。”",
    },
    "TX": {
        "title": "辗转而来的口信",
        "source": "女仆原话 · 经护士转告医生",
        "text": "医生复述护士带来的口信。女仆看见一只绣着银羽笔的紫袖伸向托盘，换走了药杯。这条口信源自女仆，护士和医生都不是这份证言的独立目击者。",
    },
}

ENDINGS = {
    "F1": {
        "title": "灯下归人",
        "text": "作家合上了笔。重复支取的版税给了他灭口的理由，目击者的说法和发作的时刻把他留在了那只药杯旁。商人平安。你在谋杀案的末尾签了字，版税一栏却还留着许多空白。",
    },
    "F2": {
        "title": "空椅",
        "text": "你把送药和换杯的时刻一一排开。在作家的名字下，你写明了冒领版税的来龙去脉。收杯碟时，你的手停在一把空椅上。商人没能活过九点。他要说的最后一句话，谁也没听到。",
    },
    "F3": {
        "title": "错指",
        "text": "你念出那个名字，厅里响起一片如释重负的叹息。被带走的人只问了一句：“您亲眼见过吗？”你低头重读笔录，发现自己竟把一句猜想抄进了证词栏。你指认了无辜的人。",
    },
    "F4": {
        "title": "雪地车辙",
        "text": "风停了。沿着敞开的庄园大门，两道车辙一直伸进林子里。有人提了灯，想替你照清雪上的脚印。你走到路口才明白，眼前这条路已经把凶手送出了你的调查范围。",
    },
    "F5": {
        "title": "封门至午夜",
        "text": "第十二声钟响。内闩还牢牢地扣着，庄园里没有人从这道门逃走。交案的人摆好纸笔，等你念出一个有证据支持的名字。你把纸翻过来，在背面写下了仍待查证的事。",
    },
    "F6": {
        "title": "暗廊",
        "text": "门槛上一点光也没有。你听见门轴轻响，伸出手，才发现来人已经到了身侧。走廊里只剩钟声。商人活了下来。次日清晨，他从你冰冷的手边拾起手记，最后一行只有半个字。",
    },
    "F7": {
        "title": "账上有名",
        "text": "你把作家调换药杯的经过写进案卷，随后当众翻开红皮账本。商人每核对一枚签章，就念出一个被夺走版税的名字。一张纸写满了，你又翻开一页。追偿就从这里开始。",
    },
    "F8": {
        "title": "无名回执",
        "text": "作家的罪行已写进案卷。医生见证封缄，原账交由第三方保管。商人等着那最后一个名字，直到听见你只念了一个编号，才把手松开。这张凭号追偿的回执上，签名处留着一行空白。",
    },
}

_OPENING = (
    "一封迟到的信",
    "“主人死在书房。”医生递来一只信封。“商人约您九点见。管家八点半交班，九点炉工焚纸。午夜前，请告诉我，谁动过他的药杯？”",
    "doctor",
)

# Statements here describe only a completed action.  In particular, a promise
# does not grant the detective any knowledge of its eventual fulfilment.
_LINES = {
    "search": (
        "墨垫下的蓝纸",
        "蓝纸只剩一半。两行支取记着同一笔版税。翻到背面，主人写着“找作家问清楚。送药时再谈”。得找端托盘的人问问。",
        "detective",
    ),
    "ask:butler": ("送药的人", EVIDENCE["B0"]["text"], "butler"),
    "show:E3": (
        "纸背的请求",
        "“今晚九点，请别让我一个人等。”管家跟着你轻声念了一遍。“他写这几个字的时候，手在发抖吧。”",
        "butler",
    ),
    "ask:merchant": (
        "一张签收联",
        "“16:55，他给我打电话。刚喝过药，人就很不舒服。我把时间记在副联背面了。”商人将纸翻过来，拇指压着最下面一行小字。",
        "merchant",
    ),
    "ask:doctor": (
        "杯底的残留",
        "“看这里，杯底还有一圈沉淀。它和我在死者身上看到的症状吻合。我能把发作时间缩到十分钟，16:50 到 17:00。”",
        "doctor",
    ),
    "assign:guard": (
        "一人之约",
        "“我交班就去商人房守着。可机房废纸箱的钥匙在我手里，我要是去了他那儿，九点炉子开的时候就没人开箱了。”",
        "butler",
    ),
    "assign:ledger": (
        "唯一的钥匙",
        "“我交班就去机房，赶在废纸下炉前把原账取出来。侦探先生，去商人房的那条路，可就得另找人走了。”",
        "butler",
    ),
    "refuel": (
        "油表回升",
        "油罐空了。机身低低一颤，电流声渐渐平稳。油表多出了四小时的余量。",
        "",
    ),
    "secure_gate": (
        "内闩落定",
        "沉重的铁闩滑进门柱。就算积雪消了，也没人能从这道门出去。你还得赶在午夜前把指控说清楚。",
        "",
    ),
    "take_portable": (
        "检修灯",
        "黄铜提环下的灯芯依旧烧着。它用自己的油，不怕停电。要腾出双手守门，最好找个合适的地方把灯挂高。",
        "",
    ),
    "collect": (
        "红皮账本",
        "“您瞧，纸边都焦了。”管家把原账交到你手里。翻到末页，一排排签章比那半张纸上挤得密得多。",
        "butler",
    ),
    "verify": (
        "当面对时",
        "管家逐行听完账页、通话笔记和医生的报告。“我记得了。16:50，作家接过托盘。我亲眼见他换了药杯。”",
        "butler",
    ),
    "compare_copy": (
        "第十三个名字",
        "商人把副联贴在原账旁。“最后这位托我守个秘密。款子得还，姓名能不能不念？”他签了授权书。“再请医生做个见证吧。”",
        "merchant",
    ),
    "request_witness": (
        "见证申请",
        "“账本您收着。我得用十分钟核对这些印记。请留在大厅，您要是离开，我就得停笔了。”",
        "doctor",
    ),
    "show:sleeve": (
        "银线的结",
        "女仆拿指甲碰了碰羽笔尖。“这个结是我打的。这点褐斑……会是药渍吗？今天下午的事，我想请护士听一听。”",
        "maid",
    ),
    "fetch_fuel": (
        "柴垛边的油罐",
        "你拧紧罐盖，把柴房的备用油提在手里。还得去发电机房，把油加进油箱。",
        "",
    ),
    "inspect:K": ("蜡封合上了", "你把药瓶转过半圈。出餐簿里的碎蜡正好拼上瓶颈的切口。管家签收时，蜡封还完好。", "detective"),
    "inspect:D": ("纸上的三道记号", "谱上多出一段休止，两短一长的记号压住了原来的长音。末曲只有十分钟。是什么打断了它？", "detective"),
    "inspect:Y": ("雪地只有一行脚印", "你蹲下拨开浮雪。左靴跟少了一角，一行这样的脚印一直通到柴房。找园丁问问，他最后一次扫雪是什么时候。", ""),
    "inspect:W": ("空罐与满罐", "猎人的两次签字隔了十九分钟，从 16:46 到 17:05。登记簿的页脚还记着一罐备用油的存放处。", ""),
    "inspect:C": ("两短一长", "你顺着蓝牌往上看，铃线一直引到书房。牌上刻着急唤的暗号。离这儿这么近，餐厅里的人兴许也听见过。", "detective"),
    "inspect:I": ("医嘱簿", "“药液澄清，无沉淀。”这行字下有护士的签名。要是药杯里留下别的东西，就得问问她是什么时候看见的。", "detective"),
    "inspect:A": ("缝补签", "紫袖的绣线在银羽笔的尖端打了个小结。你翻过袖边，缝补签上写的是“作家礼服”。", ""),
    "inspect:T": ("两张收据", "同一份手稿结了两次版税，领款人都是作家。第二张收据背后，主人的批字用力得几乎划穿纸面。“明日追索。”", ""),
    "ask:cook": ("传菜窗", EVIDENCE["TC"]["text"], "cook"),
    "ask:pianist": ("最后半支曲子", EVIDENCE["TP"]["text"], "pianist"),
    "ask:gardener": ("雪铲上的时刻", EVIDENCE["TG"]["text"], "gardener"),
    "ask:hunter": ("缺角的靴跟", EVIDENCE["TH"]["text"], "hunter"),
    "ask:old_lady": ("没有动过的茶", EVIDENCE["TL"]["text"], "old_lady"),
    "ask:nurse": ("护士的签名", EVIDENCE["TN"]["text"], "nurse"),
    "ask:maid": ("门缝里的手", EVIDENCE["TM"]["text"], "maid"),
    "wait": (
        "静候",
        "你在原地留了一阵。分针走过刻度，手记里多了一行时间。",
        "",
    ),
    "accuse": (
        "陈述未获采信",
        "你把材料重新摊开。指控还需要有人、物和时间彼此印证。趁调查尚未结束，可以再核实一遍。",
        "detective",
    ),
}

_ROOMS = {
    "H": ("大厅", "壁钟的长摆划过黄铜刻度。你把手记搁上长桌，若要正式陈述，众人会在这里听你的证据。"),
    "S": ("书房", "主人倒在书桌旁。墨垫边缘微微隆起，底下露出一角蓝纸。"),
    "B": ("管家房", "银托盘擦得很亮，杯底留下的一圈水印还在。"),
    "M": ("商人房", "门旁有一只黄铜钩。若要独自守在这里，得让灯照清门槛，还得腾出双手。"),
    "R": ("发电机房", "机油味里混着焦纸的气味。发电机旁是焚纸炉，灯灭了，炉火也不会跟着熄。"),
    "G": ("庄园大门", "门柱上留着深深的磨痕。这根内闩足以抵住沉重的两扇门。"),
    "K": ("厨房", "火炉里木柴烧得噼啪作响。一只送药的托盘搁在灶旁，空瓶还没收走。"),
    "D": ("餐厅", "黑钢琴映着雪光。一页乐谱斜斜地搭在谱架上，铅笔划过的痕迹很重。"),
    "Y": ("后庭", "风从喷泉的石沿上卷起一层白雾。通往柴房的路上，还能辨出几枚靴印。"),
    "W": ("柴房", "空气里有灯油和松脂的味道。登记簿就摊在木柴旁，纸角沾着油。"),
    "C": ("东翼长廊", "一排铜铃挂在墙上。每一只铃下都有块小牌，细线分别通向不同的房间。"),
    "I": ("医生房", "空气里有一股淡淡的酒精味。桌上的登记簿翻在今天这一页。"),
    "A": ("女仆房", "缝纫台上，几根银线垂到台沿。压在针线下面的是一片紫色的呢料。"),
    "T": ("作家房", "打字机的字锤停在半途。手稿摞得整整齐齐，旁边却露出两张大小相同的收据。"),
}

_RELAY = {
    "heard": "“管家提起过，商人怕九点独处。我听完了他的话。”",
    "escorted": "“管家说他害怕独处。我去了，问他愿不愿意有人陪。他挪了把椅子给我。九点钟响的时候，我还坐在他身旁。”",
    "declined": "“管家托我去看看商人。他在门里向我道了谢，却不愿让我留下。我就回大厅来了。”",
}


def _reply(title: str, text: str, speaker: str = "") -> dict[str, str]:
    return {"title": title, "text": text, "speaker": speaker}


def _interrupted(action: str, reason: str) -> dict[str, str]:
    # Keep failures generic unless that fact is knowable from the current action.
    if action == "accuse":
        return _reply(*_LINES["accuse"])
    if action == "search":
        return _reply("未查完的抽屉", "灯丝暗了下去。纸面上的细字看不清了。等主灯恢复，才能继续查这张桌子。")
    if action.startswith("inspect:"):
        return _reply("还差一点", "你没能查清这件东西。等条件合适，可以再回来仔细看看。")
    if reason in {"handover", "handover_due", "shift", "shift_change", "butler_left", "duty_interrupt"}:
        return _reply("交班的钟点", "管家抬头看了看钟，收起钥匙。“对不起，我该交班了。”话说到一半便停了。", "butler")
    if action == "hang_lamp":
        return _reply("没挂稳的灯", "提环还没套牢。你把灯收了回来。")
    if action == "request_witness":
        return _reply("签字处空着", "核验没有完成。原账仍在你手里，若要封存，须重新请人见证。")
    return _reply("事情有变", "这一步没能做完。先核实眼前的情况，再定下一步。")


def narration(action_id: str, context: dict) -> dict[str, str]:
    """Render an already adjudicated action from detective-visible inputs only."""
    ending = context.get("ending")
    if isinstance(ending, dict):
        ending = ending.get("id")
    if ending in ENDINGS:
        return _reply(**ENDINGS[ending])
    if not context.get("success", True):
        return _interrupted(action_id, context.get("reason", ""))

    known = {
        entry.get("id") if isinstance(entry, dict) else entry
        for entry in context.get("evidence") or ()
    }
    minute = context.get("time", 0)
    if action_id in {"open", "open_01", "new", "start"}:
        return _reply(*_OPENING)
    if action_id.startswith("move:"):
        room = action_id.partition(":")[2]
        if room == "S" and context.get("lights") is False:
            return _reply("书房", "雪地反上来的光照着书桌的轮廓。想辨清纸上的细字，得先让电灯亮起来。")
        if room == "S" and "E1" in known:
            return _reply("书房", "墨垫下留着一道浅色的纸痕。你从这里找出的那半张账页已经收在手记里。")
        if room == "M":
            if context.get("merchant_seen_dead"):
                return _reply("空了的座位", "椅子倒在一旁。你俯身探了探商人的脉搏，已经太迟了。")
            if minute >= 180:
                return _reply("商人房", "九点的约见时间已经过去。你环顾四周，把亲眼所见记下来。")
            if context.get("lights") is False and context.get("lamp") != "M":
                return _reply("看不清的门槛", "门口一片漆黑。要是独自留在这儿，双手都腾不出来就太危险了。门边有个黄铜钩。")
        if room == "G" and context.get("sealed"):
            return _reply("庄园大门", "你试了试内闩。铁条仍然稳稳扣在门柱里。")
        return _reply(*_ROOMS.get(room, ("脚步声", "你停下来听了听四周的动静。")))

    if action_id == "show:E1":
        lead = "“您记着我说托盘没离手？我撒了谎。" if context.get("prior_quote") or "B0" in known else "“认得，是老爷的字。"
        return _reply(
            "托盘离手的片刻",
            lead + "16:50，作家接过托盘，换了药杯。他还把红皮原账塞进了机房的废纸箱。九点就要焚纸了，钥匙在我这儿。”",
            "butler",
        )
    if action_id == "assign:guard" and context.get("prior_assignment") == "ledger":
        return _reply("改去守门", "“我听清了。交班后我去陪商人，机房那本原账只怕就留不住了。”", "butler")
    if action_id == "assign:ledger" and context.get("prior_assignment") == "guard":
        return _reply("改去机房", "“好，先保住原账。我只拿钥匙去机房，不能再去守门。您得替他另想个法子。”", "butler")
    if action_id == "ask:butler" and "E2" in known:
        return _reply("再问送药人", "“我认得那只杯子。16:50，作家把它从托盘上拿走，换了一只。这一回我不改口了。”", "butler")
    if action_id == "ask:doctor":
        relay = context.get("relay")
        if context.get("nurse_report"):
            message = _RELAY.get(relay, "")
            return _reply(
                "一份转述",
                message + "“护士转来女仆的话。她看见绣着银羽笔的紫袖换走了药杯。那只手，我和护士都没见过。”",
                "doctor",
            )
        if relay in _RELAY:
            return _reply("医生的回忆", _RELAY[relay] + "他又指了指报告上的时间，16:50 至 17:00。", "doctor")
    if action_id == "ask:merchant" and minute >= 180:
        return _reply("副联上的笔记", "“电话是 16:55 打来的。他说刚喝了药，就难受得很。我怕忘了，把时刻写在这张副联后面。”", "merchant")
    if action_id == "ask:maid" and "TX" in known:
        return _reply("当面核对口信", "女仆的描述与医生转来的口信吻合。“我亲眼看见那只紫袖伸进门来换了药杯。银羽笔的尖上，有我打的结。”", "maid")
    if action_id == "ask:maid" and "PA" in known:
        return _reply("缝上去的记号", "“门缝里伸进一只手，把托盘上的杯子换了。紫袖上绣的银羽笔是我亲手缝的。那个结，我闭着眼都摸得出来。”", "maid")
    if action_id == "ask:pianist" and {"PC", "PD"} & known:
        return _reply("把琴声和铃声对起来", "“两短一长，偏偏落在我那个长音上。那会儿，正是 16:50 到 17:00 之间。铃刚停，主人就喊，说喝了药很不舒服。”", "pianist")
    if action_id == "ask:nurse" and "PI" in known:
        return _reply("登记簿上的签字", "“是我签的，送出去的药清得能照见人。主人在 16:50 到 17:00 之间发病，等我再看他的药杯，底下却有一层白渣。”", "nurse")
    if action_id == "inspect:I" and "TN" in known:
        return _reply("两种颜色", "医嘱上的字印证了护士的话。原来的药澄清透亮，和她后来在杯底见到的那层白渣对不上。", "detective")
    if action_id == "inspect:Y" and "TG" in known:
        return _reply("一条单程路", "靴印压在扫帚印上。园丁说他 16:40 才扫过这里。你沿着那串左跟缺角的印子，一直望到柴房。", "detective")
    if action_id == "inspect:C" and "TP" in known:
        return _reply("蓝牌下的回声", "牌子上刻着书房急唤的信号。两短一长，正是钢琴家在长音中听见的节奏。", "detective")
    if action_id == "hang_lamp":
        place = "大门内侧" if context.get("room") == "G" else "商人房的门槛"
        return _reply("灯火落定", f"提环在钩上轻响一声。光照清了{place}。你松开手，灯稳稳地悬着。")
    if action_id == "wait" and context.get("can_transfer") and not context.get("was_transferable", True):
        return _reply("见证人的签字", "医生在签章旁落了笔。现在陈述案情时，可以选择封存移交。", "doctor")
    return _reply(*_LINES.get(action_id, ("调查手记", "你将刚才的见闻记在这一页上。", "")))
