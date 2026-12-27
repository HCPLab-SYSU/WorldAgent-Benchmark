# 原生侦探篇 · 八章界面与存档复核

从游戏项目目录运行。需要 Python 3.11+。源码检查使用 Godot 4.5.1 控制台程序，发行检查直接使用已经解压的程序及其配套内核。每次都在输出目录下新建独立的用户目录和空白案卷。测试只用离线模式，音频设备为 Dummy，不控制操作系统鼠标。

## 三条互补路线

```powershell
# 首章全套谜题、断点恢复与进程重开
python -X utf8 checks/detective/flow/run.py --godot "$env:GODOT" --through 1 --all-lines --restart

# 八章主线，换选证据，经由现场标记、线索和地图调查
python -X utf8 checks/detective/flow/run.py --distribution ".\dist" --alternate --navigation --restart

# 八章全查，携随包社区故事，检查每一句现场文字和最终回响
python -X utf8 checks/detective/flow/run.py --distribution ".\dist" --story --all-lines --restart

# 在终审故意引用一份不充分的材料，然后从复核页返回改正
python -X utf8 checks/detective/flow/run.py --distribution ".\dist" --optional --ending F9 --revise
```

发行版路径需直接包含 `EbonyManor.exe`、`EbonyManor.pck` 和 `runtime/ManorKernel.exe`。可用 `--output` 指定外部工作目录，默认使用本机临时目录。单独指定 `--optional` 可全查基础故事。`--story` 自动开启全查。未加 `--all-lines` 时会验证开场控制并跳过其余对白。未加 `--navigation` 时通过「行动清单」进入调查和相邻房间。

可用 `--ending F1` 至 `--ending F9` 选择对应的基础案件验收路线。这个编号只供测试程序选择调查步骤和复核预期结果。游戏和内核仍只接收逐项行动。F3 检查错指，F4 和 F5 检查两次举证不足时门闩对结局的影响，F6 在第五章提前结案。其余完整路线可加 `--revise` 检验第一次举证不足后修改并成功结案的流程。

## 复核依据

1. `itinerary.py` 在单独的新局上依据公开的线索与地图选择下一步。检查程序用题目校对记录把玩家动作翻译成控件点击序列，故意在第一道刻度题答错一次，检查重试不会消耗案内时间或授予材料。发行包不需要这套脚本。
2. `run.gd` 加载正式主场景。外部脚本按控件元数据定位当前可见按钮，用 `pointer.gd` 在 Godot 视口投递鼠标运动和按下、松开事件。长列表会先滚动到目标。出现遮挡、禁用、点击未命中或画面状态偏离计划时，测试停止。
3. 取得两份材料后，脚本建立一条假设，回看抵庄时的空卷，并从开局另开分支。回看和分支不能泄露后来取得的证据和笔记。载入原档后应保留这条假设，随后用界面删除。开启 `--restart` 时，还会在本轮终点关闭程序并重开验证。
4. 退出后，脚本以只读方式打开新局数据库，对照每步实际提交，使用已冻结的规则从初态复算事件、世界和公开投影。遇到异常退出、脚本错误、警告、存档不一致或缺少验收回执时，测试失败。

成功记录在 `report.json`，每步进度在 `progress.jsonl`，界面异常可查看 `received.json` 和 `game.log`。输出目录另有临时案卷与包含解谜操作的 `route.json`，均应留在仓库和发行包之外。

这项检查使用无头视口。`--all-lines` 会按「下一句」检查排版后的文字与公开台词是否一致，无法判断真人阅读时长、交互难度、三维构图与声音效果。实际游玩观感需单独验证。
