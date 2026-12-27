# 《窗上的霜》配乐与《雪夜回响》拟音

本片的配乐、现场钢琴、动作拟音和[环境声](CINEMA-AMBIENCE.md)均由项目原创合成，沿用项目授权，未另授公共许可。制作未取样外部录音，也未引入外部乐谱、音色库或预录混响。中英文两版共用音乐和动作帧表，配音来源见[中英文对白](CINEMA-VOICE.md)。

## 配乐与基础声音

乐谱保存在 `tools/cinema/score/parts.py`。同目录的 `render.py` 使用 `tools/audio/nocturne.py` 的弱音钢琴和大提琴模型、`tools/audio/studio.py` 的滤波与房间反射工具。中提琴由大提琴模型调整声部与低频响应得到，悬疑段另写了拨奏和短弓。主题中的 A、D、降 E、C 在访谈中把降 E 还原为 E，断电后只留下 D 与降 E。片尾由大提琴带回原来的四音，钢琴接回访谈的变奏，以 D 大三和弦收束。

下表为 `game/cinema/music/` 中除窗雪、木火外的 18 条 32 kHz Ogg Vorbis。前六首配乐可整曲循环，三段转场和第七章钢琴只播放一次。以上十条为双声道，其余道具声为单声道。峰值和 RMS 均为文件解码后的线性幅度，满幅为 1。

| 名称 | 秒 | 峰值 | RMS | 内容 |
| --- | ---: | ---: | ---: | --- |
| snow | 84.20 | 0.739 | 0.052 | 雪夜主题，0.59 秒第一枚琴音 |
| doubt | 71.20 | 0.608 | 0.063 | 怀疑，拨弦与右手错拍应答 |
| hearth | 83.40 | 0.740 | 0.063 | 温情访谈，三拍子 |
| blackout | 70.70 | 0.729 | 0.053 | 断电，首句留空逾一秒 |
| danger | 70.10 | 0.731 | 0.058 | 危险，短弓和两处骤停 |
| truth | 100.20 | 0.675 | 0.063 | 回忆与片尾，49.2 秒起剩 51 秒，81.2 秒起剩 19 秒 |
| cut | 2.55 | 0.730 | 0.072 | 断电时的闷奏重音 |
| shiver | 3.24 | 0.728 | 0.064 | 突然惊觉时的弦乐和音 |
| recall | 4.75 | 0.736 | 0.071 | 回忆引入，倒放琴音在 1.89 秒转为正向 |
| needle | 1.65 | 0.590 | 0.036 | 老式留声机起针，0.458 秒离盘 |
| glass | 1.90 | 0.589 | 0.062 | 基础素材，玻璃轻碰，0.04、0.48 秒 |
| dull | 1.90 | 0.586 | 0.049 | 沿用 glass 第一次碰杯，第二次握住杯身，余振缩短 |
| knock | 2.65 | 0.630 | 0.054 | 基础素材，两短一长，0.04、0.32、0.96 秒 |
| thud | 1.28 | 0.642 | 0.047 | 书本落地，0.021 秒书角触地，0.089 秒拍平 |
| keys | 3.50 | 0.528 | 0.086 | 第七章在琴前弹出 A4、D5 和 E5，留下未弹的末音 |
| paper_cut | 3.80 | 0.558 | 0.016 | 两次合刃与菜单纸落下 |
| latch | 1.10 | 0.594 | 0.031 | 门扇合拢，闩舌入槽 |
| visitor | 1.10 | 0.574 | 0.071 | 第八章来客以指节叩门两次，间隔 11 帧 |

## 片中动作

`tools/cinema/production/motifs.py` 以固定种子合成下列声音，在 32 kHz 处理后输出至 `game/cinema/sound/motifs/`，均为 24 kHz 单声道 Ogg Vorbis。该目录的 `hearth` 和 `steam` 为[环境循环](CINEMA-AMBIENCE.md)。

| 文件名（省略 .ogg） | 声音与用途 |
| --- | --- |
| `wrong_keys`、`turn_key` | 开场两遍 A4、升 C5、E5。片尾松开琴键时只听见制音毡回落，不再弹出新音 |
| `chimes`、`contrast` | 用同一组瓷杯共振合成两版杯声。首击一致，间隔 10,560 个采样点（0.44 秒）后，缺口杯的第二击只剩短促的杯底和托碟声 |
| `heel` | 鞋跟碰门，两短一长。与来客指节双叩的 `visitor` 分开 |
| `strike`、`chair`、`roll` | 火柴擦盒、椅脚擦地、酒杯倾倒后在桌布上滚动 |
| `sleeve`、`brass` | 衣袖擦动、金属小件碰到木面 |
| `breath` | 第五章罗伊吸气、喉头收紧又松开的 2.2 秒拟音。中英文版共用。`roy_breath.py` 取项目自制的四个 200 毫秒无词切片 `roy-air.wav`，分离喉音和气流再合成。`capture_roy.py` 使用[中文配音](CINEMA-VOICE.md)中的 `zm_033` 重新采集，模型采样有随机性。没有可辨的台词，不计入配音录音数 |

本版剪辑中的 `glass`、`dull`、`knock` 分别触发 `chimes`、`contrast`、`heel`。基础声音库保留同名旧版素材。`blow` 复用 `thud.ogg`。脚步按地面调用 `game/audio/` 的项目原声，唱片底噪由 `game/cinema/mixing/library.gd` 按固定种子生成。

## 从源码重制

先按[双语配音说明](CINEMA-VOICE.md)装配剪辑。`tools/cinema/production/score_map.py` 按场次、台词编号与相邻动作定位，生成下列两份 30 帧每秒的时间表。调整剧本后应以新表为准。

- `game/cinema/mixing/arrangement.json` 记录配乐淡入淡出、片尾风止与第七章钢琴落键帧。
- `game/cinema/music/foley.json` 记录各次动作的起始帧、时长、正常增益与对白期间的增益。`paper_cut`、`latch`、`visitor` 还记录各次起音。三条的随机种子分别固定为 24219、27090、50499。整体平移镜头时音色不变，改变动作间隔或录音长度后需重新合成。

从仓库根目录运行，使用 Python、NumPy、SciPy、SoundFile 与含 libvorbis 的 FFmpeg。原配乐使用 Python 3.12，拟音工具可用 Python 3.13。生成前请备份两个音频目录。`dull.py` 读取 `foley.py` 生成的 `glass.ogg`，`motifs.py` 会同时重制近处炉火与厨房蒸汽。

```powershell
python -B tools/cinema/score/render.py
python -B tools/cinema/score/foley.py
python -B tools/cinema/offline/dull.py
python -B tools/cinema/score/keys.py
python -B tools/cinema/offline/props.py
python -B tools/cinema/score/visitor.py
python -B tools/cinema/production/motifs.py
```

`python -B tools/cinema/score/check.py` 只解码检查六首配乐、三个转场及四条基础道具声。`python -B tools/cinema/score/visitor.py --check` 检查来客叩门的两处实际起音。`motifs.py` 在生成时复核编码后的采样数、峰值、钢琴音高、两版杯声、鞋跟节奏及环境循环接点。
