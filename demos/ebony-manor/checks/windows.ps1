[CmdletBinding()]
param(
    [string]$Distribution,
    [Parameter(Mandatory)][string]$Output,
    [ValidateSet('journey','film','frame_times','sightlines','runtime','tour','roam')][string]$Check='journey',
    [int]$Width=2560,
    [int]$Height=1440,
    [ValidateRange(0,3)][int]$Quality=1,
    [ValidateSet(30,60,90,120,144)][int]$FrameLimit=60,
    [ValidateRange(-1,63)][int]$GpuIndex=-1,
    [ValidateRange(0,60)][int]$RenderRate=0,
    [ValidateRange(0,100)][int]$StopAtGpuPercent=0,
    [ValidateRange(0,86400)][int]$TimeoutSeconds=0,
    [switch]$StillsOnly,
    [switch]$LogicOnly,
    [switch]$RealTime,
    [ValidateSet('tour','sample','film','cast')][string]$Movie='tour',
    [switch]$Sequence,
    [string]$Routes,
    [string]$Shots,
    [switch]$Dense
)
$ErrorActionPreference='Stop'
if($Dense -and $Check -ne 'sightlines'){throw '-Dense 仅用于加密全知跟拍的取景采样。'}
if($FrameLimit -ne 60 -and $Check -ne 'frame_times'){throw '-FrameLimit 仅用于帧时间测量。'}
if($LogicOnly -and $Check -notin 'film','journey','runtime'){throw '-LogicOnly 仅适用于 film、journey 和 runtime。'}
if($LogicOnly -and ($StillsOnly -or $RenderRate -or $GpuIndex -ge 0 -or $StopAtGpuPercent)){
    throw '无窗口逻辑检查不截图，不使用图形设备参数。'
}
if($StillsOnly -and $Check -notin 'runtime','journey'){throw '-StillsOnly 仅适用于 runtime 截图与 journey 交互检查。'}
if($StillsOnly -and $RenderRate){throw '单帧截图不必再指定 -RenderRate。'}

. (Join-Path $PSScriptRoot '..\tools\build\diagnostics.ps1')
# 只监测本次启动的发行进程。采样保护是后备措施，限帧在提交画面前生效。
function Wait-EbonyCapture([Diagnostics.Process]$Player, [int]$TimeoutMs) {
    if(!$StopAtGpuPercent -or $Check -eq 'roam' -or $LogicOnly){return $Player.WaitForExit($TimeoutMs)}
    $timer=[Diagnostics.Stopwatch]::StartNew()
    $lastReading=0.
    $peak=0
    $samples=0
    $meter=Join-Path $out.FullName ('gpu-'+$Player.Id+'.tsv')
    try{
        while(!$Player.WaitForExit(650)){
            if($timer.ElapsedMilliseconds -gt $TimeoutMs){return $false}
            $filter="Name LIKE 'pid_$($Player.Id)[_]%'"
            $readings=Get-CimInstance Win32_PerfFormattedData_GPUPerformanceCounters_GPUEngine -Filter $filter
            if(!$readings){
                if($timer.Elapsed.TotalSeconds -gt $lastReading+20){throw '没有找到图形引擎计数器。'}
                continue
            }
            $usage=[int](($readings.UtilizationPercentage|Measure-Object -Maximum).Maximum)
            $peak=[Math]::Max($usage,$peak)
            $lastReading=$timer.Elapsed.TotalSeconds
            $samples++
            @($timer.ElapsedMilliseconds,$usage) -join [char]9 | Add-Content -LiteralPath $meter -Encoding ascii
            if($usage -ge $StopAtGpuPercent){
                throw "本次图形进程采样达到 $usage%，已停止采集。"
            }
        }
        Write-Host "Capture GPU peak $peak% / $samples samples"
        return $true
    }catch{
        if(!$Player.HasExited){$Player.Kill()}
        throw
    }
}

