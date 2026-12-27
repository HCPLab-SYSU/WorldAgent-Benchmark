param([string]$Godot = $env:GODOT)
$ErrorActionPreference = 'Stop'
if (-not $Godot) { $Godot = 'godot' }
$game = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\game')).Path
$script = Join-Path $PSScriptRoot 'check.gd'
$temp = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath())
$work = Join-Path $temp ('EbonyTrails-' + [guid]::NewGuid().ToString('N'))
$log = Join-Path $work 'check.log'
$roaming = $env:APPDATA
$local = $env:LOCALAPPDATA
try {
    New-Item -ItemType Directory -Path $work | Out-Null
    $env:APPDATA = $work
    $env:LOCALAPPDATA = $work
    & $Godot --headless --audio-driver Dummy --path $game --script $script --log-file $log --quit-after 120
    if ($LASTEXITCODE -ne 0 -or -not (Select-String -LiteralPath $log -Pattern '^Trails OK' -Quiet) -or
        (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|^ERROR:' -Quiet)) {
        throw 'Trails checks failed'
    }
} finally {
    $env:APPDATA = $roaming
    $env:LOCALAPPDATA = $local
    $dir = (Resolve-Path -LiteralPath $work).Path
    if ($dir -eq $work -and $dir.StartsWith($temp) -and (Split-Path -Leaf $dir) -match '^EbonyTrails-[0-9a-f]{32}$') {
        Remove-Item -LiteralPath $dir -Recurse -Force
    }
}
