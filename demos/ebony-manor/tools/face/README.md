# 演员表情

[运行时的表情驱动](../../game/actors/face/expression.gd)从人物自身的三维网格读取形态键。[材质](../../game/actors/face/finish.gd)按头部 UV 分开处理眼球、头发、皮肤和口腔的光照。眉毛、眼睑、视线与口型由顶点位置及法线变化产生。游戏加载每人的 `*_rig.glb`，剧情里另有一份庄园主眼部数据。运行时无需 Blender 或原始 FBX。

| 演员 | 实际支持 |
| --- | --- |
| 侦探、钢琴师、管家 | 11 个形态键，含眨眼、两轴视线、眉眼情绪与五个口型 |
| 作家、商人、医生、护士、厨师、猎人、园丁、女佣 | 3 个形态键，含眨眼与两轴视线 |
| 庄园主人 | 原案模型闭眼。剧情回忆使用 [host.bin](../../game/cinema/acting/host.bin) 给闭眼模型添加睁眼、眨眼和两轴视线 |
| 老妇人 | 使用另一种头部拓扑，保留原有眼部 |

调用方使用 `FacePose.new(model, id)` 和 `update(seconds, talking, feeling, attention)`。可选的第四个参数传入注视目标、听说状态和句子起音。眼神和头颈按角色眼轴分配转角，听者沿用静默口型。时钟由外部传入，单位为演出秒。相同时刻与入参产生相同的权重，支持倒退和跳转。角色不可见时跳过计算。情绪可取 `normal`、`curious`、`worried`、`warm`。状态为 `dead` 时保持闭眼静止。试演对话用 0 到 1 的说话强度混合 PP、AA、E、O、CH 五个口型，按节奏变化，未做语音或逐字对齐。案件回放中的说话强度为 0。

## 重新制作

庄园主的剧情表情单独用 [host.py](host.py) 重做。原始头部的双眼闭合和向下视线已经烘进了造型。该工具逆向应用这些形变，校验 `host_rig.glb` 中 `m012_head` 的 9,467 个顶点及 UV 顺序。运行 `& $BlenderPython tools/face/host.py $SourceRoot "$Qa/host.bin"`，在仓库外比较与当前文件的 SHA-256。检查晚宴和书房回忆中的眼神、五句现场对白的下颌与唇形、发现现场和退出后的闭眼姿势。无需重新绑定原案人物。

原料来自 [Microsoft Rocketbox 的 facial FBX](https://github.com/microsoft/Microsoft-Rocketbox/tree/0943055db6ec570bcef9f2c8b41c9e5467c808f9/Assets/Avatars)。© 2020 Microsoft，沿用 [MIT 许可](../../licenses/LICENSE-ROCKETBOX.md)。角色与原料的映射见 [bake.py](bake.py) 和 [cut.py](../art/wardrobe/cut.py)。

仓库已包含 11 个经 Git LFS 跟踪的 `.bin` 表情库。常规服装与骨骼迭代可直接复用。侦探的 [hero/bind.py](../hero/bind.py) 和其余演员的 [company/bind.py](../company/bind.py) 已在蒙皮后调用 `bind.attach(role, glb_bytes)`。它校验材质、顶点数与 UV 顺序，再给相应网格添加稀疏的 glTF 位置和法线形态键。没有形变的同网格表面保留零位移。需要更新形态键时从未绑定的模型重新生成。对已有同名形态键的文件重复调用会检查通道完整性并保持内容不变。

调整头部拓扑、造型或表情时，使用装有 `bpy 4.5.3` 和 NumPy 的 Python 重做表情库。脚本恢复角色原有的头部裁切、细分、旋转和帽饰调整，将各形态相对中性的差值配准到导出时拆开的 UV 顶点。配准偏差超过 0.1 毫米会终止。文件用 gzip 包装 JSON，各非零顶点记录索引及分别量化的三轴位移和法线差值。

在游戏项目目录运行下面的示例。预先将 `$BlenderPython`、`$SourceRoot`、`$Qa` 指向上述解释器、外部原料目录和外部临时目录。原料目录内按 `rocket/Business_Male_01/*_facial.fbx` 的形式组织。默认从 `game/art/people` 读取未绑定模型，也可用 `EBONY_MODELS` 指定其他目录。示例把重建结果留在临时目录供比较。

```powershell
$env:EBONY_SOURCES = $SourceRoot
$env:EBONY_FITTINGS = Join-Path $Qa 'fittings'
$env:EBONY_BAKE_OUT = Join-Path $Qa 'face-bank'
$avatars = 'detective','pianist','butler','writer','merchant','doctor','nurse','cook','hunter','gardener','maid'
& $BlenderPython tools/face/bake.py (Join-Path $SourceRoot 'rocket') @avatars
```

## 验证

`test_bind.py` 只需 Python 标准库。它在内存中检查绑定前后原网格、材质、形态稀疏索引及 UV 失配保护。`run.ps1` 会把实际演员、动作与材质脚本复制到专用临时目录，由 Godot 4.5.1 Windows 控制台程序在静音、隐藏的 Forward+ 测试场景中拍摄。请将 `$Godot` 设为该程序路径，`$Qa` 指向仓库外的测试目录。

```powershell
python checks/face/test_bind.py -v
$roles = 'detective,pianist,butler,writer,merchant,cook,nurse,doctor,hunter,maid,gardener,old_lady,host'
& ./checks/face/run.ps1 -Engine $Godot -Output (Join-Path $Qa 'face-stage') -Roles $roles
```

省略 `-Roles` 时只检验三位主角。查看 `poses.log`、`errors.log` 和 PNG，重点检查三位主角的正侧近景、闭眼、开口、圆唇、眉眼情绪、全身和移动。其余带眼部形态的角色出近景与步态图，两位静态头部只验证调用安全性。脚本也会对每位动态角色按每秒 60 次采样 30 秒，检查闭眼次数、视线幅度、死亡状态以及跳转前后的权重一致性。