$root=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
if(!$Distribution){$Distribution=Join-Path $root 'dist'}
$dir=(Resolve-Path -LiteralPath $Distribution).Path
$program=Join-Path $dir 'EbonyManor.exe'
if (!(Test-Path -LiteralPath (Join-Path $dir 'EbonyManor.pck'))){throw 'Missing EbonyManor.pck.'}
$out=New-Item -ItemType Directory -Path (Join-Path $Output ($Check+'-'+[guid]::NewGuid().ToString('N').Substring(0,9))) -Force
$log=Join-Path $out.FullName 'player.log'
$script=Join-Path $PSScriptRoot ($Check+'.gd')
if($Check -eq 'sightlines' -and $Routes){Copy-Item -LiteralPath (Join-Path $Routes 'audit.json') -Destination $out.FullName}
if($Check -eq 'runtime'){
    if(!$Shots){$Shots=Join-Path $PSScriptRoot 'album.json'}
    Copy-Item -LiteralPath $Shots -Destination (Join-Path $out.FullName 'runtime.json')
}
$previous=@{}
foreach($key in 'EBONY_WORK','EBONY_MOVIE_SAMPLE','EBONY_REAL_TIME','EBONY_TEST_PROFILE','EBONY_TEST_CAP','EBONY_CAPTURE_RATE','EBONY_VIEWPORT','EBONY_DENSE','APPDATA','LOCALAPPDATA'){
    $previous[$key]=[Environment]::GetEnvironmentVariable($key,'Process')
}
try {
    $env:EBONY_WORK=$out.FullName
    $env:EBONY_DENSE=if($Dense){'1'}else{'0'}
    $env:EBONY_CAPTURE_RATE=$RenderRate.ToString()
    if($RenderRate -and $Check -eq 'frame_times'){throw '测量帧率时请去掉 -RenderRate。'}
    $env:EBONY_TEST_PROFILE=[string]$Quality
    $env:EBONY_TEST_CAP=[string]$FrameLimit
    $env:EBONY_MOVIE_SAMPLE=$Movie
    $env:EBONY_REAL_TIME=if($RealTime){'1'}else{'0'}
    $env:APPDATA=(New-Item -ItemType Directory -Force -Path (Join-Path $out.FullName 'User')).FullName
    $env:LOCALAPPDATA=(New-Item -ItemType Directory -Force -Path (Join-Path $out.FullName 'Local')).FullName
    $size = $Width.ToString()+'x'+$Height
    $env:EBONY_VIEWPORT=$null
    if(!$LogicOnly -and $Check -in 'runtime','journey','film','frame_times','sightlines'){
        $env:EBONY_VIEWPORT=$size
        $size='1600x900'
    }
    $args2=@('--audio-driver','Dummy','--position','-4200,-3000','--windowed','--single-window',
        '--log-file',('"'+$log+'"'),'--resolution',$size,'--script',('"'+$script+'"'))
    if($RenderRate -and $Check -eq 'tour'){$args2+='--disable-vsync'}
    if($GpuIndex -ge 0 -and $Check -ne 'roam'){
        $args2+=@('--gpu-index',$GpuIndex.ToString())
    }
    if($LogicOnly){
        $fps=if($Check -eq 'film'){'60'}else{'30'}
        $args2+=@('--headless','--fixed-fps',$fps)
    }elseif($Check -eq 'roam'){
        $args2+=@('--headless')
    }elseif($Check -eq 'tour'){
        $movieFile=if($Sequence){'frame.png'}else{$Movie+'.avi'}
        $args2+=@('--fixed-fps','30','--write-movie',('"'+(Join-Path $out.FullName $movieFile)+'"'))
    }elseif($StillsOnly){
        $args2+=@('--fixed-fps','30','--disable-render-loop','--','--stills-only')
    }elseif($RenderRate -and $Check -in 'runtime','journey'){
        $args2+=@('--fixed-fps','30')
    }else{
        $cap=if($RenderRate){$RenderRate.ToString()}elseif($Check -eq 'runtime'){'30'}else{$FrameLimit.ToString()}
        $args2+=@('--max-fps',$cap)
    }
    $run=Start-Process -FilePath $program -WorkingDirectory $dir -ArgumentList $args2 -WindowStyle Hidden -PassThru
    $timeout=480000
    if($Check -eq 'film' -and $RealTime){$timeout=1800000}
    if($Check -eq 'tour'){
        $timeout=if($Sequence -or $Movie -eq 'film'){14400000}else{3600000}
        # 全知放映约 2.4 万帧。限帧录制还需给加载、写盘和主动降速留出时间。
        if($Movie -eq 'film' -and $RenderRate){$timeout=[Math]::Max($timeout,[int](32000000/$RenderRate))}
    }
    if($TimeoutSeconds){$timeout=1000*$TimeoutSeconds}
    if(!(Wait-EbonyCapture $run $timeout)){
        Stop-Process -Id $run.Id -ErrorAction SilentlyContinue
        throw "Timeout. Review $log."
    }
    $text=Get-Content -LiteralPath $log -Raw -Encoding utf8
    if($run.ExitCode -or !$text -or (Test-EbonyPlaybackIssue $text)){throw "Runtime check failed. See $log."}
    if($env:EBONY_VIEWPORT -and $text -notmatch '(?m)^EBONY_VIEWPORT '){throw "Missing window check. See $log."}
    if($Check -in 'journey','film'){
        $receipt='EBONY_'+$Check.ToUpperInvariant()+' .*'
        if($text -notmatch ($receipt+'"failures": \[\]')){throw "Missing success receipt. See $log."}
        if($LogicOnly -and $text -notmatch ($receipt+'"mode": "simulation"')){throw "Missing simulation receipt. See $log."}
    }
    if($Check -eq 'roam' -and $text -notmatch '(?m)^EBONY_ROAM .*failures=0\s*$'){throw "Missing walk checks. See $log."}
    if($Check -eq 'sightlines' -and $text -notmatch '(?m)Sightlines checked \d+ review 0\s*$'){throw "Review foreground occlusion in $log."}
    if($Check -eq 'tour' -and ($text -notmatch 'Done recording' -or $text -notmatch 'CUE \d+ end')){
        throw "Incomplete recording in $log."
    }
    if($Check -eq 'runtime'){
        $steps=@(Get-Content -Raw -Encoding utf8 (Join-Path $out.FullName 'runtime.json')|ConvertFrom-Json)
        if($LogicOnly){
            if($text -notmatch "EBONY_RUNTIME simulation steps=$($steps.Count)\b"){throw "Incomplete simulation. See $log."}
        }else{
            foreach($shot in $steps){
                if($shot[0] -and !(Test-Path -LiteralPath (Join-Path $out.FullName ($shot[0]+'.png')))){throw 'Missing capture.'}
            }
        }
    }
    Get-Content -LiteralPath $log -Tail 4
    if($Check -eq 'journey'){
        # 用刚才的隔离用户目录启动第二个发行进程，检验真正的跨进程续看。
        $again=Join-Path $out.FullName 'reopen.log'
        $args2[$args2.IndexOf('--log-file')+1]='"'+$again+'"'
        if('--' -notin $args2){$args2+='--'}
        $args2+='--reopen'
        $run=Start-Process -FilePath $program -WorkingDirectory $dir -ArgumentList $args2 -WindowStyle Hidden -PassThru
        $resumeTimeout=if($TimeoutSeconds){$timeout}else{120000}
        if(!(Wait-EbonyCapture $run $resumeTimeout)){
            Stop-Process -Id $run.Id -ErrorAction SilentlyContinue
            throw "Timeout. Review $again."
        }
        $text=Get-Content -LiteralPath $again -Raw -Encoding utf8
        if($run.ExitCode -or !$text -or (Test-EbonyPlaybackIssue $text) -or
            $text -notmatch 'EBONY_REOPEN .*"failures": \[\]'){throw "Resume check failed. See $again."}
        Get-Content -LiteralPath $again -Tail 1
    }
    Write-Output $out.FullName
}finally{
    foreach($key in $previous.Keys){[Environment]::SetEnvironmentVariable($key,$previous[$key],'Process')}
}
