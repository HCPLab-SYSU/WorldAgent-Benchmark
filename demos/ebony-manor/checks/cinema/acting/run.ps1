param([Parameter(Mandatory)][string]$Engine, [Parameter(Mandatory)][string]$Output)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath "$PSScriptRoot/../../..").Path
$stage = Join-Path ([IO.Path]::GetFullPath($Output)) ('cast-' + [guid]::NewGuid().ToString('N'))
if ($stage.StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase)) {
    throw '请选择仓库外的测试目录。'
}
$game = Join-Path $root 'game'
foreach ($folder in 'app','local','data','manor','art/people','cinema') {
    New-Item -ItemType Directory -Force -Path (Join-Path $stage $folder) | Out-Null
}
Copy-Item -LiteralPath "$game/actors","$game/world" -Destination $stage -Recurse
Copy-Item -LiteralPath "$game/cinema/acting","$game/cinema/performance.gd" -Destination "$stage/cinema" -Recurse
Copy-Item -LiteralPath "$game/data/story.json" -Destination "$stage/data"
Copy-Item -LiteralPath "$game/manor/props.gd" -Destination "$stage/manor"
Copy-Item -Path "$game/art/people/*_rig.glb" -Destination "$stage/art/people"
Copy-Item -LiteralPath "$PSScriptRoot/verify.gd" -Destination $stage
'config_version=5' | Set-Content -LiteralPath "$stage/project.godot" -Encoding ascii
$app, $local = $env:APPDATA, $env:LOCALAPPDATA
try {
    $env:APPDATA = "$stage/app"
    $env:LOCALAPPDATA = "$stage/local"
    $flags = @('--headless','--audio-driver','Dummy','--script','res://verify.gd','--log-file','cast.log','--quit-after','300')
    $job = Start-Process -FilePath $Engine -ArgumentList $flags -WorkingDirectory $stage -WindowStyle Hidden -PassThru -Wait
    $log = Get-Content -LiteralPath "$stage/cast.log" -Encoding utf8
    if ($job.ExitCode -ne 0 -or ($log -match 'SCRIPT ERROR|^ERROR:') -or !($log -match '^Cinema acting: 13 actors, 13 voices, 0 errors$')) {
        $log | Select-Object -First 22
        throw "电影表演检查失败，请检查 $stage/cast.log"
    }
    $log -match '^Cinema acting:'
} finally {
    $env:APPDATA, $env:LOCALAPPDATA = $app, $local
}
