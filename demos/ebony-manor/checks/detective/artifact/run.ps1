[CmdletBinding()]
param(
    [string]$Engine = $env:GODOT,
    [string]$Python = 'python',
    [string]$Results = (Join-Path $env:TEMP ('Ebony-Inspection-' + [guid]::NewGuid().ToString('N'))),
    [switch]$Render,
    [switch]$AllAngles
)
# 临时目录只存公开题面、检查日志与可选实拍；禁止把用户的存档或 API 配置带进演示。
$ErrorActionPreference = 'Stop'
if (!$Engine) { throw 'Provide -Engine pointing to Godot 4.5.1.' }
$game = (Resolve-Path (Join-Path $PSScriptRoot '../../../game')).Path
$out = (New-Item -ItemType Directory -Force -Path $Results).FullName
$sample = Join-Path $out 'sample.json'
& $Python -B -X utf8 (Join-Path $PSScriptRoot 'project.py') $sample
if ($LASTEXITCODE) { throw 'Inspection prompt projection failed.' }
$keep = $env:APPDATA,$env:LOCALAPPDATA,$env:EBONY_VIEWPORT
try {
    $env:APPDATA = (New-Item -ItemType Directory -Force -Path (Join-Path $out 'Roaming')).FullName
    $env:LOCALAPPDATA = (New-Item -ItemType Directory -Force -Path (Join-Path $out 'Local')).FullName
    $env:EBONY_VIEWPORT = $null
    $flags = @('--audio-driver','Dummy','--path',('"{0}"' -f $game))
    if ($Render) {
        $env:EBONY_VIEWPORT = '1600x900'
        $flags += @('--single-window','--position','-4200,-3000','--windowed',
                    '--resolution','1600x900','--max-fps','22')
    } else {
        $flags += '--headless'
    }
    $flags += @('--script', ('"{0}"' -f (Join-Path $PSScriptRoot 'inspection.gd')),
                '--', ('"{0}"' -f $sample))
    if ($Render) { $flags += ('"{0}"' -f (Join-Path $out 'stills')) }
    if ($AllAngles) { $flags += '--all' }
    $log = Join-Path $out 'inspection.log'
    $err = Join-Path $out 'errors.log'
    $job = Start-Process -FilePath $Engine -WorkingDirectory $out -ArgumentList $flags -PassThru -Wait -WindowStyle Hidden -RedirectStandardOutput $log -RedirectStandardError $err
    $messages = Get-Content -LiteralPath $log -Raw
    $messages
    $problems = Get-Content -LiteralPath $err -Raw
    if ($problems) { $problems }
    if ($job.ExitCode -or !$messages -or $messages -notmatch 'Inspection errors: 0' -or $problems -match 'ERROR:') {
        throw "Inspection checks failed. See $out."
    }
    if ($Render -and $messages -notmatch 'EBONY_VIEWPORT') { throw 'Missing offscreen window confirmation.' }
    Write-Output "Results in $out"
} finally {
    $env:APPDATA,$env:LOCALAPPDATA,$env:EBONY_VIEWPORT = $keep
}
