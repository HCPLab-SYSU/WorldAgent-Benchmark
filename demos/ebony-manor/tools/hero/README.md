# 侦探骨骼与持箱步态

会客室试走和回放都加载 [detective_rig.glb](../../game/art/people/detective_rig.glb)。运行时只需要 Godot 的 Skeleton3D。侦探的服装、头部和眼镜沿用[造型资产](../../licenses/CREDITS.md)，动作与蒙皮在本项目制作。

## 重新制作

在游戏项目目录运行以下命令。离线绑定需要 Python 3.11 以上、NumPy 以及随源码提供的资产。验证脚本使用 Godot 4.5.1 控制台版和独立的空输出目录，环境变量 `GODOT` 指向可执行文件。

```powershell
python tools/hero/bind.py
./checks/hero/run.ps1 -Engine $env:GODOT -Output "$env:TEMP/EbonyHeroQA" -Render
```

- [bind.py](bind.py) 从静态的 `game/art/people/detective.glb` 建立 17 个关节。成品写入同目录的 `detective_rig.glb`。可用 `--source` 和 `--out` 对造型草稿单独试绑。输入和输出禁止相同。
- 完成表情后自动调用[侦探精修](../art/refine/detective.py)，生成镜圈铰链、鼻托、手套、手柄、搭扣、后背裁片与鞋面。握把中段随掌心，两端随皮箱。[左手手套](../art/refine/left_hand.py)按掌骨和手指的自然弯曲形状塑出连续表面，在原袖口开口处做内翻衬里。整只左手跟随 LCuff 转动。仅检查原始配重时，加 `--base-rig --out` 并指定单独文件。
- [seam.py](seam.py) 沿衣料原边缘拆开扫描时粘到躯干的袖管，分别封合两侧的内衬。保留原模型顶点的位置和外表面 UV。袖底使用原织物纹理的小块连续区域。服装版型和尺寸改变时需要重新检查边界。
- 分离手臂时，手套与袖口通过连通关系识别。左右衣襟跟随各自的膝盖，后摆共用一块。配件通过名称前缀 `RCuff`、`LCuff`、`Case`、`Chest`、`Belt`、`Head` 指定刚性关节。提箱以握把为转轴，父骨为右前臂。
- [表情绑定](../face/bind.py) 在写入 GLB 前自动附加 11 组表情。头像的顶点顺序、材质和 UV 需要与表情库一致。
- 省略 `-Render` 时只执行无窗口的蒙皮检查和步态测量。传入该参数后，另用隐藏且静音的 Forward+ 进程在输出目录生成正面、背面、两侧、斜俯视、急停、转向、受击以及头脸、持箱和袖管近景。可用 `-Rig` 试验替代的 GLB。测试舞台使用角色实装的衣料、皮肤和表情脚本，灯光与背景独立于庄园。

## 动作接口

[角色控制器](../../game/actors/hero/gait.gd) 接收已挂到场景树的 GLB 根节点。父级负责缩放、平移和绕 Y 轴转向。模型在原始坐标中朝 +Z，身高从 1.917602 米缩放至 1.823 米。

- 会客室调用 `update(distance, speed, dt)`。输入依次为碰撞修正后的本帧位移米数、速度米每秒和帧长秒数。右脚跟着地对应相位 0，左脚跟对应 π。声音读取 `phase`，每个完整循环行进约 1.184 米。原地转身按转角交替抬脚，不增加行进里程。进入试走前调用 `reset()`。
- 首次试走时添加一片[脚底接触阴影](../../game/actors/hero/contact.gd)，由每只鞋的脚跟、脚尖和离地高度控制。在已有的人物投影内加深接触区域。退出试走或复位后隐藏，再次进入时复用原节点。
- 回放调用 `sample(phase, walk, world_seconds, impact, since, turn, accel, yaw)`。输入相位为弧度，步行及受击权重范围为 0 到 1。调用方从已有事件给出冲击强度与相对时刻。转向弧度、起停权重和当前朝向从原轨迹采样，拧身时外套下摆会根据髋关节屈曲让位。该函数不累计时间，跳回同一时刻得到同一姿态。
- [腿部解算](../../game/actors/hero/leg.gd) 先算脚跟和脚尖滚动的支点，再用两段式逆向运动学解膝盖。直行平踏时脚底在父级坐标里向后移动与角色前进相同的距离。两只鞋的前后支撑点分别取自其鞋底下缘的凸包。直行急停和转向急停分别在 24 个步态相位与 30、60、144 Hz 下检查支撑脚高度。急转、起停过渡和地面高差不属于直行平踏误差测试的口径。

## 持箱步态的实测依据

参考 [Utah MeLLO 数据库](https://github.com/nluttmer1/MeLLO-Data-Library/tree/ea82019e6093b85311b2c5e4865760a5d0945ce6/Data%20Library)，© 2025 Nathaniel G. Luttmer、Nathan I. Baum、Josue Flores-Gonzalez、John M. Hollerbach 和 Mark A. Minor。[原始许可](https://github.com/nluttmer1/MeLLO-Data-Library/blob/ea82019e6093b85311b2c5e4865760a5d0945ce6/LICENSE.txt)采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。[论文第 5.4.3 节](https://doi.org/10.3390/bioengineering12030317)给出实验箱及配重。游戏使用自行计算的位移、角度及相位统计来调整程序动画。没有打包原始轨迹，也没有把实验中的配重设定为案情。

要复核数据，将 1、2、3、5、6 号参与者各 4 份 `Briefcase/Walk/Cut VICON Data` 中的 CSV 保留原文件名，放到同一外部目录，再执行 `python tools/hero/measure.py <目录>`。从 20 段截取数据中找到 15 个完整步态周期。以右脚跟相对骨盆前伸的近地极大值作为周期边界，每周期采样 100 个等相位点。对侧移去掉线性漂移，对手腕和箱体前后摆幅扣除骨盆前移。

下表比较一个完整周期内的峰谷差。参考列为各周期峰谷差的中位数。模型列由 [kinematics.gd](../../checks/hero/kinematics.gd) 在 Godot 中从关节及鞋、腕和箱的局部参考点读取，数值仅用于动作调校。

| 部位 | 持箱实测 | 模型步行 |
| --- | ---: | ---: |
| 骨盆左右 | 4.25 cm | 4.28 cm |
| 骨盆上下 | 4.14 cm | 4.18 cm |
| 头部左右 | 6.90 cm | 6.40 cm |
| 头部上下 | 4.58 cm | 4.20 cm |
| 右手腕前后 | 3.12 cm | 3.32 cm |
| 左手腕前后 | 18.37 cm | 18.17 cm |
| 提箱中心前后 | 5.41 cm | 5.42 cm |
| 提箱俯仰 | 6.48° | 6.53° |
| 右脚跟上下 | 27.94 cm | 28.00 cm |
| 右脚尖上下 | 14.23 cm | 13.45 cm |

样本中完整周期的步幅中位数为 1.407 米。为让鞋尖和箱角收在 0.55 米内，给会客室 0.565 米的通行半径留出余量，模型缩短了步幅和脚尖上扬幅度。测量使用近地前伸时刻推定着地，缺少独立触地传感器验证。实验标记与模型参考点也有解剖位置差异。
