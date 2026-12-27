param([string]$Godot = $env:GODOT, [string]$TempRoot = [IO.Path]::GetTempPath())
$ErrorActionPreference = 'Stop'
if (-not $Godot) { $Godot = 'godot' }
$game = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\game')).Path
$script = Join-Path $PSScriptRoot 'check.gd'
$base = (Resolve-Path -LiteralPath $TempRoot).Path
$name = 'EbonyObservation-' + [guid]::NewGuid().ToString('N')
$work = Join-Path $base $name
$roaming = $env:APPDATA
$local = $env:LOCALAPPDATA
New-Item -ItemType Directory -Path $work | Out-Null
try {
    $env:APPDATA = $work
    $env:LOCALAPPDATA = $work
    foreach ($phase in 'prepare', 'interrupted', 'committed', 'reload', 'recover', 'verify') {
        $log = Join-Path $work "$phase.log"
        $arguments = "--headless --audio-driver Dummy --path `"$game`" --script `"$script`" --log-file `"$log`" --quit-after 60 -- $phase"
        $process = Start-Process -FilePath $Godot -ArgumentList $arguments -WindowStyle Hidden -Wait -PassThru
        $output = Get-Content -LiteralPath $log -Encoding utf8
        $output
        if ($process.ExitCode -ne 0 -or -not ($output -match "^Observation save OK $phase$") -or
            ($output -match 'SCRIPT ERROR|^ERROR:')) {
            throw "Observation save check failed ($phase)"
        }
    }
} finally {
    $env:APPDATA = $roaming
    $env:LOCALAPPDATA = $local
    $dir = (Resolve-Path -LiteralPath $work).Path
    if ($dir -eq $work -and (Split-Path -Parent $dir) -eq $base -and (Split-Path -Leaf $dir) -eq $name) {
        Remove-Item -LiteralPath $dir -Recurse -Force
    }
}
