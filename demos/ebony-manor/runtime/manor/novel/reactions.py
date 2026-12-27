"""Optional witness recollections. A later interview can use a check only
if that witness actually attended it. No observation changes a puzzle key."""

from __future__ import annotations
from ..kernel import NAMES

# interview -> source scene, attending witness, topic, three orders of events
RECALL = {
    "c1:line": (
        "clock",
        "pianist",
        "对时",
        "我先照您说的站回凳子旁边，才去想指针。玻璃上有两双手，一双在钟里，还有一双就是我自己的。",
        "您问我看见的地方时，我正好指着那面钟。说着说着，我又从玻璃上看见自己的手。",
        "说完了您才叫我回原处站一站。我一直记着两双手，原来另一双是映在玻璃上的。",
    ),
    "c2:handoff": (
        "print",
        "butler",
        "核对出单",
        "您先请我从托盘这面看，再来认那两个印子。我才想起来，手腕平了，人能看见的东西就少了。",
        "您一面比那两道印子，一面叫我平端。我这两只手，连一张出单也没端稳。",
        "刚才两道印子全比完了，您让我再平端一回。我端了一辈子盘子，头一次觉得它重。",
    ),
    "c3:tea": (
        "pump",
        "old_lady",
        "辨认油罐",
        "您先把我让到柜子这边来，再让我瞧那一笔。我认得它。可叫我隔着一个人的肩膀读，我还是得猜。",
        "刚才我踮起脚去看，恰好他也在认那个字。两个人挤在一处，我只看见他的帽檐。",
        "我认完那个字，您才叫我站到柜子旁边。刚好让帽檐一挡。讲错话有时候真不用存坏心。",
    ),
    "c4:pause": (
        "score",
        "pianist",
        "核对返场签",
        "幸好先回琴凳上坐过。后来您拿签给我看的时候，我手还记着开头该落在哪儿。",
        "您把签递来的时候，我恰巧坐回琴凳，膝盖碰了好大一声。原来我一直把凳子摆得这样近。",
        "等我把签上的字都念完，您才让我回到琴前。我差点又弹起来了，手比嘴记得久。",
    ),
    "c5:key": (
        "tag",
        "butler",
        "复核交班签",
        "您先问签牌挂得多高，我才低头去认字。这样一问我才明白，签字时我看得见锁，看不见帘子。",
        "我一边认自己的字，一边给您指那排签。两只手全占着，竟忘了把口袋里的钥匙掏出来。",
        "我把名字认了，您又让我去签牌旁看看。我每天往这儿伸手，总觉得不必抬头。今儿倒抬了好几回。",
    ),
    "c6:scale": (
        "drop",
        "gardener",
        "核对机闸",
        "您先量铁球离铜盆还有多远，才给那几张纸排队。原来耳朵里紧挨着的两声响，纸上能隔开那么一大截。",
        "您拿着纸条比的时候，我还在量铁球到盆底的距离。有一阵我竟怕听见它再响一回。",
        "排完纸条才去看盆底，我还当您要用手敲一声。您说，不必，机器自己已经敲过了。",
    ),
    "c7:receipt": (
        "pairs",
        "writer",
        "复核实付齿印",
        "您先看了看我这把椅子能看到哪儿，才去看票。坐上来吧。别人的名字从这儿看都很小。",
        "方才您把票举到我眼前，指头压住了一行字。我这一行的人，旁人越遮越想读。",
        "刚才两张票都认完了，您又坐到我的位子上看了一遍。连我的老花眼，您也打算借过去吗？",
    ),
    "c8:signal": (
        "plate",
        "gardener",
        "复核分机",
        "您先蹲下来瞧过那排铜板。我擦牌子的时候也得这么蹲，脖子上全是围巾掉下来的毛线头。",
        "刚才比号码时咱俩一齐往下蹲。您看这线头，一人衣领上粘了一根。",
        "您核过号码才蹲下来，正好看见我拿不准的那块牌子。早上我要是肯多蹲这一会儿就好了。",
    ),
}
ORDERS = ("before", "simultaneous", "after")
SCENE_KEYS = {
    key.split(":")[0] + ":" + entry[0]: entry[1] for key, entry in RECALL.items()
}


def recall(game, scene):
    item = RECALL.get(game.cid + scene["id"])
    if not item:
        return None
    source, actor, topic, *words = item
    key = game.cid + source
    note = game.k.person(actor)["known"].get("review:" + key)
    # The required scene must actually be in the character's past, even if
    # the authored dependency list later changes.
    if not note or source not in game.data["done"]:
        return None
    order = ORDERS.index(note["order"])
    cause = note["origin"]
    line = (
        actor,
        words[order],
        "guarded" if actor == "writer" else "neutral",
        "think",
        "close",
    )
    observation = {
        "actor": NAMES[actor],
        "label": topic + ("时先核实视角", "时同步核实视角", "后又核实了视角")[order],
    }
    return cause, line, observation
