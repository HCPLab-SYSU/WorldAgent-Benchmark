# 《乌木庄园》原生验收

## 从实际主菜单开始

在临时用户目录内按顺序复验。中文和英文各看一遍章节索引与剧透确认。开启节省纹理内存后，先到大厅，再到外景，最后进入二楼。核对天空、窗景、两座落地钟、演员和游戏返回位置。以 `ENTRY RESULT PASS` 和无脚本错误为准。

```powershell
$qa = Join-Path $env:TEMP ("EbonyAcceptance-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $qa | Out-Null
. .\checks\cinema\runner.ps1
$PSDefaultParameterValues['Invoke-EbonyScene:TempRoot'] = $qa
Invoke-EbonyScene checks/cinema/entrance/launch.gd Live -Size 1280x720
Invoke-EbonyScene checks/cinema/entrance/stills.gd Live -Size 1280x720 -UserFlags '--full-stage','--compact-check'
Invoke-EbonyScene checks/cinema/entrance/stills.gd Live -Language en -Size 1600x900
Invoke-EbonyScene checks/cinema/entrance/streaming.gd CPU -UserFlags '--story'
Invoke-EbonyScene checks/cinema/atlas/stills.gd Frames -Size 1600x900
Invoke-EbonyScene checks/detective/title_session.gd Live -Size 1280x720 -Settings @{EBONY_PYTHON=(Get-Command python).Source}
Invoke-EbonyScene checks/detective/performance.gd Live -Size 1600x900 -UserFlags '--detective' -Settings @{EBONY_PYTHON=(Get-Command python).Source}
```

用户目录隔离依赖 `APPDATA`、`LOCALAPPDATA` 与 `EBONY_WORK`。使用未导入的原始工程副本或配套的 `-Pack`，避免导入缓存产生多余的原图警告。不要将带开发参数的窗口置于玩家桌面。

## 衣片、运动与镜头

```powershell
Invoke-EbonyScene checks/company/garment_clearance.gd CPU -UserFlags 'detective','pianist','dense','strict'
foreach ($test in 'company/collar','hero/grounding','face/dialogue','walk/carry','explore/crossings',
    'cinema/estate_walk/check','detective/navigation/verify','detective/collision','detective/stage/clearance',
    'detective/stage/paths','detective/stage/continuity','detective/stage/grip','detective/stage/dial',
    'detective/stage/sightlines','detective/stage/review') {
    Invoke-EbonyScene "checks/$test.gd" CPU
}
Invoke-EbonyScene checks/detective/stage/review.gd Live -Size 1600x900
```

服装检查使用游戏最终的蒙皮姿态，分开计算箱体与衣摆、鞋与裙身外层、鞋与内衬的穿越。人物胶囊、箱体代理和包围盒负责实时避障，不能替代网格检查。取景样本与检查日志留在仓库外。

3.1.1 侦探篇见[长篇流程](detective/flow/README.md)、[快案流程](detective/short/README.md)、[三维物证](detective/artifact/README.md)、[场景](detective/scenery/README.md)、[音频](detective/sound/README.md)和[跨模式检查](detective/legacy/check.py)。下方说明主要用于原有的《雪夜回响》。

从游戏项目目录打开 PowerShell，按[制作说明](../docs/production.md)准备随仓库分发的成品资产，将 `$env:GODOT` 指向 Godot 4.5.1 控制台程序。以下示例共用一个仓库外的目录。出图和动作复核需要支持 Vulkan 的设备。

```powershell
$qa = Join-Path $env:TEMP ("EbonyManorChecks-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $qa | Out-Null
```

## 三种观看方式

| 入口 | 首选检查 | 实机复核 |
| --- | --- | --- |
| 剧情放映 `--story` | [feature](cinema/feature.gd) 检查自动、逐句、跳章、手记、立绘、配音和续看 | 同场交谈换人时背景稳定、说话人亮起。按 `P` 等到句尾，字幕保留，空格继续，再按 `P` 恢复自动 |
| 全知放映 `--film` | [film](film.gd) 检查原案镜头顺序、正放、停留和倒放 | 暂停后按 `C` 转自由观察，原案时间应保持 |
| 自由观察 `--observe` | [journey](journey.gd) 检查地图、跟随、时间轴、书签及重新启动 | 按 `K` 选片段重演，退出后核对时间、构图和剧情续看进度 |

