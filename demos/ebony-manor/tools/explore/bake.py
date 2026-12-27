"""离线通行图。用 Godot 4.5.1、Python 3.11+、NumPy 和 opencv-python 重建。"""

import argparse
import json
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile
import zlib

import cv2
import numpy as np

TOOLS = Path(__file__).resolve().parent
GAME = TOOLS.parents[1] / "game"
META = json.loads((GAME / "art/estate/manor.json").read_text(encoding="utf-8"))
cv2.setNumThreads(1)


def run_godot(root, godot, script):
    result = subprocess.run(
        [godot, "--headless", "--audio-driver", "Dummy", "--path", str(root),
         "--script", "res://" + script, "--quit-after", "8"],
        env=dict(os.environ, APPDATA=str(root), LOCALAPPDATA=str(root), HOME=str(root),
                 XDG_DATA_HOME=str(root), XDG_CONFIG_HOME=str(root), XDG_CACHE_HOME=str(root)),
        creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
        text=True, encoding="utf-8", errors="replace", stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT, timeout=150,
    )
    print(result.stdout.strip())
    marker = "Captured " if script == "capture.gd" else " areas, 0 failures"
    if result.returncode or "ERROR:" in result.stdout or marker not in result.stdout:
        raise RuntimeError("Godot 检查失败")


def capture(root, godot):
    for sub in ["art/estate", "art/commissions", "art/salon", "manor", "scenery"]:
        (root / sub).mkdir(parents=True, exist_ok=True)
        for f in (GAME / sub).iterdir():
            if f.suffix in (".tscn", ".gd", ".gdshader", ".json", ".bin", ".glb"):
                dest = root / sub / f.name
                if f.name == "props.gd":
                    # 在临时工程跳过贴图解码。保留材质名、节点变换和全部几何。
                    code = f.read_text(encoding="utf-8").replace(
                        "var state := GLTFState.new()",
                        "var state := GLTFState.new()\n\tstate.handle_binary_image = GLTFState.HANDLE_BINARY_DISCARD_TEXTURES"
                    )
                    dest.write_text(code, encoding="utf-8")
                else:
                    try:
                        os.link(f, dest)
                    except OSError:
                        shutil.copyfile(f, dest)
    (root / "project.godot").write_text("config_version=5\n")
    shutil.copyfile(TOOLS / "capture.gd", root / "capture.gd")
    run_godot(root, godot, "capture.gd")


def meshes(root):
    data = np.memmap(root / "mesh.dat", mode="r")
    for room, kind, side, offset, n, count in json.loads((root / "parts.json").read_text()):
        v = np.frombuffer(data, "<f4", n * 3, offset).reshape(n, 3)
        idx = np.frombuffer(data, "<i4", count, offset + 12 * n) if count else np.arange(n)
        yield room, kind, side, v[idx.reshape(-1, 3)]


# 地面、楼梯与二层分别保存水平净距。雪地标高只需每 20 cm 取样。
RADIUS = 22  # cm
STEP = 25  # 每米像素
GROUND = (-36, -28, 38, 46)
UPPER = (-20, -7, 7, 4)


def grid(bounds, scale=STEP):
    x, z, right, bottom = bounds
    return np.zeros(((bottom - z) * scale + 1, (right - x) * scale + 1), np.uint8)


def project(dest, bounds, faces, low, high):
    """沿脚踝、头顶两平面裁剪三角形，保留投影只有一条线的墙与薄片。"""
    y = faces[:, :, 1]
    use = (y.max(1) >= low) & (y.min(1) <= high)
    if not use.any():
        return
    y = y[use]
    pts = (faces[use][:, :, [0, 2]] - np.array(bounds[:2], np.float32)) * STEP
    kept = (y >= low) & (y <= high)
    full = kept.all(1)
    for tri in pts[full].round().astype(np.int32):
        cv2.fillConvexPoly(dest, tri, 255)
    if full.all():
        return
    v, y = pts[~full], y[~full]
    hull = [np.where(kept[~full, :, None], v, np.nan)]
    delta = np.roll(v, 1, 1) - v
    prev = np.roll(y, 1, 1)
    for plane in (low, high):
        cross = ((prev < plane) & (y > plane)) | ((prev > plane) & (y < plane))
        u = (plane - y) / np.where(cross, prev - y, 1)
        hull.append(np.where(cross[:, :, None], v + u[:, :, None] * delta, np.nan))
    cloud = np.concatenate(hull, axis=1)
    first = cloud[np.arange(len(y)), np.isfinite(cloud[:, :, 0]).argmax(1)]
    cloud = np.where(np.isfinite(cloud), cloud, first[:, None])
    for polygon in cloud.round().astype(np.int32):
        cv2.fillConvexPoly(dest, cv2.convexHull(polygon), 255)


