# 窗外雪景

`game/snowglass/` 是 Windows 原生 Godot 4.5.1 Forward+ 窗景模块。会客室的三扇窗组装为一个网格，按摄像机穿过玻璃的视线采样远山、雾林、四层落雪松树与三层飘雪。窗外景观只用来表现环境，不提供人物线索。窗外独立庭院由外景模块负责。

## 来源

- `spruces.webp` 是本项目原创的程序纹理。以固定种子分支绘制树干、积雪枝条和针叶。在独立目录用 Godot `Image` 生成无损 WebP，无网络依赖。资源按项目规则存入 Git LFS。
- `game/art/winter.hdr` 来自 [Poly Haven 的 Snowy Forest](https://polyhaven.com/a/snowy_forest)，按其 [CC0 说明](https://polyhaven.com/license) 使用。材质共享室内灯光系统传入的纹理，不重复下载或载入。

## 运行边界

会客室在局部坐标中构建西面三扇窗。调用 `setup(hdr)` 后用 `update(camera, seconds, day, storm)` 同步。摄像机方向和透视从当前帧视图矩阵取得，`seconds` 是已换算的演出秒数。随机种子和动画计算只由位置与演出时刻决定。暂停、倒放和拖动不会另外推进天气。风雪结束后只保留积雪、树影与薄雾。室内断电不熄灭自然光。

首层在房间构建后调用一次 `bind_room(room, parts)`，从普通玻璃的材质编号 33 提取带方向、UV 的表面。房间遮挡更新后调用 `display_ground(id, seconds, day, storm)`，只显示当前房间可见墙上的玻璃，其他房间及全馆剖面沿用低成本背景。独立的首层玻璃平面也可使用 `material()`，其法线应面向室内，关闭阴影投射。

## 重建与复核

在隔离目录下运行本项目的原生 Godot 工具链。下列变量分别指向 Godot 控制台程序、仓库、独立的游戏项目副本、仓库外的输出目录。离屏运行请沿用本地隐藏启动工具。脚本需要 Vulkan Forward+，不能用无图形模式检查画面。

```powershell
& $Godot --headless --path $Copy --script "$Repo/tools/snowglass/spruce_atlas.gd" -- "$Copy/snowglass/spruces.webp"
& $Godot --path $Copy --audio-driver Dummy --windowed --position "-3700,-2400" --resolution 56x56 --script "$Repo/checks/snowglass/review.gd" -- $Output
```

`review.gd` 在副本中检查飘雪是否局限于玻璃、回到同一秒画面是否一致、风雪结束后是否静止。对首层普通窗核查实际材质与合批的顶点数、切换房间时最多一组玻璃可见、转到背面或全馆视角后不悬浮。输出截图和日志只放在仓库以外。