**剧情放映共 32 分 52.7 秒。** 八章含 420 段演出和 40 个独立空镜。先跑源码快测，打包后指定新 PCK 复验。脚本会清除隔离用户目录，需留记录时另存控制台输出。

```powershell
.\checks\cinema\feature\run.ps1 -Engine $env:GODOT -TempRoot $qa
.\checks\locale\session\run.ps1 -Engine $env:GODOT -TempRoot $qa
.\checks\cinema\feature\run.ps1 -Engine $env:GODOT -Pack .\dist\EbonyManor.pck -Full -TempRoot $qa
.\checks\locale\session\run.ps1 -Engine $env:GODOT -Pack .\dist\EbonyManor.pck -TempRoot $qa
```

- `-Full` 以 30 Hz 模拟整片。核对 `EBONY_FEATURE PASS`、`failures=0`、`played_frames=59181` 和 `space_frames=5181`。绘制帧率另用下方实机测试量取。
- [双语会话](locale/session/check.gd) 应有 `EBONY_SESSION PASS` 的 `cold`、`resume`、`invalid` 三条记录。实机用 `F6` 切界面和字幕，`F7` 切换跟随界面、中文或英文配音。检查四种语言组合，切换时保留片位、暂停和逐句等待状态。

## 剧情专项

先在游戏项目目录用 PowerShell 7 加载[检查函数](cinema/runner.ps1)。每次创建单独的 `EBONY_WORK`、`User` 和 `Local`，父进程的存档位置不变。函数返回结果目录，`player.log` 保留完整输出。默认用 `CPU` 无窗口检查，`Live` 运行正常游戏循环，`Frames` 只在脚本要求时绘制。图形检查按顺序执行。

```powershell
. .\checks\cinema\runner.ps1
$PSDefaultParameterValues['Invoke-EbonyScene:TempRoot'] = $qa
```

在主菜单、强制从头和续看间切换时，用 [startup](cinema/startup/check.gd) 运行以下五个入口。它使用实际启动参数，检查从第六章空镜恢复、主菜单回车选择、剧终后重播、旧档及异常音画选项。`--new-profile` 只供这个检查脚本模拟首次启动。

```powershell
foreach ($option in 'menu','--new-profile','--story','--continue-story','--continue-story --new-profile') {
    $flags = @()
    if ($option -ne 'menu') { $flags = $option.Split(' ') }
    $result = Invoke-EbonyScene checks/cinema/startup/check.gd -UserFlags $flags
    Select-String -LiteralPath "$result/player.log" -Pattern 'EBONY_STARTUP PASS'
}
Invoke-EbonyScene checks/cinema/transitions/check.gd -UserFlags '--close-loading'
Invoke-EbonyScene checks/camera/controls.gd
```

要测解压后的发行程序，可传入同一目录下的 `-Engine .\dist\EbonyManor.exe -Pack .\dist\EbonyManor.pck`。图形检查的 `-Size 1600x900` 与默认的 `2560x1440` 均以实际窗口像素为准。[窗口检查](cinema/window.gd)在加载场景之前设置离屏窗口并确认尺寸。仅凭启动参数无法排除 Windows 恢复工程全屏设置的情况。持续录制可用 `-TimeoutSeconds` 调整单次检查的上限，默认两小时。

### 设置、显示与画质

运行 [settings/check.gd](settings/check.gd) 验证旧偏好、非法值、超时回退、未确认退出时的持久化、鼠标拖动、按键、字幕、手记、档案、后台暂停和视角。用 [settings/stills.gd](settings/stills.gd) 拍双语设置页、预览确认框与放大字幕。两项都需要前面创建的独立临时目录。

