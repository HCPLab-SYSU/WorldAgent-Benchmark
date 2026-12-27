# 调查场地与特写复核

在工程根目录运行，沿用第一阶段的隔离启动器。将 `$env:GODOT` 指向 Godot 4.5.1 Windows 控制台程序。以下脚本仅构造本地演示投影，无需启动存档服务或配置模型。

```powershell
. ./checks/cinema/runner.ps1
Invoke-EbonyScene ./checks/detective/scenery/inserts.gd CPU
Invoke-EbonyScene ./checks/detective/scenery/inserts.gd Frames -Size 1280x720
```

第一条检查十四区已登记的道具锚点与镜头参数，校验大厅快钟、挂灯、落闩、总机亮灯、机械试键复位、钢琴键与指尖接触，以及退出后恢复原钢琴和钟表。后一条还在离屏窗口拍摄三维现场，分组保存 `sheet-*.png` 与单张图片。每页顺序见同目录的 `player.log`。

只查个别机位时可以用以下形式。

```powershell
Invoke-EbonyScene ./checks/detective/scenery/inserts.gd Frames -Size 1280x720 -Settings @{
    EBONY_SAMPLE='H-clock,H-glove-chord,H-glove-score,S-blue,G-test,Y-plate,A-cuff'
}
```

道具模型只表现可见对象，证据编号、证言原文和答案留在各自的案卷与规则流程。实际游戏另有对白和界面占位，专题取景不验证翻页、解题或存档。改动演奏时还应复核 [音画接触](../sound/contacts.gd)。
