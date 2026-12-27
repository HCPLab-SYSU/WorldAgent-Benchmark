# 英文对白干声

与[中文制作环境](../README.md)共用 Python 依赖、Kokoro 1.1 模型包和 CPU 后端。英式注音词典随模型包提供。请从游戏项目目录运行，`$work` 指向准备好的外部工作目录。

```powershell
$py = Join-Path $work 'venv\Scripts\python.exe'
& $py tools/cinema/speech/english/render_en.py "$work\wav-en" --model "$work\kokoro-multi-lang-v1_1" --jobs 5
```

脚本从剪辑工具的 `parse()` 读取角色、情绪和母带编号，用 `game/locale/en/lines/01.json` 至 `08.json` 的台词合成。可用 `--cuts 文件名.json` 指定含 `cuts` 数组的剧本快照，`--chapters 01 04` 限定章节，`--check` 检查台本和读音。遇到未收录的单词时，在 [pronounce.py](pronounce.py) 增补音素。

干声写入 `wav-en/章号/编号.wav`，24 kHz、单声道、16 位 PCM。保留 `.speech.json` 可增量重录。`durations.json` 只汇总当次选中的录音，单位为秒。生成期间同一目录只运行一个实例。剪辑工具另行分配帧数、转码、计算口型与添加回放效果。

- `01_001` 为整段唱片母带，`04_026` 取其后半段。`sample_offset` 是取样起点，单位为母带采样数。
- `01_051` 在改口前停顿 1.2 秒，`08_009` 分三段录制。`onsets` 记录各段起音相对于 WAV 开头的采样数。换算为片中帧号时除以 800 再加剪辑段的 `start` 和 `lead`。
- [render_en.py](render_en.py) 的 `SHORT` 为试听后校准的短句切点。若更换台词、语速、角色或模型，请复听对应短句，确认引导词已完整裁去。
