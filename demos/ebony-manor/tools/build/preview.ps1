[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Recording,
    [string]$Destination,
    [ValidateSet('film','tour','cast')][string]$Movie = 'tour'
)
$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$dir = (Resolve-Path -LiteralPath $Recording).Path
$inputFile = Join-Path $dir ($Movie+'.avi')
$log = Get-Content -LiteralPath (Join-Path $dir 'player.log') -Raw -Encoding utf8
. (Join-Path $PSScriptRoot 'diagnostics.ps1')
if($log -notmatch 'Done recording' -or (Test-EbonyPlaybackIssue $log)){
    throw '录制未完成或包含错误。'
}
$marks = @{}
$filmChapters = [ordered]@{}
foreach($line in [regex]::Matches($log,'(?m)^CUE (\d+) (\w+)')){
    $key = $line.Groups[2].Value
    $marks[$key] = [int]$line.Groups[1].Value
    if($key -match '^chapter_(.+)$'){$filmChapters[$key] = $Matches[1]}
}
if($Movie -eq 'film'){
    $title = '乌木庄园 · 雪夜回响  /  全案放映'
    $filename = 'EbonyManor-Film.mp4'
    if($filmChapters.Count -and $marks[$filmChapters.Keys[0]] -eq $marks.feature){
        $chapters = $filmChapters
        $chapters['outcome'] = '终幕'
    }elseif(!$filmChapters.Count -and $marks.ContainsKey('shot_39') -and !$marks.ContainsKey('shot_40')){
        # 旧版 39 镜头原片没有导演章节标记。
        $chapters = [ordered]@{
            feature='雪中的庄园'; shot_05='西廊与厨房'; shot_10='柴棚外'; shot_11='发电机房'
            shot_14='灯光熄灭'; shot_18='商人回房'; shot_22='大厅里的冲突'; shot_25='穿过东翼'
            shot_28='卧房'; shot_30='雪地上的归途'; shot_33='入夜'; shot_36='风雪渐息'; outcome='终幕'
        }
    }else{
        throw '缺少与全案放映起点一致的导演章节标记。'
    }
}elseif($Movie -eq 'cast'){
    $title = '乌木庄园 · 雪夜回响  /  人物与动作'
    $filename = 'EbonyManor-Cast.mp4'
    $chapters = [ordered]@{
        case='提箱与转身'; salon_turn='走近钢琴师'; piano_line='钢琴师的提问'
        inspector_line='侦探的回答'; tea_line='管家与茶盏'; butler='走过大厅'
        pianist='晚装与裙摆'; hunter='猎人'; gardener='园丁'; maid='女佣'; cook='厨师'
        old_lady='老妇人'; merchant='商人'; nurse='护士'; doctor='医生'; host='庄园主人'
        writer='作家'; detective='侦探'; encounter='大厅对峙'; last_light='薄暮'
    }
}else{
    $title = '乌木庄园 · 雪夜回响  /  实机巡览'
    $filename = 'EbonyManor-Tour.mp4'
    $chapters = [ordered]@{
        menu='雪夜回响'; entry='从正门走入庄园'; stairs='主梯与回廊'; floorplan='两层平面图'
        play='观看放映'; people='人物与镜头'; trails='行踪与书签'; power='停电前后'
        journal='翻阅纪事'; catalog='近看陈设'; rehearsal='会客室试走'; pianist='钢琴师'
        butler='管家'; chess='棋局'; evening='暮色'
    }
}
$names = @($chapters.Keys) + 'end'
foreach($name in $names){if(!$marks.ContainsKey($name)){throw "缺少录制标记 $name"}}
$begin = $marks[$names[0]]
$end = $marks.end
$frames = $end - $begin
$audioFile = $inputFile
$inputs = @('-i',$inputFile)
$audioStream = '0:a:0'
$metaIndex = '1'
if($Movie -eq 'film' -and !(Test-Path -LiteralPath $inputFile)){
    # Godot 的 AVI 上限为 4 GB。长片可用 -Sequence，直接读原始帧与同名 WAV。
    $pattern = Join-Path $dir 'frame%08d.png'
    $audioFile = Join-Path $dir 'frame.wav'
    $sequence = @('-framerate','30','-start_number_range','1')
    $inputs = $sequence + @('-i',$pattern,'-i',$audioFile)
    $audioStream = '1:a:0'
    $metaIndex = '2'
    $video = ffprobe.exe -v error @sequence -show_streams -of json $pattern | ConvertFrom-Json
    $v = $video.streams[0]
    if($LASTEXITCODE -or [int]$v.duration_ts -lt $end){throw '放映帧序列不完整。'}
    $audio = ffprobe.exe -v error -show_streams -of json $audioFile | ConvertFrom-Json
    $a = $audio.streams[0]
    if($LASTEXITCODE -or [long]$a.duration_ts -lt $end*1600){throw '放映混音不完整。'}
}else{
    $probe = ffprobe.exe -v error -show_streams -of json $inputFile | ConvertFrom-Json
    $v = $probe.streams[0]
    $a = $probe.streams[1]
    if($LASTEXITCODE -or [int]$v.nb_frames -lt $end){throw '录制的 AVI 不完整。'}
}
if($v.r_frame_rate -ne '30/1' -or [int]$a.sample_rate -ne 48000 -or $a.channels -ne 2){
    throw '需要完整的 30 fps 原片和 48 kHz 立体声游戏混音。'
}

