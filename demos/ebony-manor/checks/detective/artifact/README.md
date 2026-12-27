# 实物复验台检查

八件物证均在 Godot 中程序化建模，旋转的是独立观察台内的几何体。上层负责选择题面，台内只读取本次调查的公开任务，提交的选项数组由案件内核验证。

- [铜座、样杯](../../../game/detective/artifact/service.gd)使用旋制剖面，杯口在负 X 一侧留缺釉，杯耳在正 X 一侧。
- [旧靴](../../../game/detective/artifact/leather.gd)按足弓和靴筒的截面放样。翻到底面后靴尖自动朝上。
- [铜铃、钥匙、把手](../../../game/detective/artifact/metal.gd)的磨痕、点记和纤维分别固定在铃口内侧、背面、握杆下方。
- [封签轮、样书](../../../game/detective/artifact/print.gd)用凸起字模和实体穿线。旋转轮面、观察左侧书脊时注意图形次序与孔位。
- [几何和材质](../../../game/detective/artifact/atelier.gd)沿用原庄园摄影台的基础工艺及项目木纹，程序生成旧化细节。相同网格、相同材质的重复细件合批绘制。

## 操作

左键拖动翻转，右键平移，滚轮以光标为中心缩放。方向键微调，数字 1 至 6 依次切换正面、背面、俯视、底面、左侧和右侧。双击模型或按 Home 归位。换光位可以对照表面反光。需要文字说明时，打开近观笔录并切换观察面。

## 离线复验

从游戏项目目录启动 PowerShell。用 `$env:GODOT` 指向 Godot 4.5.1 的控制台程序。下面两条命令各自使用独立临时目录，并输出结果路径。

```powershell
.\checks\detective\artifact\run.ps1 -Engine $env:GODOT
.\checks\detective\artifact\run.ps1 -Engine $env:GODOT -Render -AllAngles
```

第一条使用 headless 检查实际公开题面、容器尺寸、鼠标旋转与放大、六个预置角度、换光与笔录、草稿恢复、鼠标逐项作答并提交、提交内容和历史只读。第二条需要 Windows 图形环境，在屏幕外的独立 1600 × 900 窗口中渲染，并把检查画面写入临时目录中的 `stills`。检查脚本使用任意输入核对提交协议，画面中的选择不代表解题答案。实物对应的实际通关判定由整局检查覆盖。