```powershell
Invoke-EbonyScene checks/settings/check.gd -Pack .\dist\EbonyManor.pck
Invoke-EbonyScene checks/settings/stills.gd Frames -Size 1280x720 -Pack .\dist\EbonyManor.pck
Invoke-EbonyScene checks/settings/stills.gd Frames -Size 1600x1000 -Pack .\dist\EbonyManor.pck
```

无窗口脚本只验证模式状态机，离屏拍摄也会跳过系统显示切换。另在隔离的 Windows 桌面上用独立用户目录、静音驱动启动原生程序。检查 `F11` 与 `Alt + Enter`，两种全屏，跨屏与取消，手调窗口后切换、最大化与重开。预览时分别按 `Esc`、等 12 秒、按 `Enter` 和关窗重启。最后用 `-- --windowed` 核对能在主屏恢复可见窗口。启动参数、显示器刷新率和显卡负载都可能限制帧率。

### 复测切镜和换装

[局部帧时间检查](cinema/hitches/live.gd)用相同的 30 Hz 时间步进重放演出段 55、304、329 附近的三个片段。每段 260 帧，重复五遍。第 3 和第 5 遍在目标帧额外保存一次，单独计时。每种语言应得到 `CLIP_RUN count=3900 failures=0`。用 `detail.json` 第 3 列的绝对帧号对齐前后两次取样。帧间隔、第 7 列的主循环耗时和第 8 列的额外保存耗时分别统计。第 47,256 帧从空镜切回管家和女仆，重点看这一帧及前后约一秒。

```powershell
Invoke-EbonyScene checks/cinema/carry/check.gd -Pack .\dist\EbonyManor.pck
foreach ($language in 'zh','en') {
    Invoke-EbonyScene checks/cinema/hitches/live.gd Live -Language $language -Engine .\dist\EbonyManor.exe -Pack .\dist\EbonyManor.pck
}
```

局部测试按帧号做对照，完整放映验收仍使用 [live.gd](cinema/live.gd) 从头到尾正常播放。即使局部复测没有长帧，也须保留整片记录的异常。

### CPU 无窗口检查

重剪后优先检查以下项目。函数返回各自的输出目录，详情见目录中的 `player.log`。

```powershell
foreach ($test in 'cinema/opening/check','cinema/opening_keys/check','cinema/views/check',
    'cinema/daylight/check','cinema/mix/check','locale/film/check','locale/inserts/check',
    'cinema/notes/verify','locale/journal/check','cinema/overlay_input/check','cinema/preparation/check') {
    Invoke-EbonyScene "checks/$test.gd"
}
```

- **开场与光影**　前七个空镜占 960 帧，随后 240 帧拍琴键。检查[空镜与七天的光](../docs/screenplay/weather.md)中的晨昏变化、停电后的窗光、雪停回亮和片尾门灯。第四、五、六章选章应从章名前的空镜进入。
- **字幕与手记**　核对 1600×900 和 2560×1440 下的双语对白、纸面译文和 71 条手记。按 `J` 查引文，倒回后收起后续条目。空镜期间片位应前进，已知证词保持不变。

需要扩大检查范围时，运行其余专项。[lifetime](cinema/lifetime/check.gd) 循环八轮进出剧情、拖动进度、逐句、恢复观察和四段重演。检查 `EBONY_LIFETIME PASS`，留意相机、骨骼、音频总线和节点计数是否复原。

```powershell
$life = Invoke-EbonyScene checks/cinema/lifetime/check.gd
Select-String -LiteralPath "$life/player.log" -Pattern 'EBONY_LIFETIME'
$tests = Get-ChildItem -Path 'checks/cinema/*/check.gd' -File |
    Where-Object { $_.Directory.Name -notin 'lifetime','opening','opening_keys','views','daylight','mix','overlay_input','preparation' }
foreach ($test in $tests) { Invoke-EbonyScene $test.FullName }
foreach ($file in 'checks/cinema/sets/blocking.gd',
         'tools/cinema/score/check.gd','tools/cinema/offline/listen.gd') {
    Invoke-EbonyScene $file
}
.\checks\cinema\acting\run.ps1 -Engine $env:GODOT -Output $qa
python -B checks/face/test_bind.py -v
python -B tools/cinema/score/check.py
python -B tools/cinema/score/visitor.py --check
python -B tools/cinema/score/room_tone.py --check
python -B checks/cinema/keys_audio/check.py
```

