# 快案原生交互验收

在游戏项目目录用 Python 3.11 及以上运行。脚本默认按顺序运行全部快案路线。单独查看一条路线时，在命令后附加 `--routes G`。验收需要 Godot 4.5.1 控制台程序，或完整解压的 Windows 发行包。

```powershell
python -B -X utf8 checks/detective/short/run.py --godot "$env:GODOT"
python -B -X utf8 checks/detective/short/run.py --distribution ./dist
python -B -X utf8 checks/detective/short/run.py --distribution ./dist --routes F8 --frames
python -B -X utf8 checks/detective/short/run.py --distribution ./dist --routes G D1 --unconfigured
```

检查程序会建立临时用户目录和本地存档，默认使用无窗口视口、静音驱动和离线规则。加上 `--frames` 后，Windows 会在屏幕外的独立窗口绘制一组 1600 × 900 的实际画面，保留到同一份验收目录。它从调查主菜单开案，依次点击现场行动、移动确认、等候目标、举证、被指认人和最终复核。等待路径 `D` 还会实际拖动分针、按方向键调节时刻，核实提交前调查进度未改变。指认时会中途查阅案卷，再返回修改陈述。每条路线结案后，打开调查足迹回看抵庄时刻，核对当时没有后续材料和可提交的行动，再回到本局结案页。最后从 SQLite 读取实际记录，核对提交参数并重新推演。

- 全部路线覆盖经典六区和全庄园，涉及十四处地点、内置行动、八种基础结局和附加的社区结局。
- `F8` 检查内置支线的核验与封存，`letter` 检查随附故事的额外行动和结案处置。
- `sleeve` 检查转述材料，`wings` 检查材料列表滚动，`yard` 检查备用油，`retry` 检查陈述未被采信后的继续调查。另有管家交班、挂灯、守门和跨午夜等候的路径。

加上 `--unconfigured` 可选择联网模式但不配置服务，验证请求缺少连接时会本机回退。未配置的检查不会发送外部请求。

可用 `--output` 指定验收记录的父目录。每次运行均新建子目录。查看 `report.json` 获取结果，`progress.jsonl` 保留逐步观测，`game.log` 记录程序异常。这些记录包含案情与结局，请留在发行包之外。无窗口脚本不能判断画面构图、声音效果或真实联网体验。
