# 双音轨 MP4 检查

从游戏项目目录运行，需 Python 3 和可从命令行调用的 ffprobe。

```powershell
python -B checks/cinema/streams/check.py $film
python -B checks/cinema/streams/check.py --opening $opening
python -B checks/cinema/streams/check.py --primary en $filmEn
python -B checks/cinema/streams/check.py --primary en --opening $openingEn
```

整片为 59,181 帧、八章。第一章独立版为 7,766 帧、无章节。两版均应为 2560×1440、30 fps 的 H.264，配两条 48 kHz 立体声 AAC 音轨。实机画面自带剧情字幕与人物立绘。两份外部 SRT 单独用 `video_index` 核对。

默认按中文版（`--primary zh`）检查，中文（`zho`）在前、英文（`eng`）在后。英文版用 `--primary en`，英文在前、中文在后。两版都只允许第一条音轨设为默认。

脚本扫描媒体包，不完整解码。视频按显示顺序逐帧核对 PTS，按文件顺序核对 DTS 和包时长。报错帧号从零起算。音轨扣除编码预留后应从零开始，包时间连续，片尾允许相差一帧 AAC（每声道 1,024 个采样）。整片章名、章界和字幕另用 [video_index](../video_index/check.py) 核对。时间戳正确的重复画面、烧录字幕和配音内容仍需观看或复听确认。