def snow(faces):
    # 雪面来自抖动后的三角网，铺石和室内地坪接近零。对每个面取平均值再平滑，
    # 不让相机跟着碎石接缝跳动。每格 1 cm，内外地坪衔接处以零为下限。
    height = grid(GROUND, 5)
    coords = ((faces[:, :, [0, 2]] - np.array(GROUND[:2])) * 5).round().astype(np.int32)
    levels = np.clip(faces[:, :, 1].mean(1) * 100, 0, 255).round().astype(np.uint8)
    for tri, value in zip(coords, levels):
        cv2.fillConvexPoly(height, tri, int(value))
    return cv2.GaussianBlur(height, (7, 7), 1.25)


def clearances(walls):
    walls[:, [0, -1]] = 255
    walls[[0, -1], :] = 255
    d = cv2.distanceTransform(255 - walls, cv2.DIST_L2, cv2.DIST_MASK_PRECISE)
    # 稍远处无需保存梯度。去掉封闭柜子内部等无法到达的空腔，避免落地卡住。
    values = np.minimum(d * (100 / STEP), 48).round().astype(np.uint8)
    _, labels, stats, _ = cv2.connectedComponentsWithStats((values >= RADIUS).astype(np.uint8), connectivity=4)
    values[(labels != 0) & (labels != (1 + stats[1:, 4].argmax()))] = 0
    return values


def upper_surface(region, kind, side, faces, upper):
    # 只叠加实际在回廊可见的厅与会客室。厅西墙按 finish.gdshader 的
    # high_passage 裁开洞口，桥下仍保留首层完整墙面。
    temp = np.zeros_like(upper)
    if region == "hall" and kind == "objects":
        # 主梯两旁的栏杆、侧廊与平台为一组。相对坡面切片，保留扶手，排除踏面。
        x, z = faces[:, :, 0], faces[:, :, 2]
        balcony = (x.min(1) >= 4.60) & ((x.max(1) > 4.81) | (z.min(1) < -5.8))
        height = np.where(balcony[:, None], 2.889, np.clip((-1.04 - z) * .963, 0, 2.889))
        faces[:, :, 1] -= height
        project(temp, UPPER, faces, .18, 1.82)
    elif region == "salon" and kind == "high" and side == 3:
        # 六级转梯和直廊
        faces[:, :, 1] -= 2.889 + np.clip((2.397 - faces[:, :, 0]) * .626, 0, .991)
        project(temp, UPPER, faces, .16, 1.82)
    else:
        # 廊桥上方横梁最低点为 5.6245 m，镜头高 5.48 m。
        project(temp, UPPER, faces, 3.99, 5.58)
    if region == "hall" and kind == "wall" and side == 3:
        temp[:round((-3.82 - UPPER[1]) * STEP), :round((-6.2 - UPPER[0]) * STEP)] = 0
    upper |= temp


def bake(root):
    ground = grid(GROUND)
    upper = grid(UPPER)
    for region, kind, side, faces in meshes(root):
        if kind == "land":
            terrain = snow(faces)
            continue
        if region != "salon":
            project(ground, GROUND, faces, .11, 1.82)
        if region in ("hall", "salon"):
            upper_surface(region, kind, side, faces, upper)
    for x, z, scale, _ in META["trees"]:
        pos = (round((x - GROUND[0]) * STEP), round((z - GROUND[1]) * STEP))
        cv2.circle(ground, pos, round(np.clip(2 * scale, 1, 2.8) * STEP), 255, -1)
    # 以实际的地板、桥、平台和楼梯外沿约束支撑面，扶手空隙不能通行。
    support = grid(UPPER)
    for x, z, right, bottom in [
        (-19.499, -5.9, -8.49, 3.1), (-8.5, -5.856, -6.47, -1.417),
        (-6.48, -5.856, 4.76, -4.062), (2.21, -4.14, 4.77, -.36),
        (4.76, -5.885, 6.114, -.835), (6.114, -5.885, 6.43, -1.361),
    ]:
        a, b = np.rint((np.array([[x, z], [right, bottom]]) - UPPER[:2]) * STEP).astype(int)
        cv2.rectangle(support, a, b, 255, -1)
    upper |= 255 - support
    return clearances(ground), clearances(upper), terrain


