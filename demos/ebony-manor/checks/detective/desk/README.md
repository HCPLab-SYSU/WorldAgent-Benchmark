# 侦探入口与设置验收

在工程根目录使用 Godot 4.5.1 控制台程序。以下命令为本次运行创建独立目录，存档和导出示例只写入该目录。请使用新的 PowerShell 会话，避免把测试用的环境变量带到日常启动器。

```powershell
$work = Join-Path $env:TEMP ("EbonyDesk-" + [guid]::NewGuid().ToString("N"))
$env:APPDATA = Join-Path $work "roaming"
$env:LOCALAPPDATA = Join-Path $work "local"
New-Item -ItemType Directory -Path $env:APPDATA, $env:LOCALAPPDATA -Force | Out-Null
$env:EBONY_PYTHON = (Get-Command python.exe).Source
& $env:GODOT --headless --audio-driver Dummy --max-fps 120 --path ./game --script (Resolve-Path ./checks/detective/desk/smoke.gd).Path -- "--detective-data=$work/data"
```

检查程序通过 Godot 控件的鼠标事件和本机 JSONL 子进程完成开局、配置与重载。预设仅验证本地表单，实际提交的是无密钥的回环地址，不会调用模型。运行结束应打印 `PASS: native desk`，进程正常退出。可在有窗口的隔离验收中指定此前不存在的 `--desk-output=<绝对路径>` 保存界面截图，示范状态使用模拟回执。

- 从侦探标题和暂停菜单进入调查指南，返回后检验原页面。
- 核对模型预设与请求上限，切换地址时清空密码框，检查撤销不会恢复旧密钥。确认未配置的会话清除预算和最近一次状态。
- 开启长篇随附故事、计时、全庄园快案内置支线和随附故事，再建立经典六区案卷，检查三份存档相互独立。验证 UTF-8 BOM、跨版本和超限文件的导入处理。
- 进入真实历史回看分派器再返回，确认当前案卷、模式和传给镜头与音频的数据未受覆盖。镜头与音频接收器为测试替身。
- 检查导出的计时 JSON 只包含章节用时汇总，验证取消清除和确认清除两条路径。文件读写使用隔离路径，不接管玩家的原生文件选择器。
- 本机朗读开关以可用、不可用两种状态检查，不播放声音。
