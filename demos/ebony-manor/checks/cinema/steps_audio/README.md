# 放映母带复验

在游戏项目目录运行。需要 Python 3.13、NumPy、SciPy、soundfile 和命令行可用的 FFmpeg、ffprobe。将 `$prod` 指向[分别采集两种配音](../../../docs/production.md#含脚步的独立声轨)的目录。检查直接读取 WAV、Ogg 和剪辑表，不启动 Godot，也不写回音频。

## 一次检查完整母带

```powershell
$prod = 'D:\path\to\production'
$env:OPENBLAS_NUM_THREADS = '1'
foreach ($lang in 'zh','en') {
    $plain = "$prod/plain-$lang.wav"
    python -B tools/cinema/offline/mix.py $plain --lang $lang
    if ($LASTEXITCODE) { throw "无脚步母带生成失败 $lang" }
    python -B checks/cinema/steps_audio/check.py --full --lang $lang "$prod/steps-$lang.json" $plain "$prod/film-$lang.wav"
    if ($LASTEXITCODE) { throw "母带检查失败 $lang" }
}
```

已有对照母带时可跳过生成步骤。脚步记录必须与当前剪辑表和配音语言匹配。两条母带要来自同一版混音，只有带脚步版多出脚步轨。脚本用左右声道之差测量强对白处的限幅增益变化，逐帧检查地面采样、变调和发声增益。同帧多人行走时分别核对各人起音。省略 `--full` 可单独复核脚步。

指定 `--full` 时还会在带脚步母带上运行下列三项检查。全部通过后进程返回 0。输出中的偏移单位为 48 kHz 采样点，允许误差为 2 个采样点。

没有整片音频时，可运行 `python -B checks/cinema/steps_audio/test_check.py -v`，用合成信号检查限幅差分、单声道底声与语种错配处理。

## 只有新版母带时

如果更换了窗雪或壁炉底声，旧的无脚步母带无法用于新版的脚步差分。以下检查可直接使用单条母带。

```powershell
$lang = 'en'
python -B checks/cinema/props_audio/waveforms.py "$prod/film-$lang.wav"
python -B checks/cinema/keys_audio/check.py "$prod/film-$lang.wav"
python -B tools/cinema/offline/check.py "$prod/film-$lang.wav" --lang $lang
```

- `waveforms.py` 从 `music/foley.json` 和 `mixing/arrangement.json` 读取动作帧，分别匹配两次合刃、纸张落下、门闩、来访者两次敲门、琴音和其他动作。敲门由 `visitor.knocks` 指定，缺少敲门的母带会报出两个具体帧号。
- `keys_audio/check.py` 核对三音音高、制音、末音留白和配乐进退。用左右声道之差核对母带钢琴轨。
- `offline/check.py` 核对声道、位深、全片时长以及每次对白和唱片声的波形位置。
