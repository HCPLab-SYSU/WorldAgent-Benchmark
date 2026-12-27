param(
  [Parameter(Mandatory=$true)][string]$Engine,
  [Parameter(Mandatory=$true)][string]$Output,
  [string]$Roles="detective,pianist,butler",
  [string]$RigPath
)
$ErrorActionPreference='Stop'
$root=(Get-Item -LiteralPath "$PSScriptRoot/../..").FullName
if(!$RigPath){$RigPath=Join-Path $root "game/art/people"}
$test=[System.IO.Path]::GetFullPath($Output)
if($test -eq $root -or $test.StartsWith($root+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)){
  throw 'Choose a temporary testing folder outside the project.'
}
$dirs=@($test,"$test/hero","$test/world","$test/company","$test/actors","$test/actors/face")
foreach($folder in $dirs){ [void](New-Item -ItemType Directory -Force -Path $folder) }
$env:FACIAL_CHECK=$Roles
Copy-Item -LiteralPath "$root/game/actors/face/expression.gd","$PSScriptRoot/verify.gd" -Destination $test -Force
Copy-Item -LiteralPath "$root/game/actors/artist.gd","$root/game/actors/wardrobe.gd" -Destination "$test/actors" -Force
Copy-Item -LiteralPath "$root/game/actors/face/finish.gd" -Destination "$test/actors/face" -Force
Copy-Item -LiteralPath "$root/game/world/routes.gd" -Destination "$test/world" -Force
foreach($part in 'hero','company'){
  Get-ChildItem -LiteralPath "$root/game/actors/$part" -File -Filter '*.gd' | Copy-Item -Destination "$test/$part" -Force
}
foreach($role in ($Roles -split ',')){
  if($role -notmatch '^[a-z_]+$'){ throw 'Use actor ids separated by commas' }
  $source=Join-Path $RigPath ($role+'_rig.glb')
  $target=Join-Path $test ($role+'_rig.glb')
  if((Get-Item -LiteralPath $source).FullName -ne $target){Copy-Item -LiteralPath $source -Destination $target -Force}
}
@(
  'config_version=5',
  '[application]',
  'config/name="Ebony Face QA"',
  '[rendering]',
  'renderer/rendering_method="forward_plus"'
) | Set-Content -LiteralPath "$test/project.godot" -Encoding utf8
$job=Start-Process -FilePath $Engine -WorkingDirectory $test -ArgumentList @('--audio-driver','Dummy','--no-header','--windowed','--resolution','48x48','--position','-3900,-2520','--max-fps','20','--single-window','--script','res://verify.gd') -WindowStyle Hidden -RedirectStandardError "$test/errors.log" -RedirectStandardOutput "$test/poses.log" -PassThru
[void]$job.Handle
if(!$job.WaitForExit(125000)){Stop-Process -Id $job.Id -ErrorAction SilentlyContinue;throw 'Face render timeout'}
# Read the exit code via the process handle on Windows PowerShell 5.1.
Get-Content "$test/poses.log" -Tail 16
if($job.ExitCode -ne 0 -or (Select-String -LiteralPath "$test/errors.log" -Pattern 'ERROR|SCRIPT ERROR') -or !(Select-String -LiteralPath "$test/poses.log" -SimpleMatch -Pattern 'face check true')){
  Get-Content "$test/errors.log" -First 20
  throw "Failure in face evaluation or rendering"
}

