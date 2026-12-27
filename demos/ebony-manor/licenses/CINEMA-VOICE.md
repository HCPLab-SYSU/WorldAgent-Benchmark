# 《雪夜回响》中英文对白与音色来源

八章剧情共 420 个剪辑段，其中 327 段有对白。13 位出镜角色和唱片中的薇拉均使用离线合成配音。中英文各引用 324 条录音，两版共用台词编号，分别合成、校音和计时。游戏读取 24 kHz 单声道 Ogg Vorbis 干声，放映时另加隔门、唱片等效果。模型、音色向量、词典、制作工具和 WAV 母带不随游戏分发。

## 模型与制作工具

- [Hexgrad 的 Kokoro-82M-v1.1-zh 模型卡](https://huggingface.co/hexgrad/Kokoro-82M-v1.1-zh)与所用模型包的 `LICENSE` 标注 [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0)。模型作者致谢中文训练数据提供方龙猫数据（LongMaoData），并另列了包括 Maple 和 Vale 在内的合成英文训练数据。
- 两版均使用 [k2-fsa / sherpa-onnx 的 kokoro-multi-lang-v1_1 转换包](https://k2-fsa.github.io/sherpa/onnx/tts/all/Chinese-English/kokoro-multi-lang-v1_1.html)中的 `model.onnx`、`voices.bin` 和 `tokens.txt`，通过 [ONNX Runtime](https://github.com/microsoft/onnxruntime) 在 CPU 上推理。
- 中文由 [Misaki](https://github.com/hexgrad/misaki) 注音，按 `tools/cinema/speech/readings.json` 校读。英文使用模型包内的英式发音词典 `lexicon-gb-en.txt` 和项目的 `english/pronounce.py`。用 NumPy、SciPy 与 [pyloudnorm](https://github.com/csteinmetz1/pyloudnorm) 处理干声，用 FFmpeg 的 libvorbis 编码。
- 模型许可只说明上述模型的来源。剧本、译文与成品配音沿用本项目授权，本清单未为其另授公共许可。

## 角色与预设音色

| 角色 | 中文 | 英文 |
| --- | --- | --- |
| 罗伊 · 侦探 | zm_033 | zm_033 |
| 科尔 · 作家 | zm_037 | zm_037 |
| 马丁 · 管家 | zm_080 | zm_080 |
| 艾琳 · 钢琴师 | zf_022 | zf_022 |
| 费恩 · 出版商 | zm_050 | zm_050 |
| 玛莎 · 姨妈 | zf_019 | zf_019 |
| 格林 · 医生 | zm_025 | zm_025 |
| 安娜 · 护士 | zf_039 | zf_039 |
| 露西 · 女佣 | zf_003 | af_maple |
| 贝拉 · 厨师 | zf_040 | zf_040 |
| 哈特 · 猎人 | zm_014 | zm_014 |
| 老乔 · 园丁 | zm_056 | zm_056 |
| 维克多 · 庄园主人 | zm_031 | zm_031 |
| 薇拉 · 唱片中的声音 | zf_026 | bf_vale |

`game/cinema/cut.json` 中的 `id` 标识台词，`voice` 指向 `game/cinema/voice/<编号>.ogg` 和其 `en/` 子目录下的同名文件。`04_025`、`07_028`、`08_024` 三处重播 `01_001`。`04_026` 单独存放，从同语言 `01_001` 的后半句直接截取。本版中文跳过 55,968 个采样点，英文跳过 44,640 个采样点。

## 从源码重制

先按 `tools/cinema/speech/README.md` 在仓库外准备 `$work`、Python 3.12 虚拟环境与模型。把含 libvorbis 的 FFmpeg 加入 PATH。中文台本来自 `tools/cinema/script`，译文来自 `game/locale/en/lines`。从仓库根目录按章制作，先录第一章，供第四章截取。最后一步会重写配音、剪辑、声音帧表和英文口型表 `game/locale/en/mouth.json`，重制前请备份原件。

```powershell
$py = Join-Path $work 'venv\Scripts\python.exe'
$model = Join-Path $work 'kokoro-multi-lang-v1_1'
& $py -B tools/cinema/production/assemble.py --dialogues "$work/lines"
if ($LASTEXITCODE) { throw '导出台词失败' }
foreach ($n in 1..8) {
    $ch = '{0:00}' -f $n
    & $py -B tools/cinema/speech/render.py "$work/lines/dialogue$ch.json" "$work/wav-zh/$ch" --model $model
    if ($LASTEXITCODE) { throw "中文第 $ch 章录制失败" }
}
& $py -B tools/cinema/speech/english/render_en.py "$work/wav-en" --model $model
if ($LASTEXITCODE) { throw '英文录制失败' }
& $py -B tools/cinema/production/assemble.py --wav "$work/wav-zh" --english "$work/wav-en"
```

给英文录制命令加 `--check` 可单独检查台本、词典和模型包。重新装配后核对两种语言的 `voice` 文件集合，清点旧版遗留音频，再按[配乐与拟音说明](CINEMA-MUSIC.md)复核动作与起音。
