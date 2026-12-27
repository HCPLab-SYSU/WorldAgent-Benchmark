# 中文对白的离线制作

从游戏项目目录执行。使用 Python 3.12，制作环境与原始 WAV 放在工作树外。首次准备需下载公开模型和依赖，此后可断网完成全部台词。仅使用 CPU。

```powershell
$work = Join-Path $env:TEMP 'EbonySpeech'
New-Item -ItemType Directory -Force $work | Out-Null
uv venv --python 3.12 "$work\venv"
$py = "$work\venv\Scripts\python.exe"
uv pip install --python $py -r tools/cinema/speech/requirements.txt

$archive = "$work\kokoro.tar.bz2"
curl.exe -fLSs --retry 2 -o $archive https://github.com/k2-fsa/sherpa-onnx/releases/download/tts-models/kokoro-multi-lang-v1_1.tar.bz2
if ((Get-FileHash $archive).Hash -ne 'B78E1AC42B852E839CCEAAFBE88F66806BF5860992D1D7B9A3F2AD1198427AED') { throw '请核对模型包版本' }
tar -xf $archive -C $work
```

输入文件 `$work\lines.json` 是 UTF-8 数组。以下两句仅供试音。

```json
[
  {"id":"01_001","speaker":"detective","text":"门外的雪，已经没过了台阶。"},
  {"id":"01_002","speaker":"butler","text":"先生，请把外套给我。"}
]
```

```powershell
& $py tools/cinema/speech/render.py "$work\lines.json" "$work\wav" --model "$work\kokoro-multi-lang-v1_1" --jobs 8
```

- `id` 须唯一，只用英文字母、数字、连字符和下划线。`speaker` 沿用 `game/data/story.json` 的人物编号。音色见[配音来源](../../../licenses/CINEMA-VOICE.md)。
- 每句以自然标点分隔，建议控制在约 30 个汉字以内。超过 510 个音素记号时需拆句。
- [读音校对表](readings.json) 按编号列出原文片段和辅助注音用的同音字，例如用“支”提示量词“只”的平声。仅当编号和片段均匹配时应用。输入条目也可用 `spoken` 为整句指定读法，优先于校对表。字幕仍使用原文 `text`。
- 每条输出 `{id}.wav`，单声道、24 kHz、16 位 PCM，目标响度 −20 LUFS，采样峰值最高 −2 dBFS。人物录音不加环境或留声机效果。完整清单的 `durations.json` 将编号映射到含首尾停顿的秒数。
- 保留输出目录的 `.speech.json` 可续跑。脚本核对台词、角色、生成器和 WAV 摘要，成功渲染一句即保存一次进度。每次运行只为本次输入更新时长表。分批处理后以合并清单对同一目录再运行一次，即可汇总时长。请勿同时向同一目录运行两个实例。
