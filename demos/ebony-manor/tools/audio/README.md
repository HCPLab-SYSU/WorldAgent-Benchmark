# 乌木庄园声音制作与来源

`game/audio/` 下的 26 个 Ogg Vorbis 文件全部为本项目原创合成素材。未取样商业录音，未使用外部乐谱、音色库、预录混响、第三方音效或真人对白。素材沿用项目自身授权，未额外授予公共许可。下列脚本及乐谱是可编辑的来源。Python 依赖只在离线制作时使用。

- `nocturne.py` 内含 45 小节的原创三拍子夜曲《雪下》（Sous la neige）。弱音钢琴的弦组有轻微失谐和非谐性，琴槌接触声由带限噪声生成。中段加入加弱音器的大提琴，尾段由它接过开头的高音旋律。立体声 `nocturne.ogg` 时长 169 秒，休止保留给庄园环境声。
- `foley.py` 合成冬夜风声 `wind`、雪粒擦窗 `snow`、炉火 `fire`、摆钟擒纵机构 `clock`、机组 `motor` 和断电继电器 `relay`。每种地面有四份不同的落脚、滚掌和摩擦声，分别为木板 `oak`、地毯 `rug`、硬石 `stone`、积雪 `drift`。翻页、进入交谈与确认使用 `page`、`talk`、`accept`。
- `studio.py` 负责噪声、滤波、早期反射、混响、环境循环交叠与编码。制作环境为 Python 3.12、NumPy 2.5.5、SciPy 1.18.1 和 soundfile 0.14.0。随机种子固定，编码器的 OGG 容器序号可能变化。

在游戏项目目录运行以下命令会重新生成相应音频文件，已签入的音频可以直接打包。不要将 Python 依赖或制作目录放进游戏包。

```powershell
python -B tools/audio/nocturne.py
python -B tools/audio/foley.py
```

## 集成

将 `preload("res://audio/sound.gd").new()` 挂到场景树，自动加载原始 OGG。独立混音总线控制本游戏的音量、静音、声像和低通。默认增益 0.55。普通回放使用世界坐标，`camera.get_meta("ear")` 表示实际听点。会客室试走使用局部听点、局部脚底坐标、每帧实际位移和可选的第五个参数 `gait.phase`。试走保留进入前的天气和供电状态。播放速度的单位是世界秒每现实秒。每帧只调用一次 `update` 或 `update_salon`，暂停时也要更新镜头。主动跳转前调用 `reset_transport()`。

配乐和摆钟按现实时间运行。仅连续正放时，供电从开到关才发出短促继电器声。风暴停止时雪粒减弱至无声。脚步按实际姿态跨过半周期触发，逐帧只保留最近的落脚，超过每现实秒 2250 世界秒时省略脚步，避免快进造成密集击打声。声源穿墙衰减与地面采用展示坐标分区近似，未做逐面声学追踪。未被目击的事件不附加提示音。

## 无声检查

在游戏项目目录中用实际的 Godot 4.5.1 控制台程序路径设置 `$godot`。本机检查将游戏必要文件复制到独立测试目录后使用该副本作为 `--path`。

```powershell
python -B checks/audio/levels.py
& $godot --headless --audio-driver Dummy --path game --script (Resolve-Path checks/audio/check.gd).Path
```

`levels.py` 检查解码后的声道、峰值、能量和循环接缝。`check.gd` 只接受 Dummy 驱动，抓取短暂混音并检查回放定位、断电、停雪、镜头方向、房间衰减、静音、脚步与资源释放。数值检查无法判断真实设备上的音色、主观响度与空间听感。