| 改动 | `checks/cinema` 下的专项目录 |
| --- | --- |
| 固定对谈、转折近景、进场和遮挡 | `conversation`、`beats`、`arrivals`、`block_sight`、`sets`、`views`、`lens`、`light` |
| 走位、手势、取放和姿态恢复 | `acting`、`motion`、`testimony`、`carry`、`hand_props`、`injury`、`reconstruction` |
| 现场演出 | `tea_call`、`discovery`、`retirement`、`blackout`、`winter_trail`、`visitor`、`chase`、`dinner`、`dynamo`、`mantel`、`reading`、`piano_memory` |
| 证物和手记 | `evidence`、`cup_test`、`invitation`、`paper_cut`、`sleeve`、`register`、`notes`、`links` |
| 混音与动作起音 | `mix`、`footfalls`、`keys_audio`、`props_audio`。离线母带差分见[制作说明](../docs/production.md) |

### NVIDIA 实机放映和取景

用同一张 NVIDIA 卡串行检查，核对 `player.log` 的 Vulkan 设备名，多卡时传 `-Gpu` 指定序号。以下命令使用隐藏窗口和 Dummy 音频驱动。[live.gd](cinema/live.gd) 使用正常游戏循环，默认播到片尾。先用 `EBONY_SECONDS` 跑 90 秒，覆盖连续空镜、琴键、首句和再次切入空镜，再用新 PCK 跑全程。

```powershell
$quick = Invoke-EbonyScene checks/cinema/live.gd Live @{EBONY_SECONDS='90'}
Select-String -LiteralPath "$quick/player.log" -Pattern 'EBONY_LIVE'
$warm = Invoke-EbonyScene checks/cinema/first_use.gd Live -Engine .\dist\EbonyManor.exe -Pack .\dist\EbonyManor.pck
Select-String -LiteralPath "$warm/player.log" -Pattern 'EBONY_FIRST_USE'
$live = Invoke-EbonyScene checks/cinema/live.gd Live -Pack .\dist\EbonyManor.pck
Select-String -LiteralPath "$live/player.log" -Pattern 'EBONY_LIVE'
$shots = Invoke-EbonyScene checks/cinema/stills.gd Frames @{
    EBONY_SAMPLE='menu,track,lantern,lacquer,shot0,01_040,01_041+0.8,landing,east_sun,east_night,release,manual,controls,chapters,notes'
    EBONY_INTERACTIVE='1'
}
$props = Invoke-EbonyScene checks/cinema/evidence/shots.gd Frames
$roles = 'detective,pianist,butler,writer,merchant,cook,nurse,doctor,hunter,maid,gardener,old_lady,host'
.\checks\face\run.ps1 -Engine $env:GODOT -Output "$qa/face" -Roles $roles
```

- **首次取景**　[快速取景](cinema/first_use.gd)依次定位到 460 段的段首、动作和后段，在真实窗口中绘制 1,380 帧。查看 `focus_ms` 中第 52、253、254 段的最长帧，以及 `over_120ms` 中的其他长帧。每次比较都要用独立的缓存目录。该检查主动跳转，不播放声音，不能代替正常放映。
- **整片压测**　核对正片的 `EBONY_LIVE PASS` 及 `seconds=1972.7`、`chapters=8`、`cuts=420`、`spaces=40`、`voice=327`。日志中空镜的 `shot=-1` 属正常现象。单次间隔超过 120 毫秒时，`LIVE hitch` 会记录前 32 次对应的镜号与片时。记录 `device`、`wall`、`fps`、`p95_ms`、`p99_ms` 和 `over_120ms`。短测也可能显示 PASS，须核对时长。另看 `ui_lang`、`voice_lang` 和 `max_voice_frame_lag_ms`。最后一项是从应发声片时到游戏首次报告正确音频流处于播放中的帧间隔，不能用于判断声卡延迟。正常游戏中另试听两种配音、琴声和跳转衔接。
- **取景**　[stills.gd](cinema/stills.gd) 接受秒数、空镜名、演出序号（从 `shot0` 起）或台词编号。`01_041+0.8` 取该段的 80%。`EBONY_INTERACTIVE=1` 保留界面。正式取景清除 `EBONY_BLOCKING`，避免降采样。微距图在 `$props/evidence-shots`，全身、正侧近景与移动图在 `$qa/face`。