# 由实际帧号裁去加载画面，同时精确到每帧的 1600 个音频采样。
$meta = @(';FFMETADATA1',('title='+$title))
for($i=0;$i -lt $chapters.Count;$i++){
    $left = $marks[$names[$i]] - $begin
    $right = $marks[$names[$i+1]] - $begin
    if($right -le $left){throw "标记次序异常 $($names[$i])"}
    $meta += @('[CHAPTER]','TIMEBASE=1/30',"START=$left","END=$right",('title='+$chapters[$names[$i]]))
}
if(!$Destination){$Destination=Join-Path $PSScriptRoot '..\..\dist\preview'}
$destinationDir = (New-Item -ItemType Directory -Force -Path $Destination).FullName
$outputFile = Join-Path $destinationDir $filename
if(Test-Path -LiteralPath $outputFile){throw "目标已存在，请指定新的输出目录 $outputFile"}
$metadata = Join-Path $dir ($Movie+'.ffmeta')
[IO.File]::WriteAllLines($metadata,$meta,[Text.UTF8Encoding]::new($false))
$trimAudio = 'atrim=start_sample={0}:end_sample={1},asetpts=PTS-STARTPTS' -f ($begin*1600),($end*1600)
$stats = ffmpeg.exe -nostdin -hide_banner -i $audioFile -vn -af ($trimAudio+',volumedetect') -f null NUL 2>&1 | Out-String
if($LASTEXITCODE -or $stats -notmatch 'max_volume:\s*(-?[\d.]+) dB'){throw '无法读取混音电平。'}
$peak = [double]::Parse($Matches[1],$culture)
if($peak -lt -80){throw '混音无有效音量。'}
$gain = [Math]::Min(16.,-2.5-$peak).ToString('0.0',$culture)
$tail = ($frames/30. - 1.).ToString('0.000000',$culture)
$af = $trimAudio+",volume="+$gain+'dB,afade=t=in:d=0.35,afade=t=out:st='+$tail+':d=1'
$vf = 'trim=start_frame={0}:end_frame={1},setpts=PTS-STARTPTS,fade=t=out:s={2}:n=29' -f $begin,$end,($frames-30)
$vf += ',scale=in_range=full:out_range=tv:in_color_matrix=bt601:out_color_matrix=bt709,format=yuv420p'
$opts = @(
    '-nostdin','-loglevel','error','-xerror','-n','-threads','3','-filter_threads','2'
) + $inputs + @(
    '-f','ffmetadata','-i',$metadata,'-map','0:v:0','-map',$audioStream,
    '-map_metadata',$metaIndex,'-map_chapters',$metaIndex,'-vf',$vf,'-af',$af,
    '-c:v','libx264','-preset','fast','-threads','8','-crf','17','-colorspace','bt709',
    '-color_primaries','bt709','-color_trc','bt709','-c:a','aac','-b:a','192k','-movflags','+faststart',$outputFile
)
Write-Output "$frames frames / $($chapters.Count) chapters / $gain dB"
& ffmpeg.exe @opts
if($LASTEXITCODE){throw "编码失败 $outputFile"}
$report = ffprobe.exe -v error -show_streams -show_chapters -of json $outputFile | ConvertFrom-Json
if($LASTEXITCODE -or $report.chapters.Count -ne $chapters.Count -or [int]$report.streams[0].nb_frames -ne $frames -or
    $report.streams[0].codec_name -ne 'h264' -or $report.streams[0].width -ne $v.width -or
    $report.streams[0].height -ne $v.height -or $report.streams[1].codec_name -ne 'aac' -or
    [Math]::Abs([double]::Parse($report.streams[1].duration,$culture)-$frames/30.) -gt 0.04){
    throw "画面、时间或章节校验失败 $outputFile"
}
Write-Output $outputFile
