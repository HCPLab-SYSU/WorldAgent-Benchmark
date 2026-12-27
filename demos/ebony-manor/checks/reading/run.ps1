param([string]$Godot = $env:GODOT)
$ErrorActionPreference = 'Stop'
if (-not $Godot) { $Godot = 'godot' }
$game = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\game')).Path
$script = Join-Path $PSScriptRoot 'check.gd'
$temp = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath())
$work = Join-Path $temp ('EbonyReading-' + [guid]::NewGuid().ToString('N'))
$roaming = $env:APPDATA
$local = $env:LOCALAPPDATA
New-Item -ItemType Directory -Path $work | Out-Null
try {
    $env:APPDATA = $work
    $env:LOCALAPPDATA = $work
    foreach ($phase in 'save', 'load', 'verify') {
        $log = Join-Path $work "$phase.log"
        $argsList = "--headless --audio-driver Dummy --path `"$game`" --script `"$script`" --log-file `"$log`" --quit-after 60 -- $phase"
        $process = Start-Process -FilePath $Godot -ArgumentList $argsList -WindowStyle Hidden -Wait -PassThru
        $output = Get-Content -LiteralPath $log -Encoding utf8
        $output
        if ($process.ExitCode -ne 0 -or -not ($output -match "^Reading OK $phase") -or
            ($output -match 'SCRIPT ERROR|^ERROR:')) {
            throw "Reading check failed ($phase)"
        }
    }
} finally {
    $env:APPDATA = $roaming
    $env:LOCALAPPDATA = $local
    $dir = (Resolve-Path -LiteralPath $work).Path
    if ($dir -eq $work -and $dir.StartsWith($temp) -and (Split-Path -Leaf $dir) -match '^EbonyReading-[0-9a-f]{32}$') {
        Remove-Item -LiteralPath $dir -Recurse -Force
    }
}