### 连续帧导出

[reel.gd](cinema/reel.gd) 需显式指定起止帧，范围为 `[0, 59181)`。下例导出前七个空镜和琴键，共 1,200 帧。声音另取同版母带。每帧额外等待默认 100 毫秒，可用 `EBONY_FRAME_DELAY` 调整。导出耗时不用来计算实机帧率。

设置 `EBONY_WRITERS='3'` 可让三条 CPU 线程分别压缩并写入 JPEG。支持 1 至 4，留空则同步写入。`-Language en` 会同时切换界面、译注、配音时序和口型。两种语言分别导出整段画面，保持同一套绝对帧号。若中途失败，先按文件名核对缺帧，部分线程可能已写到缺口之后。

```powershell
$reel = Invoke-EbonyScene checks/cinema/reel.gd Frames @{
    EBONY_IN='0'; EBONY_OUT_FRAME='1200'; EBONY_FRAME_DELAY='0'
}
Select-String -LiteralPath "$reel/player.log" -Pattern 'REEL DONE'
if ((Get-ChildItem -LiteralPath $reel -Filter '*.jpg').Count -ne 1200) { throw '导出帧数不符' }
```

录制时禁用主场景输入，保留对白、立绘和章卡，隐藏播放工具栏与逐句提示。输出沿用原片帧号 `000000.jpg` 至 `001199.jpg`，遇到已有文件即停止。合成示例见[制作说明](../docs/production.md)。

## Windows 发行包

先运行 `python -B checks/distribution/check.py dist/v3.1.1/EbonyManor-Native-v3.1.1-Win64.zip --bilingual` 核对启动脚本、文件摘要、双语声音和资源索引。完整解压到 dist，或者通过 `-Distribution` 指向已解压的 Windows 包。[windows.ps1](windows.ps1) 使用发行版的 PCK，从仓库加载检查脚本。每次创建独立的用户目录和日志，隐藏窗口并静音，输入只发到测试进程的 Godot 视口。默认使用 2560×1440 的 16∶9 视口。`journey`、`runtime`、`film` 加 `-LogicOnly` 可走 CPU 无窗口检查，不能与图形设备参数、限帧或 `-StillsOnly` 同用。

```powershell
.\checks\windows.ps1 -Output $qa -Check journey
.\checks\windows.ps1 -Output $qa -Check journey -LogicOnly
.\checks\windows.ps1 -Output $qa -Check runtime -LogicOnly
.\checks\windows.ps1 -Output $qa -Check journey -StillsOnly -TimeoutSeconds 3600
.\checks\windows.ps1 -Output $qa -Check roam
.\checks\windows.ps1 -Output $qa -Check film -RealTime -TimeoutSeconds 1800
.\checks\windows.ps1 -Output $qa -Check film -RealTime -LogicOnly -TimeoutSeconds 1800
.\checks\windows.ps1 -Output $qa -Check runtime -Width 2560 -Height 1440
.\checks\windows.ps1 -Output $qa -Check runtime -StillsOnly -TimeoutSeconds 5400
.\checks\windows.ps1 -Output $qa -Check frame_times -Width 2560 -Height 1440 -Quality 1
.\checks\windows.ps1 -Output $qa -Check frame_times -Width 2560 -Height 1440 -Quality 3 -FrameLimit 90
```

