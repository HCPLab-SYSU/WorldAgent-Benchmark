# 庄园群演绑定与回放

此目录维护侦探之外的 12 位演员。成品是固定姿态模型附加 glTF 皮肤、骨骼和可用的面部形态键。主场景只读取本地 `game/art/people/<id>_rig.glb`。Python 和 NumPy 只参与制作与验证。

## 离线重建

以下命令在游戏项目目录运行，资产随源码提供。制作环境为 Python 3.12、NumPy 2.5。先检查当前版本可否逐字节重现。

```powershell
python tools/company/bind.py --manifest tools/company/receipt.json --verify
```

要替换衣装时，先在仓库外生成样本。指定一个或多个角色名可只处理这些演员，省略角色名则处理全部。静态输入为已烘焙变换的、单缓冲区的 glTF 2.0 二进制文件，头部、材质、色彩和 UV 须匹配既有配饰与表情。文件中的 `Tailoring` 和 `Portrait` 保持既定坐标。钢琴师的 `skirt.*` 与 `shoe_l.*`、`shoe_r.*` 各自独立，管家的 `Tray.*` 随承托手一起稳定。

```powershell
python tools/company/bind.py --input "$Source" --output "$Sample" --base-rig pianist butler
```

确认静态原件已经同步至 `game/art/people` 后，再生成对应的正式成品和校验记录。下例只更新两人。

```powershell
python tools/company/bind.py --manifest tools/company/receipt.json pianist butler
python tools/company/bind.py --manifest tools/company/receipt.json --verify
```

`receipt.json` 保存各角色的原模型、表情形态库和最终 GLB 的 SHA-256。没有对应形态库的演员以空值记录。`--verify` 只在内存重新构建和比较。脚本不修改静态输入。原件及附带贴图的来源与许可见 [项目授权目录](../../licenses/)。正式生成时，骨骼和[表情](../face/bind.py)绑定后继续运行[管家](../art/refine/butler.py)、[钢琴师](../art/refine/pianist.py)与[作家](../art/refine/writer.py)精修。三人的工具按杯碟和托盘接触位置、晚装裁片及书本握姿分别加工。校验绑定后的输入摘要可以避免在错误拓扑上切割。用 `--base-rig` 单独输出精修前的样本，修改原衣装后要先重新量体。

[帽型](../art/refine/millinery.py)为厨师、园丁和猎人重做褶片、帽圈与帽檐，[领口](../art/refine/collar.py)将庄园主人、商人、医生和护士的颈根延入衣领内。此后分别修整[园丁的两只手套和铲柄](../art/refine/gloves.py)、[厨师的右手和勺子](../art/refine/ladle.py)、[医生的双手](../art/refine/clasp.py)。手指在制模时按握法弯曲，运行时随原有手臂或胸骨一起运动。这些工序在离线绑定后顺序运行，均由 `--verify` 核验。其余衣饰由游戏和[人物摄影棚](../portraits/studio.gd)共用的[试装代码](../../game/actors/company/adornments.gd)装配。衣料表面提供缝线与饰件的坐标和蒙皮权重，复用同一套骨骼，切换时刻时无需重新裁剪。

## 坐标与动作

- 根节点由场景放在角色当前位置，面向 +Z。将已挂树、无额外变换的 GLB 子节点交给 [player.gd](../../game/actors/company/player.gd)。场景维护空间位置和朝向，演员只设置模型内部变换、骨骼和离场可见性。
- 每具骨架有 19 个节点。四个脚尖与鞋跟支点仅用于定位。衣装按顶点使用最多四个骨骼，袖口、燕尾服、礼服和道具单独适配。接缝分组只在离线图上合并同位置的顶点，保留原始网格、UV 和材质。
- 回放时钟由场景提供。`apply(pose, seconds)` 接收完整回放姿态和世界秒数，步幅读取 [routes.gd](../../game/world/routes.gd) 的 `GAIT`。起步和收步时的重心偏移由 `accel` 控制，`turn` 为前后各 60 案件秒的转角之和。脚跟和鞋尖的最终位置还决定[接触阴影](../../game/actors/contact_shadow.gd)的深浅。作家动作的起点由 `set_attack_time(timeline.event_time("writer_attack"))` 注入。房间、路径、命中、人物生死和结局均由观察数据决定。商人的生命值仍为正也可能进入 `dead`。
- [leg.gd](../../game/actors/company/leg.gd) 逐帧解析双段腿部逆运动学。支点角度与 [suit.py](suit.py) 配套。若变更鞋底造型、人物比例、袖口命名或裙长，需要重新绑定并检查行走姿态。长衣和裙摆使用骨骼形变，贴身小物件可能在极近机位下发生局部穿插。

## 本地检查

将 `$Engine` 设为 Godot 4.5.1 标准 Windows 控制台版路径，`$Output` 设为仓库外的专用测试目录。脚本在其下创建 `company-audit` 隔离项目。默认使用当前环境的 Python，可用 `-Python` 指定可执行文件。去掉 `-Render` 可只跑无窗口矩阵与逐顶点蒙皮测试。

```powershell
./checks/company/run.ps1 -Engine $Engine -Output $Output -Render
```

脚本通过 Godot 实际加载成品，比较跨时刻往返后的骨骼矩阵和可见性，检查死亡后的静止状态，再采样 24 个完整步态相位与起步过渡。Python 用原始顶点、权重和 Godot 输出的矩阵独立计算足底偏差、抬脚高度、托盘倾角及倒地范围。附加渲染会输出静音的正、侧、背面、俯视、面部、作家伸手和两人倒地检查图。该目录使用统一光照，庄园正式光照与镜头遮挡需在主场景中另行验收。
