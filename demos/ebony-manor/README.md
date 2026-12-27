# 乌木庄园 · Godot 原生版

**Windows x64 · v3.1.1**　[在线查案](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh)　·　[Windows 下载与发布状态](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh#download)　·　[版本与 SHA-256](docs/release.json)　·　[源码入口](#从源码启动与打包)

雪夜里，侦探刚刚抵达庄园。书房茶杯还温着，钢琴家说大厅的钟不准。离九点还有三个小时，商人等着你赴约，有人却准备同时烧掉一本账。

## 下载与升级

完整解压 **EbonyManor-Native-v3.1.1-Win64.zip**，双击 **开始调查.cmd** 进入中文侦探篇。英文入口为 **Start Investigation.cmd**。双击 **EbonyManor.exe** 打开整个庄园，第一项「扮演侦探」或「Play as Detective」是同一入口，也可以按 D。首次点击「开始调查」直接进入离线长篇。已有存档时选「继续调查」或「回顾结案」。按 N 可自选案卷。程序离线可玩，保留同目录的 PCK、runtime 和许可证文件。需要支持 Vulkan 的 Windows x64 电脑。

从旧版升级时，请解压到新文件夹，再打开新目录里的程序。主菜单右上角会显示 **v3.1.1**。游戏沿用本机存档位置，建议先备份 [调查存档](docs/detective.md#存档与问题处理)。保留旧目录，避免混用不同版本的 EXE、PCK 或 runtime。游戏无需安装 Godot 和 Python，Windows 程序未签名。

本版精简了庄园菜单与调查入口。首次查案可直接开局，现场优先标出可查线索。观察、漫游和全知放映归入「探索庄园」。[版本与验收说明](docs/PLAYABLE.md) · [发行清单](docs/release.json) · [v3.1.0 性能与穿模实测](docs/NATIVE-UPDATE.md)

**English**　Extract **EbonyManor-Native-v3.1.1-Win64.zip** in full. Open **EbonyManor.exe** for the main menu, **Start Investigation.cmd** for the detective campaign or **Play Story.cmd** to start or resume *Echoes in the Snow* in English. On first launch, the menu, subtitles and story voices default to English. Detective navigation is available in English. The original case text, testimony and puzzles are in Chinese. See [Start Here.txt](tools/build/Start%20Here.txt) for controls.

## 直接打开第四章分支图

在主菜单按 **G** 或点击「章节图谱」，按 **4**。若尚未收录，先看剧透提示，再按回车确认。选上方「预先补充燃料」查看青色假设路线。**金线记录正片**。假设只供对照，不会改变放映、调查存档或案件结果。按 Esc 回主菜单。

在图谱里按 ↑ ↓ 选择路线，← → 逐步查看，Tab 切换世界记录与关联溯源，A 展开全案。滚轮缩放，拖动平移，Home 复位。放映中按 G 只开放已经走到章末的内容。第一次选择玩法时才加载室内与演员。内存紧张时，可在入场前按 F1，进入「渲染细节」打开「节省纹理内存」。

| 想做什么 | 去哪里 |
|---|---|
| 亲自破案 | 扮演侦探 → 开始调查。八章，十四个地点，人物对质、实物复验、章末论证与终审 |
| 先试一局短案 | 在侦探入口按 N，选经典六区或全庄园快案。留意行动耗时、照明、人物交班与九点的约定 |
| 观察世界规则 | 在侦探入口按 N，选择联网调查。案件引擎按实际状态执行 Coding Agent 生成的条件和动作。按 R 查看调查足迹和局内规则 |
| 查剧情分支图 | 主菜单按 G 或选 Chapter Atlas。数字选章，方向键查看路线，Tab 对照记录 |
| 看八章剧情 | 剧情放映或继续剧情。原有中英文配音、字幕、手记和播放进度保留 |
| 自己选择镜头与时刻 | 在「探索庄园」中选全知放映、自由观察、步行游览或会客室试走。放映与观察包含剧透 |

### 我该先做什么

首次点「开始调查」即为离线长篇。入场后点击「走在前面的钟」，或按 F 选择行动。按 L 查看目标，M 查看房间连接，J 打开案卷，R 回看与分支重查。每次行动自动保存。侦探篇使用中文，可选本机中文朗读。已有剧情片位、观察档案和侦探案卷各自保存。

联网调查是可选模式，需要填入自己的服务地址、模型和密钥，可能产生费用。连接配置保留至本次侦探会话结束。正式游戏不依赖浏览器或外部 Python 环境。

### 两份独立的案卷

侦探篇《九点钟声》和原有的《雪夜回响》共用同一个三维庄园和演员。前者根据玩家选择实时演算，后者保留既有剪辑和观察数据。两份案卷的剧情、时间和证据分开保存。

## 雪夜回响

> “您也听见了。爸爸平常可等不到第二遍。”
>
> “你在叫他？”

天刚亮，艾琳在琴上故意弹错了一个音。平时，父亲总会下来纠正她。今天，她已经弹了两遍。

![天亮前的庄园和门灯](docs/images/approach.jpg)

## 播放八章《雪夜回响》

在 Windows x64 上完整解压 `EbonyManor-Native-v3.1.1-Win64.zip`，双击 **`播放剧情.cmd`**。第一次从雪路开场，中途离开后再打开会接着看。看完后从头开始。游戏可离线运行，需要支持 Vulkan 的显卡。

想从头重看、调画质或自由观察，打开 **`EbonyManor.exe`** 进入主菜单。保留同目录里的 `EbonyManor.pck`、`runtime` 和 `licenses`。另见[发行与验收报告](docs/PLAYABLE.md)。

**八章，正片约 32 分 53 秒。** 章末图谱展示、暂停与手动查阅会增加总时间。 开场沿雪路走进庄园，先听风声和琴声。全片有十三位在场人物，中英文配音均为离线合成。对话时，画面两侧的人物立绘会随神情变化呈现不同的冷暖色调，说话的一方会亮起。你可以一路看到结局，也可以在一句证词说完后停下来，翻开手记对照原话。

首次启动默认英文配音、英文字幕和英文界面。已有语言偏好会保留。可在主菜单右上角切换界面语言，剧情放映中也可以单独切换配音。旧版没有标明剪辑版本的观看进度会保留原来的秒数，想看完整的新开场请选择「剧情放映」。有进度时，主菜单默认选中「继续剧情」，按回车即可接着看。

Voices, subtitles and menus default to English. Select **Story** to begin. During the screening, `F6` switches the interface and subtitles. `F7` cycles between matching the interface, Mandarin and English. Use `Space` to pause, `J` for the notebook and `Tab` for chapters. Press `F1` for settings and `F11` or `Alt + Enter` for full screen. [Meet the cast](docs/images/portraits.en.jpg).

两句对白之间有时会安静几秒。留意三维场景里人物的走位和手上动作，这些细节也在讲案情，不用连按 `Enter`。

![剧情放映中的对话与人物立绘](../../cases/media/story-en.png)

| 想做什么 | 剧情放映中的操作 |
| --- | --- |
| 暂停或继续 | 按空格，或单击画面空白处 |
| 自己掌握对话节奏 | 按 `P` 切到逐句，每句结束后按空格或点击对白框继续。再按 `P` 恢复自动播放 |
| 再听一句 | `↑` 回到上一句，`↓` 或 `Enter` 进入下一句，`←` 和 `→` 前后跳 10 秒 |
| 查证词 | 按 `J` 打开侦探手记，按线索或人物查找，再按 `J` 收起 |
| 查章节图谱 | 按 `G` 回看已完成章节。图谱中按空格暂停或恢复展示，按 `G` 继续放映 |
| 换章节 | 按 `Tab` 选章，或移动鼠标调出控制栏，拖动进度条 |
| 更换语言 | `F6` 切换界面和字幕，`F7` 依次切换跟随界面、中文配音和英文配音 |
| 调整声音和字幕 | `V` 开关配音，`C` 开关字幕，`M` 静音 |
| 中途改设置 | 按 `F1` 或点放映底栏的「设置」。按 `Esc` 回到原来的播放、暂停或逐句等待状态 |
| 中途离开 | 按 `Esc` 逐层退回主菜单，下次选「继续剧情」。选「剧情放映」会从头开始 |

手记只显示当前进度之前的内容。倒回去，后面的记录也会暂时收起。第一次看建议按顺序播放，跳到后面的章节会一并解锁此前的记录。

## 调整显示与游玩体验

按 **`F1`** 打开设置。鼠标可点选档位和拖动滑块。用键盘时，`Tab` 或 `Shift + Tab` 切换分类，上下键选行，左右键调整，`Enter` 切换。连按两次 `R` 恢复本页默认值，保留当前界面语言。关闭设置自动保存。

| 想做什么 | 操作 |
| --- | --- |
| 切换全屏 | `F11` 或 `Alt + Enter` 在窗口和上次选用的全屏方式之间切换。首次使用无边框全屏 |
| 换显示器或调大小 | 在「显示与画质」选显示器、窗口、无边框全屏或独占全屏。窗口可拖动边缘调整。全屏沿用桌面分辨率 |
| 恢复可见窗口 | 设置页预览新显示模式时按 `Enter` 保留，按 `Esc` 或等待 12 秒恢复。若启动时看不到画面，双击 **`窗口启动.cmd`** 回到主屏窗口 |
| 减轻显卡负载 | 先试「均衡」。仍不流畅可选「轻量」或调低渲染比例，字幕与界面保持原有清晰度。按 `F3` 看实际帧率 |
| 在高刷新率屏幕游览 | 帧率上限默认 60。选择最右侧的 Hz 档可跟随显示器，最高 240。垂直同步、显卡负载和外部限帧也会影响实际帧率。剧情与菜单上限为 30 |
| 听清对白 | 在「声音与字幕」分别调整总音量、音乐和剧情配音。剧情字幕有 100%、115%、130% 三档 |
| 调镜头与行走 | 在「游玩偏好」调整灵敏度、反转纵向视角、默认快走、切到后台时暂停和静止节能。剧情画幅可选自适应或固定 16∶9 |

## 用播放器看正片

自行完成[离线制片](docs/production.md)后，可在 `dist/preview` 中查看两个完整版本。打开 **`EbonyManor-Story.mp4`** 看中文版，打开 **`EbonyManor-Story-English.mp4`** 看英文版。两版都带八个可跳转的章节和中英双音轨。文件名里的 `Opening` 表示单独的第一章。

画面里的对白和口型按默认配音制作。切换视频音轨后，画面仍沿用原来的语言和节奏。要看对应口型，请打开另一版视频，或在游戏中按 `F7`。每部正片另有两份 SRT，放在 `subtitles` 下的同名目录。视频和游戏便携包分开存放，源码克隆与游戏 ZIP 均不包含影片。

![《雪夜回响》透明背景人物立绘](docs/images/portraits.en.jpg)

## 看完后，回庄园走走

本地的 `dist/preview/EbonyManor-Tour.mp4` 是 2 分 14 秒的实机巡览，含 15 个跳转点。它从大门走到二层会客室，演示地图、跟随、书签和试演对话。部分镜头会提前显示案情。

**「全知放映」含剧透。** 它把原案的 154 小时剪成七章、100 个镜头，正常速度约 13 分 21 秒。想知道同一时刻另一个房间里发生了什么，按空格暂停，再按 `C` 切到自由观察。

**剧情重演也含剧透。** 在全知放映、自由观察或步行游览中，收起地图或档案，按 `K` 打开「剧情重演」。按 `1` 至 `4` 或点击列表，选一场重看。片段结束后自动返回原来的时刻和视角，也可按 `Esc` 提前返回。重演不会改写观察存档或「继续剧情」的进度。

- **自由观察**　按 `Tab` 打开双层地图，选择房间。单击人物跟随，按 `1` 切到随身视角，按 `2` 看近景。按 `J` 翻纪事，按 `L` 查行踪，按 `T` 定位时间，按 `B` 收藏镜头。
- **步行游览**　从正门穿过前厅，在大厅右转上主梯，到彩窗前左转，沿回廊去二层会客室。用 `WASD` 走动，拖动鼠标环视，按住 `Shift` 加速。试着拖动时间轴，看看大厅和会客室的两座落地钟。
- **会客室试走**　提着手提箱走到窗边，按 `2` 拉近镜头。点钢琴师或管家走近交谈，用 `1`、`2` 选择回答。这里的短对话用文字和动作呈现，没有配音。

按 `F12` 拍照。观看进度、书签和偏好保存在本机。更多按键见[随包说明](tools/build/开始游戏.txt)。

## 从源码启动与打包

本目录是《乌木庄园》v3.1.1 的独立游戏工程。运行下方命令前，先在 WorldAgent-Benchmark 仓库中进入 `demos/ebony-manor`。本目录提供游戏、案件内核、成品资源、检查、制作工具和许可说明。游戏包和源码分开提供。

唯一的 Godot 工程在 `game`。从游戏项目目录打开 PowerShell，将 `$env:GODOT` 指向 Godot 4.5.1 控制台程序，将 `$env:GODOT_TEMPLATE` 指向同版本的 `windows_release_x86_64.exe`。资源随源码提供。侦探篇开发运行需 Python 3.11+，打包使用 CPython 3.12 和 [构建工具](docs/production.md)。

```powershell
& $env:GODOT --path .\game -- --gallery --lang=zh
& $env:GODOT --path .\game -- --detective
& $env:GODOT --path .\game -- --story
.\tools\build\release.ps1 -Engine $env:GODOT -Template $env:GODOT_TEMPLATE -Destination .\dist\v3.1.1 -Archive
```

`-- --story --lang=en --voice=zh` 可以用英文字幕听中文配音。用 `-- --continue-story` 直接接续放映，省略入口参数可打开主菜单。保留分隔符 `--`，把 `--story` 换成 `--film`、`--observe`、`--wander` 或 `--salon`，可分别进入全知放映、自由观察、步行游览或会客室试走。内核与[三维游戏](game/detective/)通过进程管道通信，源码位于 [runtime](runtime/)。

[制作说明](docs/production.md) · [实机检查](checks/README.md) · [资产与许可](licenses/CREDITS.md) · [当前交接](docs/STATUS.md) · [系统架构](docs/architecture.md) · [发行验收](docs/PLAYABLE.md) · [第一阶段历史记录](REPORT.md) · [陈设制作脚本](tools/art/commissions/)

## 关于原案与改编

全知放映和自由观察依据 `manor_night` 的零干预观察记录。剧情放映为讲完整个案件补写了对白、调查过程与推理。手记引用的是剧中原话，不能把这些补写内容当作原案记录中的证据。

第一阶段的放映和观察遵循固定案情。要亲自举证、指认或改变事件走向，请从主菜单进入侦探篇。

## 来源与使用范围

本目录基于 EbonyManor-Native v3.1.0（b04169e57af53211c9c28f0e5658d39b7d0ff309）。v3.1.1 调整游戏入口与现场操作，保留原案件内核的存档格式。开发记录、工作站配置和原仓库的归档工具未随本目录提供。手册中的相对路径以本目录为起点。发行包的摘要见[发行清单](docs/release.json)。

第三方资产与组件分别适用[原有许可及署名](licenses/CREDITS.md)。[角色模型与立绘](licenses/CAST.md)、[合成配音](licenses/CINEMA-VOICE.md)和[场景陈设](licenses/DECOR.md)各有来源说明。项目原创内容保留原有权利，本目录不为剧本、译文、录音或美术资源另授公共许可。
