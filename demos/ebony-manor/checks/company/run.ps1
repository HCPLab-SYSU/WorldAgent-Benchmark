param(
    [Parameter(Mandatory=$true)][string]$Engine,
    [Parameter(Mandatory=$true)][string]$Output,
    [string]$Python = "python",
    [switch]$Render
)
$ErrorActionPreference = "Stop"
$root = (Get-Item -LiteralPath "$PSScriptRoot/../..").FullName
$folder = [IO.Path]::GetFullPath($Output).TrimEnd('\')
if (($folder + '\').StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase)) {
    throw "Use an output directory outside the repository."
}
$test = Join-Path $folder "company-audit"
$assets = Join-Path $root "game/art/people"
New-Item -ItemType Directory -Force -Path "$test/world", "$test/data", "$test/actors/company" | Out-Null
Copy-Item -Path "$root/game/world/*.gd" -Destination "$test/world" -Force
Copy-Item -LiteralPath "$root/game/data/story.json" -Destination "$test/data" -Force
Copy-Item -Path "$root/game/actors/company/*.gd" -Destination "$test/actors/company" -Force
Copy-Item -LiteralPath "$PSScriptRoot/gallery.gd" -Destination $test -Force
@"
config_version=5
[application]
config/name="Ebony Company QA"
[rendering]
renderer/rendering_method="forward_plus"
"@ | Set-Content -LiteralPath "$test/project.godot" -Encoding UTF8

$flags = @("--headless")
if ($Render) {
    $flags = @("--windowed","--resolution","32x32","--position","-3700,-2400","--single-window","--max-fps","25")
}
$reports = @()
foreach ($group in @("pianist butler host merchant","doctor gardener cook maid","writer nurse old_lady hunter")) {
    $label = $group.Replace(" ","-")
    $reports += "$test/$label.json"
    $log = "$test/$label.log"
    $err = "$test/$label.err"
    $options = @("--script","res://gallery.gd","--audio-driver","Dummy","--log-file","engine.log") +
        $flags + @("--",".",('"' + $assets + '"')) + $group.Split(" ")
    $process = Start-Process -FilePath $Engine -ArgumentList $options -WorkingDirectory $test -WindowStyle Hidden -PassThru -RedirectStandardOutput $log -RedirectStandardError $err
    if (-not $process.WaitForExit(65000)) {
        Stop-Process -Id $process.Id -ErrorAction SilentlyContinue
        throw "Timeout while sampling $group"
    }
    Get-Content -LiteralPath $log -Tail 6
    if ($process.ExitCode -ne 0 -or (Select-String -LiteralPath $err -Pattern "ERROR")) {
        Get-Content -LiteralPath $err -First 30
        throw "Pose check failed for $group"
    }
}

& $Python "$PSScriptRoot/audit.py" $assets @reports
if ($LASTEXITCODE) { throw "Skin or floor support check failed." }
Write-Output "Company sample directory $test"

