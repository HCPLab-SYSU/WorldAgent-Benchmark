# 原生游戏 · v3.1.1

本目录对应 [v3.1.1](PLAYABLE.md)，见[游戏源码](../)和[发行清单](release.json)。主菜单按 G 进入章节图谱，按 D 进入侦探篇。首次点「开始调查」可直接离线开局，按 N 可自选案卷。观察、步行、试走与全知放映归入「探索庄园」。操作、兼容性和验收范围见[发行说明](PLAYABLE.md)与[v3.1.0 性能和碰撞报告](NATIVE-UPDATE.md)。下方保留第一阶段交接记录。

[侦探篇](detective.md)已与原有剧情、观察模式集成。构建及核对见[制作说明](production.md)和[原生版报告](PLAYABLE.md)。剧情的历史验收单独保留。

# 第一阶段交接 · 雪夜回响

**首选「剧情放映」。** 八章，30 fps 共 59,181 帧，自动放映 32 分 52.7 秒。13 位角色在庄园实景里走位、交谈和演示动作。对谈时固定机位，透明半身立绘区分说话人与听者。按 `P` 切到逐句，句尾可按 `J` 翻手记，按空格继续。中途退出后从「继续剧情」接着看。

Windows x64，Godot 4.5.1，Vulkan Forward+。唯一工程在 `game`。从游戏项目目录按 [README](../README.md) 取得完整资产并启动。改动前读[系统架构](architecture.md)，制作与打包见[制作说明](production.md)，复验见[实机检查](../checks/README.md)。

首章 4 分 18.87 秒，包含 16 个空镜。前 32 秒从雪路、门灯和烟囱进入大厅，在钢琴上交给艾琳。天色由庄园内的日期和时刻驱动。详见[天气与空镜设计](screenplay/weather.md)。

发行包内的 `播放剧情.cmd` 直接启动 `--continue-story`。有进度时接着看，没有进度或已完播时从雪路开始。主菜单默认选中可续看的正片。`--story` 和菜单的「剧情放映」始终从第一章开始。首次启动默认英文配音和英文字幕。主菜单可切换语言，剧情中 `F6` 切换界面和字幕，`F7` 轮换配音跟随、中文、英文。语言偏好与剧情位置分开保存。

游戏中可按 `F1` 随时打开显示、渲染、声音字幕、游玩偏好和操作指南。按 `F11` 或 `Alt + Enter` 切换全屏，按 `F3` 切换帧率显示。首次启动为无边框全屏、精细画质。若显示异常，双击 `窗口启动.cmd`。更改窗口、全屏或显示器后有 12 秒确认，未确认就恢复上次配置。设置界面提供中文与英文。

## 观看与操作范围

| 入口 | 时间与内容 | 观看进度 |
| --- | --- | --- |
| 剧情放映 `--story` | 38 场、420 段人物演出和 40 个实景空镜。327 次台词播放，每种语言各 324 条录音。可开关配音与字幕、选章、重听、按人物或线索查手记 | 独立保存剧情位置、配音和字幕偏好。倒回后，后续手记随之收起 |
| 全知放映 `--film` | 原案 154 小时按时间顺序剪为七章、100 镜，约 13 分 21 秒 | 与自由观察共用案件时钟，按 `C` 可切换 |
| 自由观察 `--observe` | 地图、跟随、随身视角、纪事、行踪、时间定位和书签 | 可在当前时刻换房间、换视角或进入步行游览 |

全知放映和自由观察含剧透。收起其他面板后按 `K` 打开「剧情重演」，用 `1` 至 `4` 选择片段。按 `Esc` 或播完返回原镜头，保留案件时间和正片续看位置。四段都可直接选，建议看完正片再用。

步行游览（`--wander`）沿用案件时钟，可从庭园经主梯与回廊走到二层会客室。会客室试走（`--salon`）单独操控侦探，按 `2` 切换近景，交谈时用数字键回答。试走的短对白只有文字和动作。

剧情对白、调查、推理和手记属于剧本改编。原案事实以导出的观察数据为准。第一阶段故事和结局固定，暂不支持指挥案件人物、提交证物、指认或改写事件。

## 写入范围

