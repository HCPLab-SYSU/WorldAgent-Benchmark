# Godot 4.5.1，示例：.\checks\cinema\feature\run.ps1 -Engine $env:GODOT [-Pack .\dist\EbonyManor.pck] [-Full]
param(
    [Parameter(Mandatory = $true)][string]$Engine,
    [string]$Pack,
    [switch]$Full,
    [string]$TempRoot = [System.IO.Path]::GetTempPath()
)
$ErrorActionPreference = 'Stop'
$exe = (Resolve-Path -LiteralPath $Engine).Path
$scriptFile = (Resolve-Path -LiteralPath "$PSScriptRoot\..\feature.gd").Path
$arguments = @('--headless', '--audio-driver', 'Dummy', '--no-header')
if ($Pack) {
    $arguments += @('--main-pack', (Resolve-Path -LiteralPath $Pack).Path)
} else {
    $arguments += @('--path', (Resolve-Path -LiteralPath "$PSScriptRoot\..\..\..\game").Path)
}
$arguments += @('--script', $scriptFile)
if ($Full) { $arguments += @('--', '--full') }

$oldApp = $env:APPDATA
$oldLocal = $env:LOCALAPPDATA
$base = (New-Item -ItemType Directory -Path $TempRoot -Force).FullName
$profileName = "EbonyFeature-$([guid]::NewGuid().ToString('N'))"
$profileDir = (New-Item -ItemType Directory -Path (Join-Path $base $profileName)).FullName
try {
    $env:APPDATA = (New-Item -ItemType Directory -Path "$profileDir\User").FullName
    $env:LOCALAPPDATA = (New-Item -ItemType Directory -Path "$profileDir\Local").FullName
    $log = Join-Path $profileDir 'run.log'
    & $exe @arguments 2>&1 | Tee-Object -FilePath $log
    if ($LASTEXITCODE -ne 0 -or !(Select-String -LiteralPath $log -Pattern '^EBONY_FEATURE PASS' -Quiet) -or
        (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR:|^ERROR:' -Quiet)) {
        throw "正片验收失败，Godot 退出码 $LASTEXITCODE"
    }
} finally {
    $env:APPDATA = $oldApp
    $env:LOCALAPPDATA = $oldLocal
    $resolved = (Resolve-Path -LiteralPath $profileDir).Path
    if ($resolved -eq (Join-Path $base $profileName) -and (Split-Path -Leaf $resolved) -eq $profileName) {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
