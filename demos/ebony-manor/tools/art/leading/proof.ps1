param(
    [Parameter(Mandatory = $true)][string]$Godot,
    [Parameter(Mandatory = $true)][string]$Output,
    [ValidateSet('pianist', 'detective', 'butler')][string]$Role = 'pianist',
    [string]$Shots = 'whole,close,hands'
)
$ErrorActionPreference = 'Stop'
$target = (Resolve-Path -LiteralPath $Output).Path
if (-not (Test-Path -LiteralPath (Join-Path $target "$Role.glb"))) {
    throw "No static model for $Role in $target"
}
$proj = Join-Path $target 'project.godot'
if ((Test-Path -LiteralPath $proj) -and -not (Select-String -LiteralPath $proj -SimpleMatch 'config/name="Wardrobe preview"' -Quiet)) {
    throw "A different Godot project already uses $target"
}
@'
[application]
config/name="Wardrobe preview"
run/max_fps=25
[rendering]
renderer/rendering_method="forward_plus"
rendering_device/driver.windows="vulkan"
'@ | Set-Content -LiteralPath $proj -Encoding utf8
$null = New-Item -ItemType Directory -Path (Join-Path $target 'actors/face') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'proof.gd') -Destination $target -Force
foreach ($script in 'actors/artist.gd', 'actors/wardrobe.gd', 'actors/face/finish.gd') {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot "../../../game/$script") -Destination (Join-Path $target $script) -Force
}
$log = Join-Path $target "render-$Role.log"
$err = Join-Path $target "error-$Role.log"
$arguments = @('--audio-driver', 'Dummy', '--windowed', '--resolution', '56x56',
    '--position', '-3550,-2500', '--max-fps', '24', '--single-window', '--script', 'proof.gd')
$old = @{}
$temporary = @{LEAD_OUTPUT=$target; LEAD_ROLE=$Role; LEAD_SHOTS=$Shots; APPDATA=$target; LOCALAPPDATA=$target}
try {
    foreach ($key in $temporary.Keys) {
        $old[$key] = [Environment]::GetEnvironmentVariable($key)
        [Environment]::SetEnvironmentVariable($key, $temporary[$key])
    }
    $child = Start-Process -FilePath $Godot -WorkingDirectory $target -ArgumentList $arguments -WindowStyle Hidden -PassThru -RedirectStandardOutput $log -RedirectStandardError $err
} finally {
    foreach ($key in $old.Keys) {
        [Environment]::SetEnvironmentVariable($key, $old[$key])
    }
}
if (-not $child.WaitForExit(75000)) {
    Stop-Process -Id $child.Id -ErrorAction SilentlyContinue
    throw 'Wardrobe preview took too long'
}
Get-Content -LiteralPath $log -Tail 15
Get-Content -LiteralPath $err -First 16
if ($child.ExitCode) { throw "Could not render $Role" }