| 模块 | 主要路径 | 验收入口 |
| --- | --- | --- |
| 剧本、剪辑、剧情续看与手记 | tools/cinema/script、tools/cinema/production、game/cinema 下的 cut.json、player.gd、progress.gd、notebook.gd、notes | checks/cinema/feature/run.ps1、checks/cinema/startup、checks/cinema/notes |
| 对谈、走位、特写与专场 | game/cinema 下的 photography.gd、blocking、acting、episodes、evidence、stage_light.gd | checks/cinema 下的 conversation、motion、light、evidence 和各专场检查 |
| 对话框、立绘与表情 | game/cinema/titles、game/cinema/portraits、tools/cinema/portraits | checks/cinema/stills.gd、checks/face |
| 剧情配音、配乐与混音 | game/cinema 下的 mix.gd、mixing、voice、music，tools/cinema 下的 speech、score、offline、master | checks/cinema 下的 mix、footfalls、keys_audio，tools/cinema/score/check.py |
| 全知放映、自由观察与重演 | game/main、game/camera、game/cinema/replay_links.gd、game/cinema/reconstruction.gd | checks/film.gd、checks/camera、checks/reading、checks/journey.gd、checks/cinema/links、checks/cinema/reconstruction |
| 全馆步行、楼梯和门洞 | game/explore、tools/explore | checks/explore、checks/roam.gd、checks/journey.gd |
| 观察数据与时间 | game/data、game/world、tools/replay | checks/timeline、checks/routes |
| 界面与实拍图录 | game/ui、game/portraits、tools/portraits、tools/art/catalog.gd | checks/album.json、checks/catalog.json、checks/chronicle、checks/trails |
| 建筑和灯光 | game/manor、game/art/estate、tools/art/estate、tools/art/bake | checks/visual.gd、checks/sightlines.gd |
| 大厅、会客室与陈设 | game/scenery、game/art/salon、game/art/commissions、tools/art/baseline | checks/scenery、tools/art/commissions |
| 天气与窗景 | game/weather、game/snowglass、tools/snowglass | checks/weather、checks/snowglass |
| 演员与面部 | game/actors、game/art/people、tools/art/leading、tools/art/wardrobe、tools/art/refine、tools/company、tools/hero、tools/face | checks/hero、checks/company、checks/face、checks/look、checks/acting |
| 侦探试走 | game/walk | checks/walk、checks/journey.gd |
| 观察与试走声音 | game/audio、tools/audio | checks/audio |
| 打包和性能 | tools/build | checks/windows.ps1、checks/frame_times.gd |
| 显示与游玩偏好 | game/main 下的 display、video、preferences、options，以及 game/ui/settings.gd | checks/settings、checks/locale/session、checks/journey.gd |

六件陈设的[制作脚本](../tools/art/commissions/)、[游戏模型](../game/art/commissions/)与[许可说明](../licenses/dot/)分别保存。

## 改动后复验

- 调整对白顺序或片长后，复核台词编号、手记引用、场次走位、专场索引、音画同步和重演边界。源码快测后，用 [feature/run.ps1](../checks/cinema/feature/run.ps1) 的 `-Pack` 指定新 PCK，带 `-Full` 检查整片。全知放映和观察另跑 `film`、`journey`。
- 13 位演员使用独立绑定的模型。把手臂、手套或托盘的位置改动带回 `tools/art/refine` 后，连同提箱半径、杯面、接触阴影、步态与过门姿态一起检查。改脸和衣领后重拍受影响的立绘和档案肖像。
- 以 2560×1440 作为取景和界面检查基准。调整建筑、家具或树列时，除了重出网格，还须检查通行图、门扇、人物路线和剖切。对应命令见[制作说明](production.md)。

## 后续边界

- 新的镜头、陈设或人体改动请先看房间全景、近景、移动、背侧与转场，再复核相关时间点。仅调整外观时应保持案件源包及时间表不变。
- 记录中房间编号与展示中的物理区域并非一一对应。二层会客室属于空间设计，不能作为一条新的案例地点事实。
- 若继续多人开发，分配独立路径，并单独指定一人负责 game/main、二进制汇入和发行。每次只提交本次变更。运行目录、源模型缓存和实机输出留在仓库外。
