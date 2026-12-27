# 从仓库根目录点入本文件。每次调用为测试进程创建独立的用户目录，保留日志和拍摄结果。
function Invoke-EbonyScene {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, Position=0)][string]$File,
        [Parameter(Position=1)][ValidateSet('CPU','Live','Frames')][string]$Mode='CPU',
        [Parameter(Position=2)][hashtable]$Settings=@{},
        [string]$Pack,
        [int]$Gpu=-1,
        [ValidateSet('zh','en')][string]$Language='zh',
        [ValidatePattern('^[1-9][0-9]*x[1-9][0-9]*$')][string]$Size='2560x1440',
        [string[]]$UserFlags=@(),
        [string]$Engine=$env:GODOT,
        [string]$TempRoot=[IO.Path]::GetTempPath(),
        [ValidateRange(1,86400)][int]$TimeoutSeconds=7200
    )
    $ErrorActionPreference='Stop'
    if (!$Engine) { throw '请指定 -Engine 或 GODOT。' }
    $root = (Resolve-Path -LiteralPath "$PSScriptRoot\..\..").Path
    . (Join-Path $root 'tools\build\diagnostics.ps1')
    $enginePath = (Resolve-Path -LiteralPath $Engine).Path
    $script = (Resolve-Path -LiteralPath $File).Path
    $name = (Split-Path -LeafBase $script) + '-' + [guid]::NewGuid().ToString('N')
    $dir = (New-Item -ItemType Directory -Path (Join-Path $TempRoot $name)).FullName
    $log = Join-Path $dir 'player.log'
    $vars = @{
        EBONY_WORK=$dir; APPDATA="$dir\User"; LOCALAPPDATA="$dir\Local"
        EBONY_SAMPLE=$null; EBONY_SECONDS=$null; EBONY_BLOCKING=$null; EBONY_INTERACTIVE=$null
        EBONY_IN=$null; EBONY_OUT_FRAME=$null; EBONY_FRAME_DELAY=$null; EBONY_WRITERS=$null
        EBONY_VIEWPORT=$null
    }
    foreach ($key in $Settings.Keys) {
        if ($key -notlike 'EBONY_*' -or $key -in 'EBONY_WORK','EBONY_VIEWPORT') {
            throw "请通过 -TempRoot 和 -Size 设定目录和分辨率，不能传入 $key。"
        }
        $vars[$key] = $Settings[$key]
    }
    New-Item -ItemType Directory -Path $vars.APPDATA,$vars.LOCALAPPDATA | Out-Null
    $initial = $Size
    if ($Mode -ne 'CPU' -and (Split-Path -Leaf $script) -in 'stills.gd','live.gd','reel.gd','first_use.gd','launch.gd','performance.gd','frame_times.gd','title_session.gd') {
        # 从小窗口启动，交给 window.gd 确认离屏位置及真实取景尺寸。
        $initial = '1600x900'
        $vars.EBONY_VIEWPORT = $Size
    }
    $flags = @('--audio-driver','Dummy','--windowed','--resolution',$initial,
        '--log-file',$log,'--script',$script)
    if ($Pack) { $flags += @('--main-pack',(Resolve-Path -LiteralPath $Pack).Path) }
    else { $flags += @('--path',(Join-Path $root 'game')) }
    if ($Mode -eq 'CPU') { $flags += '--headless' }
    else {
        $flags += @('--position','-4200,-3000','--single-window')
        if ($Gpu -ge 0) { $flags += @('--gpu-index',"$Gpu") }
        if ($Mode -eq 'Frames') { $flags += @('--disable-render-loop','--fixed-fps','30') }
    }
    if ($Mode -ne 'CPU' -or $UserFlags.Count) { $flags += '--' }
    if ($Mode -ne 'CPU') { $flags += @("--lang=$Language","--voice=$Language") }
    $flags += $UserFlags

    # 用独立的进程环境传参。路径和用户参数保留自己的空格，父进程的存档位置不变。
    $start = [Diagnostics.ProcessStartInfo]::new($enginePath)
    $start.UseShellExecute = $false
    $start.WindowStyle = [Diagnostics.ProcessWindowStyle]::Hidden
    $start.CreateNoWindow = $true
    $start.WorkingDirectory = $root
    foreach ($arg in $flags) { $start.ArgumentList.Add($arg) }
    foreach ($key in $vars.Keys) {
        if ($null -eq $vars[$key]) { [void]$start.Environment.Remove($key) }
        else { $start.Environment[$key] = [string]$vars[$key] }
    }
    $job = [Diagnostics.Process]::Start($start)
    try {
        Write-Verbose "PID $($job.Id)  $log"
        if (!$job.WaitForExit($TimeoutSeconds * 1000)) {
            $job.Kill($true)
            $job.WaitForExit()
            throw "检查超时 $log"
        }
        $raw = Get-Content -LiteralPath $log -Raw -Encoding utf8
        if ($job.ExitCode -or !$raw -or (Test-EbonyPlaybackIssue $raw)) {
            throw "检查失败 $File  $log"
        }
        Write-Output $dir
    } finally {
        $job.Dispose()
    }
}
