[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Engine,
    [string] $Output = (Join-Path ([IO.Path]::GetTempPath()) 'EbonyQA-nav'),
    [switch] $Fine,
    [switch] $Map
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$path = [IO.Path]::GetFullPath($Output)
if ($path.Equals($root, [StringComparison]::OrdinalIgnoreCase) -or
    $path.StartsWith($root + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Choose an output directory outside the project.'
}
$qa = Join-Path $path ('walk-' + [guid]::NewGuid().ToString('N'))
$walk = New-Item -ItemType Directory -Path (Join-Path $qa 'walk') -Force
'config_version=5' | Set-Content -LiteralPath (Join-Path $qa 'project.godot') -Encoding ascii
Get-ChildItem -LiteralPath (Join-Path $root 'game/walk') -Filter '*.gd' -File |
    Copy-Item -Destination $walk.FullName
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'test_walk.gd') -Destination $qa
$log = Join-Path $qa 'walk.log'
$flags = @('--headless', '--audio-driver', 'Dummy', '--path', $qa,
    '--log-file', $log, '--script', 'res://test_walk.gd', '--')
if ($Fine) { $flags += '--fine' }
if ($Map) { $flags += '--map' }
& $Engine @flags
if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath $log) -or
    !(Select-String -LiteralPath $log -Pattern '^Failed checks 0$' -Quiet) -or
    (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|^ERROR' -Quiet)) {
    throw "Navigation validation did not complete cleanly. See $log"
}
Write-Output "Log $log"