def validate(maps):
    ground, upper, _ = maps
    # 以大厅到全图的 4 邻接连通分量为准，要求每道门两侧都在其中。
    def clearance(field, bounds, x, z):
        return field[round((z - bounds[1]) * STEP), round((x - bounds[0]) * STEP)]

    doors = set()
    for region in META["assets"]:
        for p in region["parts"]:
            if p["kind"] != "door":
                continue
            x, _, z = p["anchor"]
            doors.add((round(x, 3), round(z, 3), p["side"] % 2))
    for x, z, axis in sorted(doors):
        gap = min(clearance(ground, GROUND, x + axis * t, z + (1 - axis) * t)
                  for t in np.linspace(-.55, .55, 33))
        if gap < RADIUS:
            raise ValueError(f"门轴 {(x, z)} 仅余 {gap} cm")
    for room in META["directory"]:
        if room["h"] == 0:
            continue
        x = round((room["x"] - GROUND[0]) * STEP)
        z = round((room["z"] - GROUND[1]) * STEP)
        dx = round((room["w"] / 2 - .55) * STEP)
        dz = round((room["d"] / 2 - .55) * STEP)
        if not np.any(ground[z - dz:z + dz, x - dx:x + dx] >= RADIUS):
            raise ValueError(f"{room['id']} 无法从大厅到达")
    for x, z in [(3.49, -.76), (3.49, -4.95), (5.5, -1.5), (-7.26, -2.6), (-13.7, -2.6)]:
        if clearance(upper, UPPER, x, z) < RADIUS:
            raise ValueError(f"楼梯与回廊通道受阻 {(x, z)}")
    print(f"{len(doors)} 道首层门洞可达，二层平台、侧廊、会客室连通")


def export(maps, dest):
    with dest.open("wb") as f:
        for cells, bounds, scale in zip(maps, [GROUND, UPPER, GROUND], [STEP, STEP, 5]):
            blob = zlib.compress(cells.tobytes(), level=9)
            f.write(struct.pack("<ffIIII", *bounds[:2], scale, cells.shape[1], cells.shape[0], len(blob)))
            f.write(blob)


def verify(path, maps):
    # 不同 Python 携带的 zlib 能产生不同的有效码流，逐字节检查解压后的三张图。
    with path.open("rb") as f:
        for cells, bounds, scale in zip(maps, [GROUND, UPPER, GROUND], [STEP, STEP, 5]):
            header = struct.pack("<ffIII", *bounds[:2], scale, cells.shape[1], cells.shape[0])
            if f.read(len(header)) != header:
                return False
            n, = struct.unpack("<I", f.read(4))
            decoder = zlib.decompressobj()
            if (decoder.decompress(f.read(n), cells.size + 1) != cells.tobytes()
                    or not decoder.eof or decoder.unused_data):
                return False
        return not f.read(1)


def check(root, godot, maps):
    validate(maps)
    nav = root / "explore"
    nav.mkdir(exist_ok=True)
    shutil.copyfile(GAME / "explore/promenade.gd", nav / "promenade.gd")
    shutil.copyfile(TOOLS.parents[1] / "checks/explore/crossings.gd", root / "crossings.gd")
    export(maps, nav / "clearance.bin")
    run_godot(root, godot, "crossings.gd")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--godot", default=os.environ.get("GODOT", "godot"))
    parser.add_argument("--verify", action="store_true", help="核对已有通行图，不更新文件")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="ebony-explore-") as work:
        stage = Path(work)
        capture(stage, args.godot)
        fields = bake(stage)
        check(stage, args.godot, fields)
        target = GAME / "explore/clearance.bin"
        new = (stage / "explore/clearance.bin").read_bytes()
        if args.verify:
            if not verify(target, fields):
                raise SystemExit("通行图与当前资产不一致，请重烘")
            new = target.read_bytes()
        else:
            target.write_bytes(new)
        print(f"{target.name}  {len(new)} bytes")
