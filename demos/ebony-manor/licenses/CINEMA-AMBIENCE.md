# 《雪夜回响》窗雪、炉火与厨房蒸汽

剧情放映使用四条专为本片制作的环境循环。全部由项目在 CPU 上以固定种子离线合成，沿用项目授权，未另授公共许可。滤波、噪声与交叠工具见 `tools/audio/studio.py`。合成未使用外部录音、音色库或混响脉冲响应。

下表路径相对于 `game/cinema/`。四条均为单声道 Ogg Vorbis。综合响度按施加场景增益前的文件测量，峰值与 RMS 为解码后的线性幅度，满幅为 1。

| 文件 | 采样率 | 时长 | 综合响度 | 峰值 | RMS |
| --- | ---: | ---: | ---: | ---: | ---: |
| `music/snow_window.ogg` | 32 kHz | 59 秒 | −32.4 LUFS | 0.1611 | 0.0263 |
| `music/hearth_fire.ogg` | 32 kHz | 53 秒 | −33.0 LUFS | 0.1407 | 0.0255 |
| `sound/motifs/hearth.ogg` | 24 kHz | 19 秒 | −26.0 LUFS | 0.3811 | 0.0551 |
| `sound/motifs/steam.ogg` | 24 kHz | 17 秒 | −23.8 LUFS | 0.2880 | 0.0558 |

- **窗雪与木火**　窗板低鸣，风压增强时气流变亮，九阵细雪扫过玻璃。木火由烟道抽气、炉腔和火舌构成，间有火星。`room_tone.py` 让首尾交叠五秒，在斜率低的过零处切开。`game/audio/snow.ogg` 与 `fire.ogg` 仅作响度参照，两条新声各比参照低 5.5 LU。
- **近处炉火与蒸汽**　`motifs.py` 分别叠加炭火爆裂声与蒸汽嘶声、液滴声。两条均在 32 kHz 合成，首尾交叠一秒后以环绕填充方式重采样。壁炉旁和餐桌场景叠加 `hearth`，厨房叠加 `steam`。同名的 `music/hearth.ogg` 是[双声道配乐](CINEMA-MUSIC.md)。
- **共用环境声**　风、机械钟、发电机沿用 `tools/audio/foley.py` 制作的 `game/audio/wind.ogg`、`clock.ogg`、`motor.ogg`。`game/cinema/mix.gd` 根据剪辑表中的 `ambience` 和 `ambience_base` 选择声层。片尾风雪渐止的帧区间见 `game/cinema/mixing/arrangement.json` 的 `wind_stop`。

## 从源码重制

在仓库根目录使用 Python 3.13、NumPy、SciPy、SoundFile 和带 ebur128 滤镜的 FFmpeg。第一条命令只复核现有窗雪与木火的响度、峰值、声道、时长与循环接点。后两条会重写成品，执行前请备份 `game/cinema/music` 和 `game/cinema/sound/motifs`。`motifs.py` 同时重制[动作拟音和开场钢琴](CINEMA-MUSIC.md)，并在编码后解码检查。

```powershell
python -B tools/cinema/score/room_tone.py --check
python -B tools/cinema/score/room_tone.py
python -B tools/cinema/production/motifs.py
```