- journey 通过菜单按钮、鼠标、按键、时间轴和镜头动作验证前后台切换、第一人称、两条交谈分支、检查时间恢复、所有角色与记录事件，并从游戏菜单正常退出。用同一个隔离档案启动第二个进程，检查观看位置、书签和垂直同步设置。`-StillsOnly` 仍然通过独立窗口向本地视口发送输入并重启续看，仅在五个检查点绘制画面。
- roam 在无图形窗口的发行进程内运行[多方向步行检查](roam.gd)。固定种子 141219，从主梯、转角、桥面及桥下反复换向，验证踏步高差、脱困、门洞斜穿、演员避让和原地重载。再以种子 120621 从 22 个地图落点出发，在开场、停电、风雪停止和终局分别换向，按途中抽取的案件时刻检查脱困与续看。写入的存档仅位于本次检查的隔离目录。输入与状态检查不能代替渲染画面的复核。
- film 连续播放剪辑，核对顺序、状态切换、终局停留，然后从结尾倒放到原点。默认以 4 倍速检查，`-RealTime` 改为正常放映速度。反向复查始终用 16 倍速。`-LogicOnly` 在无窗口发行进程中用 1/60 秒的固定步长检查相同的游戏逻辑，结果中的 `mode` 为 `simulation`。此时 `-RealTime` 表示按原速推进世界时钟，实际用时与播放时长无关，计数为模拟步数。
- runtime 以 [album.json](album.json) 或 `-Shots` 指定的列表捕获实机帧。每项依次为文件名、动作字符串数组和可选的等待帧数。`arrive` 会等到指定会客室目标进入交互状态。`-StillsOnly` 按 1/30 秒推进游戏，加载和等待时跳过绘制，只在取景点调用 `RenderingServer.force_draw`。光照历史和粒子与逐帧绘制可能存在差异，不能据此测帧率或确认运动连续性。
- frame_times 读取实际渲染帧边界，按场景预热后记录中位数、95 分位、最长帧、可见绘制次数、三角形数和引擎显存估计。结果中的 `vsync` 记录生效的同步模式，3 为快速，1 为标准，0 为关闭。画质编号 0、1、2、3 分别对应轻量、精细、典藏、均衡。活动场景保持唤醒，另测静止节能与设置页。GPU 单帧中位耗时、实测帧率与 P95 帧间隔分别记录。需要在其他负载稳定时单独运行。
- tour 使用 Godot 自身的 Movie Maker 以固定时间步长输出 AVI，记录同一游戏的操作和内部混音。配套 cue 行记录各片段首帧。巡览从主菜单进入步行游览，逐帧给出移动方向，穿过前厅和主梯，在二层会客室核对实际落点与眼高。视频输出速度不可用作实时帧率。

## 控制采集负载

`-GpuIndex` 选择 Godot 列出的 NVIDIA 设备，序号随机器和驱动而变。图形验收启动后在 `player.log` 中确认设备名。单帧模式仍会使用图形设备。

在 `journey`、`runtime` 和 `tour` 中，`-RenderRate 2` 把实际绘制频率降至每秒最多约两帧。模拟和录制仍以每秒 30 帧推进，耗时长的镜头会进一步放慢采集。它与 `-StillsOnly` 互斥。可用 `-TimeoutSeconds` 延长等待时间。其他窗口检查使用 Godot 的实时帧率上限，帧时间测试拒绝额外限速。

`-StopAtGpuPercent 32` 使用 Windows 图形引擎计数器，将本次发行进程的采样时间和最高引擎占用率写入输出目录的 TSV。采样达到阈值、连续 20 秒找不到计数器或查询失败时停止该进程。采样存在间隔，不能限制瞬时峰值和其他进程。日志保留设备从快速或关闭同步回退到标准同步的通知，其他警告仍会中断验收。

## 导出人物、巡览和全知放映视频

这里的 `-Movie film` 录制全知放映。剧情放映的双语母带和封装见[制作说明](../docs/production.md)。

准备带有 libx264 的 FFmpeg 及 ffprobe，确保命令行可以找到它们。每次录制都需要容纳原片和成片的可用磁盘空间。脚本根据同一份日志中的帧号裁掉启动画面、裁齐音轨、写入章节、调整峰值和片尾淡出。默认写入 `dist/preview`，不覆盖已有成片。需要重录时可给转码脚本加 `-Destination` 选择其他目录。

