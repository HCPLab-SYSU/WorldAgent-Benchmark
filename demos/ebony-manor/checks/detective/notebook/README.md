# 原生案件簿验收

性能对照使用同一份 `frames.json` 和同一份 [bench.gd](bench.gd)。在下方样本生成后、还原环境前，把 `verify.gd` 的脚本路径换成 `bench.gd` 即可读取 `NOTEBOOK_BENCH`。基准只在内存中生成 128 条笔记，计时包含首屏创建，不修改任何实际案卷。首轮预热，后三轮采样。分别比较同步分派、含布局帧的总耗时、节点数和末条可达性。

从游戏项目目录运行。使用 Godot 4.5.1 的控制台版，将 `$env:GODOT` 设为该程序的完整路径。以下命令在当前 PowerShell 会话内暂时隔离存档和输出目录，结束时还原原有环境变量。

```powershell
$work = Join-Path ([IO.Path]::GetTempPath()) ("ManorNotes-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $work | Out-Null
$previous = $env:EBONY_WORK, $env:APPDATA, $env:LOCALAPPDATA
try {
    $env:EBONY_WORK = $work
    $env:APPDATA = $work
    $env:LOCALAPPDATA = $work
    python -B -X utf8 checks/detective/notebook/fixtures.py "$work/frames.json"
    if ($LASTEXITCODE) { throw "生成公开样本失败" }
    & $env:GODOT --headless --audio-driver Dummy --path game --script ../checks/detective/notebook/verify.gd
    if ($LASTEXITCODE) { throw "案件簿验收失败" }
} finally {
    $env:EBONY_WORK, $env:APPDATA, $env:LOCALAPPDATA = $previous
}
```

若需核对画面，将上面的 `--headless` 改为 `--windowed --single-window --position -4200,-3000 --resolution 1600x900`。图像保存在 `$work`，部分含结案剧透，请勿随游戏发布。

样本从全新案卷按正常操作取得，包含 105 份材料的长篇路线、快案、真实存档回看和分支。条件判定使用进程内协议替身，无需联网或密钥。Godot 只加载玩家有权查看的投影，按页验证证据筛选、角色、笔记、线索定位、复查、证词回响、因果追溯、重查确认及回看隔离。该脚本直接触发控件信号，实际视口输入和内核联通另见[完整流程检查](../flow/README.md)。
