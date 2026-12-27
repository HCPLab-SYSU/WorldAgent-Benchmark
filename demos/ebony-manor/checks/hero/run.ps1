[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Engine,
    [Parameter(Mandatory)] [string] $Output,
    [switch] $Render,
    [string] $Rig
)

$ErrorActionPreference = 'Stop'
$root = (Get-Item -LiteralPath "$PSScriptRoot/../..").FullName
if (-not $Rig) { $Rig = Join-Path $root 'game/art/people/detective_rig.glb' }
$path = [IO.Path]::GetFullPath($Output)
if ($path.Equals($root, [StringComparison]::OrdinalIgnoreCase) -or
    $path.StartsWith($root + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Use an isolated directory outside the project.'
}
$test = (New-Item -ItemType Directory -Path $path -Force).FullName
$project = Join-Path $test 'project.godot'
if ((Test-Path -LiteralPath $project) -and
    !(Select-String -LiteralPath $project -Pattern '^config/name="Ebony Hero QA"$' -Quiet)) {
    throw 'Choose an empty output directory or an existing hero QA project.'
}
$files = @(
    "$root/game/actors/hero/gait.gd", "$root/game/actors/hero/leg.gd", "$root/game/actors/hero/contact.gd",
    "$PSScriptRoot/verify.gd", "$PSScriptRoot/kinematics.gd", "$PSScriptRoot/contact_sheet.gd"
)
Copy-Item -LiteralPath $files -Destination $test -Force
$actors = New-Item -ItemType Directory -Force -Path "$test/actors"
$face = New-Item -ItemType Directory -Force -Path "$test/actors/face"
Copy-Item -LiteralPath "$root/game/actors/artist.gd", "$root/game/actors/wardrobe.gd" -Destination $actors.FullName -Force
Copy-Item -LiteralPath "$root/game/actors/face/finish.gd", "$root/game/actors/face/expression.gd" -Destination $face.FullName -Force
Copy-Item -LiteralPath $Rig -Destination (Join-Path $test 'detective_rig.glb') -Force
@'
config_version=5
[application]
config/name="Ebony Hero QA"
[rendering]
renderer/rendering_method="forward_plus"
'@ | Set-Content -Encoding ascii -LiteralPath $project

foreach ($name in @('verify', 'kinematics')) {
    $log = Join-Path $test "$name.log"
    $arguments = @(
        '--headless', '--audio-driver', 'Dummy', '--path', $test,
        '--log-file', $log, '--script', "res://$name.gd"
    )
    & $Engine @arguments
    if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath $log) -or
        (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|^ERROR' -Quiet)) {
        throw "Motion check failed. See $log"
    }
}
if (-not $Render) { return }

$arguments = @(
    '--audio-driver', 'Dummy', '--windowed', '--resolution', '56x56',
    '--position', '-3700,-2300', '--max-fps', '22', '--single-window',
    '--log-file', 'render.log', '--script', 'res://contact_sheet.gd'
)
$process = Start-Process -FilePath $Engine -WorkingDirectory $test -ArgumentList $arguments `
    -RedirectStandardOutput "$test/shots.log" -RedirectStandardError "$test/errors.log" `
    -WindowStyle Hidden -PassThru
# Cache the native handle before waiting so Windows PowerShell 5.1 retains ExitCode.
[void]$process.Handle
if (-not $process.WaitForExit(55000)) {
    Stop-Process -Id $process.Id -ErrorAction SilentlyContinue
    throw 'Timed out during actor render.'
}
Get-Content -LiteralPath "$test/shots.log" -Tail 15
if ($process.ExitCode -ne 0 -or (Select-String -LiteralPath "$test/errors.log" -Pattern 'ERROR' -Quiet)) {
    Get-Content -LiteralPath "$test/errors.log" -First 15
    throw 'Actor rendering failed.'
}
Write-Output "Rendered contact sheets in $test"
