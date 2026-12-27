# 从仓库根执行 .\checks\locale\session\run.ps1 -Engine $env:GODOT [-Pack .\dist\EbonyManor.pck]
param(
    [Parameter(Mandatory = $true)][string]$Engine,
    [string]$Pack,
    [string]$TempRoot = [System.IO.Path]::GetTempPath()
)
$ErrorActionPreference = 'Stop'
$exe = (Resolve-Path -LiteralPath $Engine).Path
$target = if ($Pack) {
    '--main-pack "{0}"' -f (Resolve-Path -LiteralPath $Pack).Path
} else {
    '--path "{0}"' -f (Resolve-Path -LiteralPath "$PSScriptRoot\..\..\..\game").Path
}
$arguments = '--headless --audio-driver Dummy --no-header {0} --script "{1}\check.gd" --' -f $target, $PSScriptRoot
$oldApp = $env:APPDATA
$oldLocal = $env:LOCALAPPDATA
$base = (New-Item -ItemType Directory -Path $TempRoot -Force).FullName
$name = "EbonySession-$([guid]::NewGuid().ToString('N'))"
$profileDir = (New-Item -ItemType Directory -Path (Join-Path $base $name)).FullName
try {
    $env:APPDATA = (New-Item -ItemType Directory -Path "$profileDir\User").FullName
    $env:LOCALAPPDATA = (New-Item -ItemType Directory -Path "$profileDir\Local").FullName
    foreach ($phase in 'cold', 'resume', 'invalid') {
        $stdout = Join-Path $profileDir "$phase.out"
        $stderr = Join-Path $profileDir "$phase.err"
        $process = Start-Process -FilePath $exe -ArgumentList "$arguments $phase" -WindowStyle Hidden -PassThru `
            -RedirectStandardOutput $stdout -RedirectStandardError $stderr
        if (!$process.WaitForExit(120000)) {
            $process.Kill()
            $process.WaitForExit()
            throw "Godot $phase 运行超时"
        }
        $process.WaitForExit()
        $lines = Get-Content -LiteralPath $stdout, $stderr -Encoding UTF8
        $lines
        if ($process.ExitCode -ne 0 -or !($lines -match "^EBONY_SESSION PASS $phase ") -or
                ($lines -match 'SCRIPT ERROR:|^ERROR:')) {
            throw "双语放映 $phase 验收失败，Godot 退出码 $($process.ExitCode)"
        }
    }
} finally {
    $env:APPDATA = $oldApp
    $env:LOCALAPPDATA = $oldLocal
    $resolved = (Resolve-Path -LiteralPath $profileDir).Path
    if ($resolved -eq (Join-Path $base $name) -and (Split-Path -Leaf $resolved) -eq $name) {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
