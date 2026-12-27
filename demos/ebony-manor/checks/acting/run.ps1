param([Parameter(Mandatory)][string]$Engine, [Parameter(Mandatory)][string]$Output)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath "$PSScriptRoot/../..").Path
$stage = Join-Path ([IO.Path]::GetFullPath($Output)) ('acting-' + [guid]::NewGuid().ToString('N'))
if ($stage.StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase)) {
    throw '请选择仓库外的独立测试目录。'
}
$game = Join-Path $root 'game'
foreach ($folder in 'app','local','data','manor','art/estate','art/people') {
    New-Item -ItemType Directory -Force -Path (Join-Path $stage $folder) | Out-Null
}
Copy-Item -LiteralPath "$game/actors","$game/world" -Destination $stage -Recurse
Copy-Item -LiteralPath "$game/data/story.json" -Destination "$stage/data"
Copy-Item -LiteralPath "$game/manor/props.gd" -Destination "$stage/manor"
Copy-Item -LiteralPath "$game/art/estate/manor.json" -Destination "$stage/art/estate"
Copy-Item -Path "$game/art/people/*_rig.glb" -Destination "$stage/art/people"
Copy-Item -LiteralPath "$PSScriptRoot/replay.gd" -Destination $stage
'config_version=5' | Set-Content -LiteralPath "$stage/project.godot" -Encoding ascii
$app, $local = $env:APPDATA, $env:LOCALAPPDATA
try {
    $env:APPDATA = "$stage/app"
    $env:LOCALAPPDATA = "$stage/local"
    $flags = @('--headless','--audio-driver','Dummy','--script','res://replay.gd','--log-file','acting.log','--quit-after','1200')
    $job = Start-Process -FilePath $Engine -ArgumentList $flags -WorkingDirectory $stage -WindowStyle Hidden -PassThru -Wait
    $log = Get-Content -LiteralPath "$stage/acting.log" -Encoding utf8
    if ($job.ExitCode -ne 0 -or ($log -match 'SCRIPT ERROR|^ERROR:') -or !($log -match '^Acting: \d+ poses, 0 errors$')) {
        throw "表演检查失败，请检查 $stage/acting.log"
    }
    $log -match '^(Acting:|Speech )'
} finally {
    $env:APPDATA, $env:LOCALAPPDATA = $app, $local
}
