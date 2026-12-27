# 《乌木庄园》制作与打包

## 日常开发

本目录的主程序和案件内核共用版本 3.1.1。此构建的体积与 SHA-256 见[发行清单](release.json)。自行重建时，打包时间与编译工具可能导致字节摘要不同。

正常游戏从 `game/main/entrance.tscn` 进入。直接查阅图谱可用 `-- --gallery --lang=zh`。运行时使用 GLB 自带的材质与纹理，发行包不需要编辑器提取的同名附属纹理。发行脚本从 `game/project.godot` 读取项目版本。传入 `-Archive` 默认生成 `EbonyManor-Native-v3.1.1-Win64.zip` 和同名 `.sha256`，并自动进行双语归档检查。另做内部构建时可传 `-BuildLabel`。构建脚本不创建 Git 标签或 GitHub Release。

运行时采用 Godot 4.5.1 标准版与 GDScript。Windows x64、Vulkan Forward+ 是本次实际使用的平台。源码带有成品网格、已处理材质和录制后的观察数据，日常改镜头、界面或对白无需重新建模。模型和录音随源码提供。上游数据和成品输出保持分开。

从游戏项目目录打开 PowerShell。将 `$env:GODOT` 指向 [Godot 4.5.1](https://godotengine.org/download/archive/4.5.1-stable/) 控制台程序，`$env:GODOT_TEMPLATE` 指向同版本的 `windows_release_x86_64.exe`。下例启动英文界面、中文配音的剧情。退出后执行打包命令。

```powershell
python -m pip install PyInstaller==6.17.0 Pillow==10.4.0
& $env:GODOT --path .\game -- --story --lang=en --voice=zh
.\tools\build\release.ps1 -Engine $env:GODOT -Template $env:GODOT_TEMPLATE -Destination .\dist\v3.1.1 -Archive
```

保留分隔符 `--`。`--story` 从头开始，`--continue-story` 优先续看。入口也可选 `--film`、`--observe`、`--wander` 或 `--salon`。界面参数 `--lang` 和剧情配音参数 `--voice` 各自接受 `zh` 或 `en`，省略时沿用偏好。剧情里按 `F6` 换文字，按 `F7` 轮换跟随界面、中文和英文配音，`V` 与 `C` 分别开关配音和字幕。各入口的[验收命令](../checks/README.md)独立，改剧情时保留原案投影和全知剪辑。

[发布脚本](../tools/build/release.ps1) 以配套模板的本地副本作为可执行程序。PCKPacker 使用隔离的用户目录，按原始资源路径写包，剔除编辑器缓存、试验脚本和未绑定的服装原料。[图标](../tools/build/stamp.ps1)与[应用版本](../tools/build/version_info.py)只写入输出目录的模板副本。内核版本来自 [version.txt](../runtime/version.txt)，打包会拒绝版本不一致的内核或指南。使用全新的空输出目录，默认为 dist。用 `-Destination` 指定新目录可保留上次构建。英文快捷方式为 `Start Investigation.cmd`、`Play Story.cmd` 和 `Windowed.cmd`，英文操作说明见 `Start Here.txt`。中文快捷方式指定中文界面和配音。ZIP 包包含程序、数据包、[剧情启动脚本](../tools/build/播放剧情.cmd)、[主屏窗口启动脚本](../tools/build/窗口启动.cmd)、启动说明、侦探入口、运行内核、文件校验清单和许可目录。正式打包前请关闭正在使用同一路径的游戏实例。

## 侦探篇

下面是带独立校验命令的构建示例。若已执行上面的示例，请仅执行校验，或换用新的空目录。

Windows 构建建议使用 CPython 3.12 x64。用 `-Python` 指定构建解释器，或在 PATH 中提供 python。源工程的侦探篇可通过环境变量 `EBONY_PYTHON` 选用 Python 3.11+。游戏由一个 Godot 工程和随包生成的 ManorKernel.exe 组成，直接运行成品无需安装开发环境。

~~~powershell
& $env:GODOT --path .\game -- --detective
.\tools\build\release.ps1 -Engine $env:GODOT -Template $env:GODOT_TEMPLATE -Destination .\dist\v3.1.1 -Archive
python -B -X utf8 checks/distribution/check.py .\dist\v3.1.1\EbonyManor-Native-v3.1.1-Win64.zip --bilingual
~~~

ZIP 解压后选用其 EbonyManor-Native 子目录作为验收入口。参考 [长篇 UI](../checks/detective/flow/README.md)、[快案 UI](../checks/detective/short/README.md)、[内核](../runtime/README.md) 与 [原模式回归](../checks/detective/legacy/check.py)。运行目录、截图、私有答案夹具的输出和本机存档不入包。Godot 仅加载打包脚本白名单内的资源。

## 剧情放映

导演版两种配音共用八章、59,181 帧的剪辑，30 fps 下自动播放 **32 分 52.7 秒**。其中 420 个演出段保留原场记号，40 个独立环境镜头占 172.7 秒。逐句等待不占片长。台词与录音数量以装配输出为准。改动现有成品前，在工作树外备份受影响的文件。

### 改对白和节奏

编辑 [01.txt 至 08.txt](../tools/cinema/script) 和同章的[英文台词](../game/locale/en/lines)。角色代码、机位、配乐与拟音取值见 [assemble.py](../tools/cinema/production/assemble.py)。下表摘自开场。

| 剧本行 | 含义 |
| --- | --- |
| `# 门里的声音 \| 第一天 · 清晨` | 每个文件一章，竖线右侧为显示文字 |
| `@ piano DPW 0 snow \| 第一天　清晨　大厅` | 布景、按站位排列的演员、案件累计小时、配乐及题字 |
| `D>P talk think lean id:01_040 \| 第二遍了。还是低了半个音。` | 发言人、听者、机位、情绪、动作、台词号及字幕 |
| `-2.3 prop:tea glass` | 无对白特写，末项是拟音。数字给出初始秒数，固定时长以配时表为准 |
| `-5.8 view:snow opening` | 艾琳改口后才出现的片名雪景。第一章从雪路开始，章首和片名分开定位 |

- 每句显式填写唯一的 `id:章号_编号`。移动已有台词时保留编号，同章英文 JSON 的键顺序须与剧本一致。新增或跨章改号后同步[读音](../tools/cinema/speech/readings.json)、[立绘反应](../game/cinema/titles/reactions.gd)、[手记](../game/cinema/notes/entries.gd)和相关检查。界面、题字和手记词表在 [locale/en](../game/locale/en)。
- 现场对话的双方都须在场次名单内，入画用 `enter`。动作后加 `vo` 表示画外音，`record` 表示录音回放。同一人物的同文回放共用首条 `voice`。薇拉用 `V` 加 `vo`，只录声音。她不进现场演员表、立绘和站位表。
- [rhythm.py](../tools/cinema/production/rhythm.py) 的 `SCENES` 依次给出场次键、插入环境镜头前的首帧和首段数组下标。增删演出段时，同步核对下标、固定时长 `HOLDS`、停顿 `PAUSE`、下限 `MINIMUM` 及环境镜头的接入点。每场按两语中较长的一轨配时，余帧分给动作与停顿。缺帧时先定位报错的台词或场次，再调整本场或重录。

### 编排环境镜头与日光

1. 对照[拍摄表](screenplay/weather.md)，编辑 [weather.py](../tools/cinema/production/weather.py) 中的 `SHOTS`。每项依次为接入点、唯一镜头名、帧长、起始钟点和结束钟点。接入点是紧随其后的演出场记号，从零起算。相同接入点按表内顺序播放。独立空镜进入 `spaces`，保留剧本内的 `view:`、`prop:` 和原有演出编号。
2. 在[外景](../game/cinema/views/grounds.gd)、[首章室内](../game/cinema/views/foyer.gd)或[其他房间](../game/cinema/views/rooms.gd)登记同名轨迹。按[取景代码](../game/cinema/views.gd)填写地点、相机起止位置、焦点起止位置、垂直视角及横向偏移。昼夜对景保持相同轴线和焦距，避开在场人物应站的位置和未揭示的物件。
3. 用 `dawn` 和 `dusk` 复核[日光](../game/cinema/views/daylight.gd)与[钟面](../game/cinema/episodes/screen_clock.gd)。两值按日内秒数存储，结束值较小表示跨午夜。另查 `world_time` 的案件日期、供电与风雪。昨晚和前一日的镜头须核对日期回退。第三天停电后的厨房仍有窗光，第七天雪停后门灯仍暗。空镜的风、炉火、蒸汽和安静室内底声由 `weather.py` 选取。
4. 选章按 `chapters[].start` 的秒数进入本章第一幅画面。场首 `scenes[].start` 是本场首个演出段的绝对帧。[重演](../game/cinema/replay_links.gd)只接受连续演出段。改场次键、地点或插入空镜时复核重演区间，尤其是越门后的门灯回望，正片保留该镜，重演止于脚印。

### 录制并装配双语版

按[中文环境](../tools/cinema/speech/README.md)在仓库外准备 `$work`、Python 3.12 解释器 `$py` 和模型。[英文制作](../tools/cinema/speech/english/README.md)共用这套环境。另备带 libvorbis 的 FFmpeg。先导出中文清单，再按章录音，英文脚本直接解析剧本和译稿。

```powershell
$model = Join-Path $work 'kokoro-multi-lang-v1_1'
& $py -B tools/cinema/production/assemble.py --dialogues "$work/lines"
if ($LASTEXITCODE) { throw '剧本解析失败' }
foreach ($n in 1..8) {
    $ch = '{0:00}' -f $n
    & $py -B tools/cinema/speech/render.py "$work/lines/dialogue$ch.json" "$work/wav/$ch" --model $model --jobs 4 --threads 1
    if ($LASTEXITCODE) { throw "中文配音失败 $ch" }
}
& $py -B tools/cinema/speech/english/render_en.py "$work/wav-en" --model $model --jobs 5
if ($LASTEXITCODE) { throw '英文配音失败' }
& $py -B tools/cinema/production/assemble.py --wav "$work/wav" --english "$work/wav-en"
if ($LASTEXITCODE) { throw '请核对两套录音、译稿和场内余帧' }
```

两套 WAV 均为 24 kHz、单声道、16 位 PCM，按章保留 `.speech.json` 以便续做。先录 `01_001`，再从同语种母带截取跳针重复的半句话 `04_026`。换词或变速后，分别复听艾琳改口和蓝鲸失言，按起音调整 [caption.gd](../game/cinema/titles/caption.gd) 中的两列相对帧。绝对帧等于 `start + lead + 相对帧`，每帧对应干声 800 个采样点。

最后一步写入 `game/cinema/voice` 和其 `en` 子目录的 OGG、[cut.json](../game/cinema/cut.json)、[英文口型](../game/locale/en/mouth.json)及下文的两张声音帧表。中文口型保存在剪辑段内。装配先完成演出配时，再插入环境镜头，最后按新的绝对帧定位配乐和道具音。

仅调整空镜时长、停顿或声音落点且两套录音不变时，可复用原录音目录跳过转码。下面的命令仍会写剪辑表、口型和声音帧表。改动后从源码检查完整性，另按[实机检查](../checks/README.md)准备 `Invoke-EbonyScene`，核对日光。打包后再用新 PCK 逐帧检查。

```powershell
& $py -B tools/cinema/production/assemble.py --wav "$work/wav" --english "$work/wav-en" --timing-only
if ($LASTEXITCODE) { throw '重新配时失败' }
.\checks\cinema\feature\run.ps1 -Engine $env:GODOT
Invoke-EbonyScene checks/cinema/daylight/check.gd
.\tools\build\release.ps1 -Engine $env:GODOT -Template $env:GODOT_TEMPLATE -Destination .\dist\v3.1.1 -Archive
.\checks\cinema\feature\run.ps1 -Engine $env:GODOT -Pack .\dist\v3.1.1\EbonyManor.pck -Full
```

[日光检查](../checks/cinema/daylight/check.gd)覆盖晨昏、午夜、停电、雪停和摄影台光色。另在 2560×1440 实机画面查看各空镜首、中、尾和相邻切点，复核中英文字幕、遮挡和光线连续性。

### 机位、动作和道具

[摄影](../game/cinema/photography.gd)按 [布景](../game/cinema/sets.gd) 和[构图](../game/cinema/blocking/framing.gd)固定同场对谈机位。[走位](../game/cinema/blocking/business.gd)按片时取样。入场、转折与证词反应分别见 [arrivals](../game/cinema/blocking/arrivals.gd)、[beats](../game/cinema/blocking/beats.gd)、[testimony](../game/cinema/blocking/testimony.gd)。改镜头顺序后按以下路线复核。

| 画面 | 代码入口和复核要点 |
| --- | --- |
| 进门与开场 | 从雪路、林道、门灯、烟囱、门前、彩窗到琴漆，七镜共 32 秒。先听风，等艾琳触键再听错音。琴前与回忆用相同钟点，空镜收起上一句字幕、题字与纸面译注 |
| 晚宴与回忆 | [开场走位](../game/cinema/blocking/opening.gd)与[琴前演奏](../game/cinema/episodes/piano_memory.gd)共同安排艾琳触键、望门、罗伊入画和科尔借火。对照两次借火的手位、晚宴翻杯和门外杯声，核对[银幕钟面](../game/cinema/episodes/screen_clock.gd)与 [Player.ui](../game/cinema/player.gd) 的题字。前夜椅背特写保留宴席布置 |
| 人物与持物 | 在[专场](../game/cinema/episodes.gd)查 `select`、`perform`，在摄影的 `expose` 查摆姿后的动作。核对露西离席与照护、马丁递唱片套与检查提箱、[递毛巾时科尔护住外套口袋](../game/cinema/episodes/overcoat.gd)、罗伊手中的封套。对照[持物状态](../game/cinema/blocking/carry.gd)检查现场和立绘 |
| 微距与纸面 | 普通 `prop:` 同步 [MARKS](../game/cinema/evidence.gd)、剪辑工具的 `DETAILS` 与剧本。动作特写由 `Photography.detail` 选择，核对火柴、翻杯、护封、夹层、剪纸及署名。[纸鲸](../game/cinema/evidence/whale.gd)同时决定缺口、剪尖和纸屑。改取景后重查[英文译注](../game/cinema/titles/translation.gd)出现时刻和指向 |
| 逃离与署名 | [逃离](../game/cinema/episodes/chase.gd)只跟科尔和一串脚印。哈特留在厅里，罗伊的回述来自画外。回到大厅后，对照[交稿](../game/cinema/episodes/handover.gd)和[署名特写](../game/cinema/episodes/byline.gd)检查艾琳松手、罗伊举稿的先后，确认下栏署名没有提前露出。切出后检查原手套、袖口和手包 |

每处先从上一个镜头顺播，再直接跳入同一帧、倒回并切出，比较人物、衣物、手持物、琴键、钟表与临时灯光。改编道具只参与演出，不能写回原案。

### 透明立绘和空手版

[摄影棚](../tools/cinema/portraits/shots.gd)从绑定模型拍摄 960×1440 透明 PNG，[表情](../tools/cinema/portraits/expression.gd)在构图后施加。[对话层](../game/cinema/titles/dialogue.gd)按听说反应和持物状态选择基础图、`warm` 或 `worried`。管家和女佣另有 `free` 空手版。没有对应表情时沿用该持物状态的基础图。

按现有目录的角色清单重拍。`$measure = $true` 只做 CPU 无窗口构图和表情检查，改为 `$false` 后按组串行用 NVIDIA 取景。`--` 后可单列角色，`free` 仅支持 `butler` 和 `maid`。同一轮只选一种表情，各组分目录避免重名覆盖。

```powershell
$measure = $true
$studio = (Resolve-Path tools/cinema/portraits/shots.gd).Path
$takes = Join-Path $env:TEMP ("EbonyPortraits-" + [guid]::NewGuid())
$oldWork = $env:EBONY_WORK
try {
    foreach ($group in '.','warm','worried','free','free/warm','free/worried') {
        $ids = @(Get-ChildItem -LiteralPath "game/cinema/portraits/$group" -File -Filter '*.png' |
            Select-Object -ExpandProperty BaseName)
        if (!$ids.Count) { throw "缺少角色清单 $group" }
        $env:EBONY_WORK = Join-Path $takes $group
        $flags = @('--path','game','--script',('"'+$studio+'"'),'--audio-driver','Dummy')
        if ($measure) { $flags += '--headless' }
        else { $flags += @('--disable-render-loop','--fixed-fps','30','--resolution','960x1440','--windowed','--position','-4200,-3000') }
        $flags += '--'
        if ($group -ne '.') { $flags += $group.Split('/') }
        $flags += $ids
        $job = Start-Process -FilePath $env:GODOT -ArgumentList $flags -WindowStyle Hidden -Wait -PassThru
        if ($job.ExitCode) { throw "立绘失败 $group" }
    }
} finally { $env:EBONY_WORK = $oldWork }
```

取景后检查 `$takes/<组>/portraits/<id>.png`，核对透明边缘、肩线、眼位、手与道具，备份后按组放回原目录。`.\tools\cinema\portraits\lineup.ps1` 用当前立绘与剪辑表的人名、身份重排 `dist/preview/portraits.png` 和 `docs/images/portraits.jpg`，会覆盖已有图片。档案肖像另用下方的实拍肖像工具。

### 剧情声音

要**调整声音的起止时刻**，编辑 [score_map.py](../tools/cinema/production/score_map.py) 后重新装配。它按场次键、台词号和相邻动作定位，生成 [arrangement.json](../game/cinema/mixing/arrangement.json) 和 [foley.json](../game/cinema/music/foley.json)。前者管配乐留白、回忆中的琴键和片尾风停，后者管动作拟音。直接手改这两份 JSON 会在下次装配时被覆盖。

开场配乐在 `call` 演出前 128 帧开始淡出，到触键段起点完全收住，直到片名出现再渐入。检查开场六次落键、走廊鞋跟、杯声和门后回答仍与画面同步。更改环境镜头后，用重排后的剪辑重新导出脚步、两套母带、章界和外挂字幕。

**重做声音素材**时，备份 `game/cinema/music` 与 `game/cinema/sound/motifs`，按需执行下列命令。使用 NumPy、SciPy、SoundFile 和 FFmpeg。涉及琴键、剪刀和门声的脚本会读取当前帧表，须先完成装配。

```powershell
python -B tools/cinema/score/render.py snow   # 单曲，省略曲名生成全套配乐和提示音
python -B tools/cinema/production/motifs.py   # 错音、火柴、杯声、敲门、衣袖、炉边与蒸汽等
python -B tools/cinema/score/foley.py         # 基础音效，如唱针和撞击
python -B tools/cinema/score/keys.py          # 记忆中的三次落键
python -B tools/cinema/offline/props.py       # 剪纸与门闩
python -B tools/cinema/score/visitor.py       # 来客叩门
python -B tools/cinema/score/room_tone.py     # 窗雪与炉火
```

最后两项加 `--check` 只验证已有成品。[实机混音](../game/cinema/mix.gd)和[离线混音](../tools/cinema/offline/mix.py)按同一剪辑取声。复听时区分开场错音与后段正音、杯声清脆与发闷的两次试验、隔门回答与留声机回放。隔门一段不应带针噪，配乐留白时保留现场拟音。

### 含脚步的独立声轨

制作视频时准备 Python 3.13、NumPy、SciPy、SoundFile、FFmpeg 和 ffprobe。先用 [steps.gd](../tools/cinema/offline/steps.gd) 在独立目录逐帧采集落脚、变调和增益。中英文对白的结束时间不同，脚步为对白让出的音量也有区别。`--` 后传入一个尚不存在的 JSON 绝对路径，分别用 `--voice=zh` 和 `--voice=en` 采集。改配音、剪辑、走位、骨架或地面后重新导出。`mix.py` 会核对剪辑表摘要与配音语言，未标语言的旧脚步表按中文处理。省略 `--steps` 会得到无脚步版本。

```powershell
$mix = Join-Path $env:TEMP ("EbonyMix-" + [guid]::NewGuid())
$app,$local = $env:APPDATA,$env:LOCALAPPDATA
try {
    $env:APPDATA = (New-Item -ItemType Directory -Force "$mix/User").FullName
    $env:LOCALAPPDATA = (New-Item -ItemType Directory -Force "$mix/Local").FullName
    $stepScript = (Resolve-Path tools/cinema/offline/steps.gd).Path
    foreach ($lang in 'zh','en') {
        & $env:GODOT --headless --audio-driver Dummy --path game --script $stepScript -- "$mix/steps-$lang.json" "--voice=$lang"
        if ($LASTEXITCODE) { throw "脚步导出失败 $lang" }
    }
} finally { $env:APPDATA,$env:LOCALAPPDATA = $app,$local }
foreach ($lang in 'zh','en') {
    $master = "$mix/film-$lang.wav"
    python -B tools/cinema/offline/mix.py $master --lang $lang --steps "$mix/steps-$lang.json"
    if ($LASTEXITCODE) { throw "混音失败 $lang" }
    python -B tools/cinema/offline/check.py $master --lang $lang
    if ($LASTEXITCODE) { throw "对白落点检查失败 $lang" }
    python -B checks/cinema/keys_audio/check.py $master
    if ($LASTEXITCODE) { throw "琴音检查失败 $lang" }
    python -B checks/cinema/props_audio/waveforms.py $master
    if ($LASTEXITCODE) { throw "动作拟音检查失败 $lang" }
}
```

专项差分可按[脚步复验](../checks/cinema/steps_audio/README.md)为每种配音各做一份无脚步母带，与上面的同语种版本比较。`python -B checks/cinema/props_audio/check.py $before $after` 只比较剪刀与两扇门，需其他声部相同的两份母带。

### 合成剧情片段

按[实机取景与连续帧导出](../checks/README.md)得到 `$reel`。下例从连续 JPEG 的原片帧号取左闭右开的区间，配同版中文母带。JPEG 已含游戏字幕，换语言需确认画面断句与实际配音一致。每个 30 Hz 画面对应 48 kHz 母带每声道 1,600 个采样点。

```powershell
$frames = @(Get-ChildItem -LiteralPath $reel -File -Filter '*.jpg' |
    Where-Object BaseName -Match '^\d{6}$' | Sort-Object Name)
if (!$frames.Count) { throw '缺少连续帧' }
$first = [int]$frames[0].BaseName
$end = 1 + [int]$frames[-1].BaseName
if ($frames.Count -ne ($end - $first)) { throw '帧序列不连续' }
$audio = "atrim=start_sample=$($first*1600):end_sample=$($end*1600),asetpts=PTS-STARTPTS"
$video = Join-Path $reel 'preview.mp4'
ffmpeg -nostdin -n -framerate 30 -start_number $first -i "$reel/%06d.jpg" -i "$mix/film-zh.wav" -vf 'scale=in_range=full:out_range=tv:in_color_matrix=bt601:out_color_matrix=bt709,format=yuv420p' -af $audio -c:v libx264 -crf 17 -colorspace bt709 -color_primaries bt709 -color_trc bt709 -c:a aac -b:a 256k -movflags +faststart $video
if ($LASTEXITCODE) { throw '片段合成失败' }
ffprobe -v error -show_entries stream=codec_type,width,height,avg_frame_rate,nb_frames,sample_rate,channels,duration $video
```

确认画面 2560×1440、30 fps、帧数为 `$end - $first`，复听首尾帧附近的声画衔接。全知放映录像沿用独立时间线。

### 整片章节与双语外挂字幕

仅对从零开始的完整剧情使用下列流程。将 `$movie` 指向已合成、含对应声轨的完整 MP4。字幕需要可开关时，先确保源画面没有烧入字幕。按实际配音设置 `$voice`，切换声轨后重出两份字幕，避免断句错位。

`--chapter-language` 单独控制播放器的八个章名，省略时为中文。英文版将 `$chapterLanguage` 设为 `'en'`，首章显示为「Chapter 1 · The Voice Behind the Door」。英语配音另将 `$voice` 设为 `'en'`。两种章名共用相同的章界，配音相同时两份外挂字幕也保持不变。

```powershell
$voice = 'zh'
$chapterLanguage = 'zh'
$index = Join-Path $mix "index-$voice-$chapterLanguage"
python -B tools/cinema/offline/chapters.py $index --voice $voice --chapter-language $chapterLanguage
if ($LASTEXITCODE) { throw '导出章节和字幕失败' }
$film = Join-Path $index 'film.mp4'
ffmpeg -nostdin -n -i $movie -f ffmetadata -i "$index/chapters.ffmeta" -map 0:v:0 -map 0:a:0 -map_chapters 1 -c copy -movie_timescale 30000 -movflags +faststart $film
if ($LASTEXITCODE) { throw '封装章节失败' }
python -B checks/cinema/video_index/check.py $film "$index/dialogue.srt" --en-srt "$index/dialogue.en.srt" --voice $voice --chapter-language $chapterLanguage
if ($LASTEXITCODE) { throw '整片章节或字幕检查失败' }
```

[整片检查](../checks/cinema/video_index/check.py)核对两表衔接、章界、片长、画面帧数和两份外挂字幕。第一章从雪路开始，第四、五、六章也从章卡前的空镜进入。独立空镜推进片时，上一句字幕随演出段结束收起。另用播放器复核隔门回答的署名、薇拉的录音以及两处逐段显示的对白。

### 双语实机成片

八章分别渲染同一种界面语言。将每章的连续帧按下表的首帧和末帧裁成单独的 H.264 片段。所有片段采用 2560×1440、30 帧/秒、相同时间基，时间戳各自从零起。保留游戏内对白框、肖像和逐句字幕。每一章只导出画面，完整音轨在最后一步放入，避免在章界裁掉琴音和尾音。

| 章 | 首帧 | 下一章首帧或片尾（不含） |
| --- | ---: | ---: |
| 1 | 0 | 7766 |
| 2 | 7766 | 14386 |
| 3 | 14386 | 21284 |
| 4 | 21284 | 28531 |
| 5 | 28531 | 35880 |
| 6 | 35880 | 43498 |
| 7 | 43498 | 50755 |
| 8 | 50755 | 59181 |

用 PowerShell 7 加载[实机检查函数](../checks/cinema/runner.ps1)。下例从同一份发行数据拍摄八章中文画面。`$mix` 为上文的母带目录，先保证有足够空间保存连续 JPEG。改为英文时将 `$lang` 设为 `en`，分开存放两种画面。

```powershell
. .\checks\cinema\runner.ps1
$lang = 'zh'
$pictures = New-Item -ItemType Directory -Path "$mix/picture-$lang" -Force
$plan = Get-Content game/cinema/cut.json -Raw | ConvertFrom-Json
$bounds = @($plan.chapters | ForEach-Object { [int][math]::Round($_.start * $plan.fps) }) + @($plan.frames)
foreach ($chapter in 1..8) {
    $frames = Invoke-EbonyScene checks/cinema/reel.gd Frames @{
        EBONY_IN=$bounds[$chapter-1]
        EBONY_OUT_FRAME=$bounds[$chapter]
        EBONY_WRITERS=3
        EBONY_FRAME_DELAY=4
    } -TempRoot $pictures.FullName -Pack .\dist\v3.1.1\EbonyManor.pck -Language $lang
    $part = Join-Path $pictures.FullName ('{0:D2}.mp4' -f $chapter)
    python -B tools/cinema/offline/encode.py $frames $part --chapter $chapter
    if ($LASTEXITCODE) { throw "第 $chapter 章编码失败，检查 $frames" }
}
```

[分章编码](../tools/cinema/offline/encode.py)按片中原始帧号逐个核对 JPEG 首尾标记，调用 FFmpeg 解码并转换色域，最后用 ffprobe 检查画面尺寸、帧数、帧率与时间基。输出仅含画面，保留原始帧。重试时可以单独选择章节，须用未占用的输出名。下面用同一目录中的 `01.mp4` 至 `08.mp4` 和两份已校验的 48 kHz、24 位立体声 WAV 合成中文版。

```powershell
$parts = @(1..8 | ForEach-Object { Join-Path $pictures.FullName ('{0:D2}.mp4' -f $_) })
$audio = @('--zh', "$mix/film-zh.wav", '--en', "$mix/film-en.wav")
python -B tools/cinema/offline/mux.py "$mix/EbonyManor-Opening.mp4" $parts[0] @audio --opening
if ($LASTEXITCODE) { throw '第一章合成失败' }
python -B tools/cinema/offline/mux.py "$mix/EbonyManor-Story.mp4" @parts @audio
if ($LASTEXITCODE) { throw '正片合成失败' }
foreach ($voice in 'zh','en') {
    python -B tools/cinema/offline/check.py "$mix/EbonyManor-Opening.mp4" --opening --lang $voice
    if ($LASTEXITCODE) { throw "首章语音核对失败 $voice" }
    python -B tools/cinema/offline/check.py "$mix/EbonyManor-Story.mp4" --lang $voice
    if ($LASTEXITCODE) { throw "全片语音核对失败 $voice" }
}
```

英文版在渲染时使用 `--lang=en`，合成时改用英文画面，换一个输出名并加 `--language en`。中英文版各自使用对应的默认配音和章名，都另带另一种语言的配音。画面里的字幕按默认配音断句。切到另一条音轨时，分段出现的字句仍沿用原来的时间。需要字幕随声音同步时，可直接打开对应语言的成片，或在游戏中按 `F7` 切换配音。

[封装工具](../tools/cinema/offline/mux.py)在交付前检查逐帧时间戳和两条音轨的起止位置，并完整解码。正片额外核对章界、卡页和两份各 342 条的字幕，写入同目录下 `subtitles/<片名>/dialogue.zh.srt` 和 `dialogue.en.srt`，两份均按该版主配音断句。独立首章在末尾半秒淡出，不附章节和额外字幕。

## 美术制作入口

| 内容 | 制作位置 | 运行时使用 |
| --- | --- | --- |
| 建筑、外立面、庭园、挑高大厅、楼梯和回廊 | [离线建筑工具](../tools/art/estate) | game/art/estate |
| 纹理图集与地面遮蔽 | [开放素材与图案](../tools/art/surfaces)、[地面烘焙](../tools/art/bake) | game/art/finish |
| 二层房体、书架、布帘、灯具、沙发、壁炉 | [Blender 配方](../tools/art/baseline/README.md) | game/art/salon |
| 六件特写陈设 | [陈设制作脚本](../tools/art/commissions/) | game/art/commissions |
| 大厅乐器、书墙、茶座 | [大厅工坊](../tools/scenery/README.md) | game/scenery |
| 造型与服装 | [三位主演](../tools/art/leading/README.md)、[配角](../tools/art/wardrobe/README.md) | game/art/people 中的静态原料 |
| 骨骼、表情与动态模型 | [侦探](../tools/hero/README.md)、[群演](../tools/company/README.md)、[面部](../tools/face/README.md) | game/art/people 中的 *_rig.glb |
| 服装、持物与手部 | [离线精修](../tools/art/refine)、[服装配饰](../game/actors/company/adornments.gd) | 绑定模型与共享骨骼的附加网格 |
| 实拍肖像与窗景 | [肖像](../tools/portraits/README.md)、[窗外雪松](../tools/snowglass/README.md) | game/portraits、game/snowglass |
| 声效与夜曲 | [录音间](../tools/audio/README.md) | game/audio |

### 人物造型与动作

先绑定骨骼和表情，再由绑定脚本顺序生成衣领、帽型、衣料裁片、手指与道具的接合处。输入拓扑改变时要重新检查切口与掌心的接触位置。侦探左手随袖口、提箱随握把，医生的双手按交握姿势建模，手指没有逐根驱动。群演手套、书本和勺柄的制作顺序见[群演说明](../tools/company/README.md)。

```powershell
python -B tools/company/bind.py --manifest tools/company/receipt.json --verify
python -B tools/hero/bind.py --out "$env:TEMP/ebony-hero-verify.glb"
Get-FileHash game/art/people/detective_rig.glb, "$env:TEMP/ebony-hero-verify.glb"
```

人物肖像和游戏共用同一套配饰装配代码。改造头脸和衣领后使用[人物摄影棚](../tools/portraits/README.md)重拍。调整步态和道具后运行 [hero](../checks/hero)、[acting](../checks/acting)、[company](../checks/company) 和[路线与穿门](../checks/routes/README.md)检查，再用会客室试走复核起步、转身、急停和交谈中途离开。

### 建筑和材质

离线建筑工具用 Node、TypeScript 和 Three.js 的几何运算生成米制顶点、索引、材质编号，以及按地点分块的压缩数据。游戏运行时只使用 Godot ArrayMesh。没有浏览器、网页入口或 JavaScript 运行时依赖。手工制作集中在 tools/art/estate/architecture。改变空间布局后同时复核路径控制点、摄像机预设、声音位置与行走碰撞。

使用前按需安装 Node、npm、Python、NumPy、Pillow、SciPy、Shapely、embreex 和 opencv-python-headless。两份 package-lock 固定了离线工具链。下列命令重新生成受版本控制的成品，适合独立的美术改动或干净工作副本。将缓存放在仓库以外。

```powershell
$cache = Join-Path $env:TEMP 'EbonyManorBuild'
$env:EBONY_BUILD_DIR = Join-Path $cache 'geometry'
$env:EBONY_TEXTURES = Join-Path $cache 'textures'
Push-Location tools/art/estate
npm.cmd ci
npm.cmd run check
npm.cmd run emit
Pop-Location
python tools/art/bake/estate.py --source $env:EBONY_BUILD_DIR --charts "$cache/tiles" --manifest "$cache/ao.json"
python -B tools/explore/bake.py --godot $env:GODOT
python -B tools/explore/bake.py --godot $env:GODOT --verify
Push-Location tools/art/surfaces
npm.cmd ci
python prepare.py
npm.cmd run build
npm.cmd run check
Pop-Location
```

首次取景纹理会从登记来源下载并验证。已有缓存可用 `python prepare.py --offline`。指定 EBONY_ATLAS 可把图集试制输出放到独立目录。地面遮蔽烘焙可用 `--out` 指定位置。二层使用独立 GLB、接触阴影和场景灯光，不占一层地面图集的投影格。

### 通行图与材质

[通行图工具](../tools/explore/bake.py) 在独立的临时工程中装载当前网格，采集固定陈设、楼梯和雪面，写入 `game/explore/clearance.bin`。带 `--verify` 时对比网格参数和解压后的单元数据。改变建筑、树列或家具后先重建通行图，再运行路线与遮挡检查。角色让行和滑门开度在游戏中计算。

[表面着色器](../game/manor/finish.gdshader) 同时使用材质编号与工坊色板。改动机械漆、金属、布样、皮革或石材的纯色值时，核对 `finish_for` 分类。门扇和飞轮的纹理使用运动前的模型坐标。重拍前检查机房供电前后、半开门和长廊侧光。

### 新增陈设

按局部米制原点制作资产，准备作者、许可、边界、灯位和可复核的近景。制作脚本和交付元数据分开保留。运行时通过 room.gd 的陈设安装点加载，以 marks.gd 的 ITEMS 表确定图录机位。图录使用实机截图。更新模型后先重建发行程序，然后按 [catalog.json](../checks/catalog.json) 的镜头取景。炉灶在第 24 小时拍摄，避开人物走位。将首条命令打印的结果目录传给第二步。

```powershell
$capture = .\checks\windows.ps1 -Output "$cache/catalog" -Check runtime -Shots .\checks\catalog.json | Select-Object -Last 1
$env:EBONY_WORK = $capture
& $env:GODOT --headless --path game --script ../tools/art/catalog.gd
```

## 只读观察数据

[投影工具](../tools/replay/project.py) 使用 Python 标准库。需要当前版本的 manor_night.case.yaml 和只读录制目录中的 capture.json.gz、operation_record.json.gz。源码和发行包只分发 game/data/story.json。若上游案例变更，先单独检查差异，再决定是否更换游戏数据。

```powershell
python tools/replay/project.py --case $CaseFile --recording $CaptureDirectory
```

不提供输出参数时只检查。显式给出 `--out` 可在临时目录写一份新投影，不覆盖已有文件。脚本不会执行实验、调用模型、调整世界规则或修改源包。
