# 三位主演的服装与道具

这套离线工具在 Blender 合成的三位演员原片上做裁片、手持物和首饰。项目内交付的静态模型放在 [game/art/people](../../../game/art/people)。游戏加载已绑定的 `*_rig.glb`，不需要 Python 或原片目录。

| 角色 | 造型脚本 | 手工调整 |
| --- | --- | --- |
| 侦探 | [detective.py](detective.py) | 保留眼镜和皮箱主体。重做整圈翻领、带折痕的围巾、双排扣、背部覆肩、腰袢、袖口和右手握把。 |
| 管家 | [butler.py](butler.py) | 沿衣领原有的 85 条开边缝合肩部，绕后颈延伸缎面翻领。折叠领结和胸袋方巾，增加桶形袖口、托盘、茶具与托举手指。 |
| 钢琴师 | [pianist.py](pianist.py) | 将融合在一起的裙摆和双鞋拆开重建。手套袖箍沿腕轴倾斜，耳钉按两侧耳垂分别定位。手包、腰封和披裙独立成形。 |

身体和头部的来源与许可见[资产清单](../../../licenses/CREDITS.md)。身体基底来自三件 CC0 的 Mint 资产，头部采用 Microsoft Rocketbox 模型及其原始纹理，见 [MIT 许可](../../../licenses/LICENSE-ROCKETBOX.md)。本轮新增裁片、镶边、珠链和手持物使用几何体、顶点色与 PBR 材质，没有使用生图贴图。样片演员的表情、眼睛与发片材质由 [face](../../../game/actors/face) 维护。

## 重新制作

在游戏项目目录使用带有 NumPy 的 Python 3.11 或更新版本。需要三份未经本轮改造的静态 GLB 原片，命名为 `detective.glb`、`butler.glb` 和 `pianist.glb`。本机的原片目录默认为仓库同级的 `EbonyQA/leading/original`，使用其他目录时设置 `LEAD_SOURCE`。该目录在 Git 外，单独克隆项目只能使用已经改造好的模型。原片来自 [baseline](../baseline) 的 Blender 合成流程，文件摘要记录在 [kit.py](kit.py) 的 `BASELINES` 中。使用同名成品重新做裁剪会破坏几何关系，脚本会核对原片摘要。

```powershell
$env:LEAD_SOURCE = (Resolve-Path '../EbonyQA/leading/original').Path
$env:LEAD_OUTPUT = Join-Path (Split-Path $PWD.Path) 'EbonyQA/leading/verify'
python tools/art/leading/detective.py
python tools/art/leading/butler.py
python tools/art/leading/pianist.py
python tools/art/leading/verify.py
```

[measure.py](measure.py) 可以传入角色名查看原片衣料横截面。`kit.py` 以米为单位直接处理 Y 向上的 glTF 顶点，角色面向 +Z。裁片由样条控制点、横截面和沿 Z 轴投到原衣料上的深度组成。各脚本只写输出目录里的同名静态 GLB。采纳新版后，应按[侦探](../../hero/README.md)和[其他演员](../../company/bind.py)各自的流程重新绑定。

[verify.py](verify.py) 检查模型结构、索引、法线、头部原始数据、嵌入纹理及专用部件。用 `--folder game/art/people` 可以复核已经接入的静态成品。侦探的 `Tailoring` 节点包含原有的 `Material_0` 和 `Chestnut gloves`，袖管和躯干的分离由后续骨骼工具处理。管家的 `Tray` 和 `Chest` 同步跟随胸部骨骼，钢琴师的 `skirt`、`shoe_l`、`shoe_r` 分开蒙皮。正 X 是演员自己的左侧。

## 观察接缝

[proof.ps1](proof.ps1) 需要环境变量 `GODOT` 指向 Godot 4.5.1 控制台程序。它在上面的输出目录内运行独立的静音 Forward+ 测试场景，复用游戏的 [artist.gd](../../../game/actors/artist.gd)。白平衡和照明固定，适合检查剪裁。场景中没有回放或步态，动作与场景灯光应另外通过游戏检查。

```powershell
foreach ($actor in 'detective', 'butler', 'pianist') {
    ./tools/art/leading/proof.ps1 -Godot $env:GODOT -Output $env:LEAD_OUTPUT -Role $actor -Shots 'whole,close,neck,face,back,sleeve,hands,shoes,iso'
}
```

每个视角导出原尺寸 PNG 和带 `-s` 后缀的缩略图。临时项目、图像及日志均留在仓库外的输出目录。

