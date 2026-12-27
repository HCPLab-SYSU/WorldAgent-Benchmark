# Run in isolation without importing an art asset, editor plugin, or cache.
param(
    [string]$Godot = $env:GODOT,
    [string]$Output = (Join-Path $env:TEMP 'EbonyTimelineQA')
)
$ErrorActionPreference = 'Stop'
if (-not $Godot) { $Godot = 'godot' }
$game = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\game')).Path
$stage = Join-Path $Output ([guid]::NewGuid().ToString('N'))
foreach ($dir in @('world','data','checks')) {
    New-Item -ItemType Directory -Path (Join-Path $stage $dir) -Force | Out-Null
}
Copy-Item -Path (Join-Path $game 'world\*.gd') -Destination (Join-Path $stage 'world')
Copy-Item -LiteralPath (Join-Path $game 'data\story.json') -Destination (Join-Path $stage 'data')
Copy-Item -Path (Join-Path $PSScriptRoot '*.gd') -Destination (Join-Path $stage 'checks')
$project = @('config_version=5', '[application]', 'config/name="EbonyTimelineQA"')
$project | Set-Content -LiteralPath (Join-Path $stage 'project.godot') -Encoding ascii
$log = Join-Path $stage 'timeline.log'
& $Godot --headless --audio-driver Dummy --path $stage --script res://checks/check.gd --quit-after 2 --log-file $log
if ($LASTEXITCODE -ne 0 -or -not (Select-String -LiteralPath $log -Pattern '^Replay OK' -Quiet) -or
    (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|^ERROR:' -Quiet)) {
    throw "Replay checks failed. See $log"
}
Write-Output $log

