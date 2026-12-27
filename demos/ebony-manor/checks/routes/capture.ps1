param([Parameter(Mandatory)][string]$Godot,[Parameter(Mandatory)][string]$Output)
$ErrorActionPreference='Stop'
$root=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$game=Join-Path $root 'game'
$path=[IO.Path]::GetFullPath($Output)
if($path.Equals($root,[StringComparison]::OrdinalIgnoreCase) -or $path.StartsWith($root+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)){throw 'Choose an isolated folder outside the game.'}
$stage=Join-Path $path ('audit-'+[guid]::NewGuid().ToString('N'))
$null=New-Item -Path $stage -ItemType Directory -Force
foreach($sub in 'art/estate','art/commissions','art/salon','data','manor','world','scenery','actors/company','actors/hero','art/people'){
    $dest=New-Item -Path (Join-Path $stage $sub) -ItemType Directory -Force
    Get-ChildItem -LiteralPath (Join-Path $game $sub) -File | Where-Object {$_.Extension -in '.gd','.gdshader','.tscn','.json','.bin','.glb'} | Copy-Item -Destination $dest
}
Copy-Item -LiteralPath (Join-Path $game 'actors/attention.gd') -Destination (Join-Path $stage 'actors')
'config_version=5' | Set-Content -LiteralPath (Join-Path $stage 'project.godot') -Encoding ascii
foreach($file in 'capture.gd','poses.gd') {Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $stage}
$log=Join-Path $stage 'snapshot.log'
Write-Host "Capture $stage"
& $Godot --headless --audio-driver Dummy --path $stage --script res://capture.gd --quit-after 6 --log-file $log
if($LASTEXITCODE -ne 0 -or !(Select-String -LiteralPath $log -Pattern '^Capture complete' -Quiet) -or (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|^ERROR:' -Quiet)){throw "Capture failed. See $log"}
Write-Output $stage

