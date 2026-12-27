param(
    [Parameter(Mandatory=$true)][string]$Godot,
    [Parameter(Mandatory=$true)][string]$Work,
    [ValidatePattern('^[a-z_]+$')][string[]]$Role
)
$ErrorActionPreference='Stop'
$folder=(New-Item -ItemType Directory -Path $Work -Force).FullName
$engine=(Resolve-Path -LiteralPath $Godot).Path
$game=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../../game')).Path
$studio=Join-Path $PSScriptRoot 'studio.gd'
$log=Join-Path $folder 'studio.log'
$output=Join-Path $folder 'portraits'
$cmdLine=@(
    '--path', ('"{0}"' -f $game), '--script', ('"{0}"' -f $studio),
    '--audio-driver', 'Dummy', '--position', '-4200,-3000', '--windowed', '--single-window',
    '--resolution', '2560x1440', '--max-fps', '20', '--log-file', ('"{0}"' -f $log),
    '--', ('"{0}"' -f $output)
)
if ($Role) { $cmdLine += $Role }
$original=@{}
try {
    foreach ($name in 'APPDATA','LOCALAPPDATA','TEMP','TMP') {
        $original[$name]=[Environment]::GetEnvironmentVariable($name)
        [Environment]::SetEnvironmentVariable($name,$folder)
    }
    $job=Start-Process -FilePath $engine -WorkingDirectory $folder -ArgumentList $cmdLine -WindowStyle Hidden -PassThru -Wait
} finally {
    foreach ($name in $original.Keys) {
        [Environment]::SetEnvironmentVariable($name,$original[$name])
    }
}
if (Test-Path -LiteralPath $log) { Get-Content -LiteralPath $log -Encoding UTF8 }
if ($job.ExitCode -ne 0) { throw "Portrait rendering failed ($($job.ExitCode))" }
Write-Output $output
