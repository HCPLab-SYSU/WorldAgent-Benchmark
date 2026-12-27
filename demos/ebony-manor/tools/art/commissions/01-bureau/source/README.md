# 01-bureau · 原创乌木双柜写字台

在 Windows PowerShell 中，从工位根目录运行：

```powershell
& 'python' '.\source\build_bureau.py'
```

使用 bpy 4.5.3 / NumPy；脚本生成全部网格、饰条、五张反照率图和三张切线法线图、GLB、基于导出文件实测的 JSON 及四张离线 Cycles 查验图。加入 `--no-preview` 仅重建 GLB 和元数据。读写都以脚本所在工位为根，渲染固定双 CPU 线程。需要重渲染单角度时可另加 `--view=02-oblique`。Blender 为 Z 轴向上，脚本参数以 glTF 的 Y 轴向上、+Z 正面记述。导出物材质合批，不含预览摄影布景，桌屉和随附道具不做交互。灯罩材质名为 `electric_shade`，灯泡中心数据在元数据中。

## 结构复核

实际交付的 GLB 可由 Godot 4.5.1 的 `GLTFDocument` 在隔离无声、无窗口环境读取，19 个网格面组，115,722 个三角面，原点与包围盒符合约定，包含顶点法线及单独的 `electric_shade` 材质。台面高 0.864 m，最高 1.559 m。预览是 Blender Cycles 棚拍，不代替游戏现场 Forward+ 灯光采样及碰撞验收。
