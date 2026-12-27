# 03-range · 可重建原始文件

Blender Python 4.5.3 LTS + NumPy，无外部输入。不需要打开窗口。

在 PowerShell 中切换到 `03-range` ，运行：

```powershell
$env:OMP_NUM_THREADS='2'
$env:OPENBLAS_NUM_THREADS='2'
$py='python'
& $py .\source\build_range.py
& $py .\source\render_delivery.py
```

- `build_range.py` 按毫米尺度构建装配、倒角、旋压轮廓、铜壶空心流口、同心可拆炉圈、刻度和门面零件，程序生成 1K PBR 图；将固定部件合并为单个静态节点，导出自包含 GLB；直接实测 GLB accessor 数据及贴图嵌入、场景节点变换。
- `render_delivery.py` 另开空场景重导入 GLB，对实产物做三个离线棚拍视角。可传 `01-front` 等视角名只重渲染一张。
- `scratch/` 只含可再生的 PBR 中间图片；不需要作为原料分发。
- 厚铸铁为黑蓝珐琅感上光，白锡内衬与铜外壁分离；黄铜与铜配件故意有清洁磨亮面和暗化触痕。
- 独立材质 `Ash_Emissive_Alone` 可由集成端替换，不包含灯光和动画。安装、正式场景图像、灯光和状态均留给集成。

## 集成复核

- 样片对照侧重低机位仍可读的镶铜轮廓、斜俯视的灶面分区，以及不同粗糙度在冷暖反射下保持分离。对比使用 Windows 第二版 01-Salon、02-Group、06-Conversation 的原始截图，不取用其中的素材。
- GLB 一节点、17 材质面组、153,768 三角面，含炉体和三件独立制式锅具；比 12 万建议值偏高，但保留了近景下的铰链、空心壶嘴、涨缝、螺钉、轮廓倒角。磁盘约 35.81 MiB，27 张内嵌 PNG。无压缩 GLTF 扩展依赖。
- 孤立 Godot 4.5.1 headless 使用本工位 `check_delivery.gd` 和 `GLTFDocument` 做读入、网格和切线验收，返回一节点、17 面组、153,768 三角面，AABB 起点 (-1.225, 0, -0.560)，尺寸 (2.45, 1.58, 1.12) m。未运行或修改正式游戏；最终 Forward+ 灯光效果由主控在安装场景确认。
