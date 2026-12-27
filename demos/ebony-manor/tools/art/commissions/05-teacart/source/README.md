# 05-teacart · 重建说明

本工位为双层深色胡桃木黄铜茶车。扶手在 −X 端；原点是外包围矩形中心，Y 最低点为 0，正面为 +Z（Blender 建模使用 Z 向上、−Y 正面）。GLB 素材包含两幅原创程序纹理，不需要额外贴图文件。GLB 是静态资产，无灯光/相机。

从 PowerShell 使用 Blender 4.5.3 LTS 的 bpy Python（要求 NumPy）：
```powershell
& 'python' .\source\build.py
```
脚本以自身目录定位工位，写入 `delivery/`、`scratch/` 和 `preview/`，不改游戏工程。若只需要 GLB 和 JSON，可设置 `$env:TEACART_GEOMETRY_ONLY='1'`。纹理系确定性数学程序，无外部下载。

预览由 Blender 重新导入交付 GLB 后离线渲染：正面、斜俯视、背面及托盘近景。渲染用三线程；棚灯及背景仅预览用。玻璃使用一个带折面与局部透射的壳体，无 alpha 混合，最终反射和折射以项目 Forward+ 室内照明复核为准。

## Godot 独立结构复核

`godot_check.gd` 是独立验证脚本，不是游戏代码。在空白临时 Godot 项目中以 `--headless --audio-driver Dummy --path <临时项目目录> --script <godot_check.gd> -- <asset.glb>` 运行。Windows Godot 4.5.1 实测直接加载 GLB：1 个网格、18 个面组、118,434 三角面；AABB 尺寸 1.296767 × 1.102 × 0.515 m（X/Y/Z），最低 Y = 0。无生产场景及灯光的真实上机截图。

Godot 4.5.1 本机实测瓶身透明模式为禁用、折射为 false，使用不透明的琥珀切面降级，不会引入 alpha 排序问题。GLB 保留 KHR_materials_transmission 给支持该扩展的预览器；生产项目若要真实透射，需集成阶段自行复核。
