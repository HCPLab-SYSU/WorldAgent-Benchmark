"""从已登记的 Male_Adult_14 提取剧情回忆专用的睁眼和视线形态。

用安装了 bpy 4.5.3 的 Python 执行 host.py <原料目录> <仓库外的 host.bin>。
原料目录内应有 rocket/Male_Adult_14/Male_Adult_14_facial.fbx。
输出核验后放入 game/cinema/acting，勿放在 tools/face 下。原案模型不附加这些通道。
"""

import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import sys
import tempfile

import bake
import bind


WARDROBE = bake.ROOT / "tools/art/wardrobe"
SOURCE = "rocket/Male_Adult_14/Male_Adult_14_facial.fbx"


def extract(source: Path) -> bytes:
    record = json.loads((WARDROBE / "sources.json").read_text(encoding="utf-8"))["source"][SOURCE]
    fbx = source / SOURCE
    if hashlib.sha256(fbx.read_bytes()).hexdigest() != record["sha256"]:
        raise ValueError(f"主人头部原料与登记摘要不符 {fbx}")
    if list(fbx.parent.glob("*.fbx")) != [fbx]:
        raise ValueError(f"请仅在 {fbx.parent} 保留登记的 FBX")

    sys.path.insert(0, str(WARDROBE))
    from cut import CAST, expression

    # 烘焙的中性姿态就是发现现场。撤销额外的闭眼和向下看，保留嘴角的原有表情。
    face = expression(CAST["host"])
    previous = bake.SOURCES["blink"]
    try:
        bake.SOURCES["blink"] = {k: -face[k] for k in (9, 10, 11, 12)}
        bank = bake.generate(source / "rocket", "host")
    finally:
        bake.SOURCES["blink"] = previous
    head = bank["m012_head"]
    shapes = head["shapes"]
    shapes["open"] = shapes.pop("blink")
    if set(shapes) != {"open", "gazeX", "gazeY"}:
        raise ValueError("缺少主人眼部形态")
    # 运行时使用修过衣领的绑定模型。确认原料的顶点次序仍适用。
    rig = bake.ROOT / "game/art/people/host_rig.glb"
    model, data = bind.split(rig.read_bytes())
    surface, = (
        part for mesh in model["meshes"] for part in mesh["primitives"]
        if model["materials"][part["material"]]["name"] == "m012_head"
    )
    uv = surface["attributes"]["TEXCOORD_0"]
    if (model["accessors"][uv]["count"] != head["count"]
            or bind.signature(model, data, uv) != head["uvCRC"]):
        raise ValueError("绑定模型与睁眼形态的顶点次序不一致")
    return gzip.compress(json.dumps(bank, separators=(",", ":")).encode(), 9, mtime=0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("target", type=Path)
    args = parser.parse_args()
    source = args.source.resolve(strict=True)
    target = args.target.resolve()
    if target.is_relative_to(bake.ROOT) or target.exists():
        parser.error("请指定仓库外尚不存在的文件")
    with tempfile.TemporaryDirectory(prefix="ebony-host-") as temp:
        os.environ["EBONY_SOURCES"] = str(source)
        os.environ["EBONY_FITTINGS"] = temp
        os.environ.pop("EBONY_MODELS", None)
        packet = extract(source)
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open("xb") as out:
        out.write(packet)
    print(target, len(packet), hashlib.sha256(packet).hexdigest())


if __name__ == "__main__":
    main()