```powershell
foreach ($movie in 'cast', 'tour', 'film') {
    $take = .\checks\windows.ps1 -Output $qa -Check tour -Movie $movie | Select-Object -Last 1
    .\tools\build\preview.ps1 -Recording $take -Movie $movie
}
```

`-Movie cast` 录制 20 章人物动作，包括提箱转身、两段交谈、全员跟随与大厅相遇。`-Movie tour` 录制 15 章巡览，`-Movie film` 录制全案与终幕，包含结局。视频章节用于跳转，独立于案件的纪事页。只检查走到二层的过程可用 `-Movie sample`。需要无损画面序列时，给录制命令加 `-Sequence`，另行处理 PNG 和 WAV。转码脚本接受上述三种完整 AVI，按视频帧号校准 48 kHz 游戏混音，输出后核对帧数、分辨率、音轨和章节数。

## 行走、投影和动作

```powershell
$Python = (Get-Command python.exe).Source
.\checks\timeline\run.ps1 -Godot $env:GODOT -Output "$qa/timeline"
.\checks\walk\run.ps1 -Engine $env:GODOT -Output "$qa/walk" -Fine
.\checks\hero\run.ps1 -Engine $env:GODOT -Output "$qa/hero"
.\checks\company\run.ps1 -Engine $env:GODOT -Output "$qa/company" -Python $Python
.\checks\acting\run.ps1 -Engine $env:GODOT -Output "$qa/acting"
.\checks\reading\run.ps1 -Godot $env:GODOT
.\checks\trails\run.ps1 -Godot $env:GODOT
& $Python -B tools/explore/bake.py --godot $env:GODOT --verify
. .\tools\build\diagnostics.ps1
foreach ($test in 'camera/check', 'camera/director', 'chronicle/check', 'salon/check',
    'look/check', 'look/ensemble', 'scenery/hall', 'audio/check', 'audio/roam', 'audio/salon') {
    $log = Join-Path $qa ($test.Replace('/', '-') + '.log')
    & $env:GODOT --headless --audio-driver Dummy --path game --log-file $log --script "../checks/$test.gd"
    $exitCode = $LASTEXITCODE
    $raw = Get-Content -LiteralPath $log -Raw -Encoding utf8
    if ($exitCode -or !$raw -or (Test-EbonyPlaybackIssue $raw)) { throw $test }
}
```

时间轴检查读取发行版观察数据。案例源包与外部录制之间的对应关系另由 [project.py](../tools/replay/project.py) 核验。全馆步行验证会重新采集固定表面并复核门洞双向通行。局部行走测试核对会客室可站点、自动寻路、转身和滑动。镜头与纪事检查会核对放映采样、跳转恢复及尚未发生的事件是否提前显示。骨骼检查使用真实绑定模型，额外传 `-Render` 生成图像。声音检查覆盖内部总线、采样、倒放、静音、脚步和电源变化。

## 遮挡

先运行 [路线检查](routes/README.md)，将包含 audit.json 的输出目录记为 $RouteOutput，再执行下面的命令。

```powershell
.\checks\windows.ps1 -Output $qa -Check sightlines -Width 2560 -Height 1440 -Routes $RouteOutput
.\checks\windows.ps1 -Output $qa -Check sightlines -Dense -Width 2560 -Height 1440 -Routes $RouteOutput -TimeoutSeconds 1800
```

检查器在独立进程内临时为目标角色统一着色，将两张 2K 画面分别缩小至 192×108，对比同一姿态在全场景和单独渲染时的中央轮廓。记录包括穿门点、每位角色不同方向路段上的采样点，以及放映中的跟随镜头。对可以正常跟随的人物，逐点检查常规镜头与半身近景。每个全知跟拍镜头默认取 16 个时刻，对 13 处人物交错的跟拍镜头各另取 64 个时刻。`-Dense` 将这 64 个额外时刻扩展到全部全知跟拍镜头，保留原采样点。孤立轮廓不足 35 个测量像素或可见比例低于 65% 时保存复查图。该方法用于发现较大的遮挡，不能排除所有局部衣物穿插或手动旋转后的遮挡。
