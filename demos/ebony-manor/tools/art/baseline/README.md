# 会客室原生资产配方

这里保存会客室的离线 Blender 造型源文件。游戏直接使用 [game/art/salon](../../../game/art/salon) 的 GLB。近景灯位、三维演员与交谈动作由游戏模块管理。资产说明见 [CREDITS](../../../licenses/CREDITS.md)。

## 重建房体

在 PowerShell 中从游戏项目目录运行，Python 需带有 bpy 4.5.3 与 NumPy。EBONY_STUDIO 指向外部素材缓存，EBONY_DEST 是独立的试制输出目录。房体用到 carpet1.jpg 和 polyhaven 中五组纹理。每组有 Diffuse 和 nor_gl 两张 JPG，命名如 `dark_wood_Diffuse.jpg`。五个素材为 dark_wood、lacquered_cherry_wood、herringbone_parquet、plaster_grey_04、quatrefoil_jacquard_fabric。原料与开放馆藏链接均见许可清单。

```powershell
$env:EBONY_STUDIO = 'X:\ArtCache\manor'
$env:EBONY_DEST = Join-Path $env:TEMP 'ManorSalon'
python tools/art/baseline/winter_room.py
python tools/art/baseline/props.py
python tools/art/baseline/leather/chesterfield.py
python tools/art/baseline/leather/audit.py
python tools/art/baseline/hearth/build.py --install
```

- winter_room.py 输出 salon.glb。FLOOR、WEST、NORTH 前缀决定切墙时哪些节点一起隐藏。东墙、南墙、吊顶和回廊由 tools/art/estate/architecture/landing.ts 建立。
- props.py 输出 furniture.glb，书柜上的书册和花瓶跟随北墙。沙发与扶手椅由 leather 的几何和皮纹生成器制作，壁炉、炉排、烛台和座钟由 hearth 制作。
- collect.py 按资产名重新组装指定的 Poly Haven glTF。输出在外部缓存的 polyhaven 目录。第三方资产的离线成品已经版本化，日常开发不必再次访问网络。
- portrait.py、fitting.py、accessories.py、faces.py 和 survey.py 是三位主演的底模处理资料。原人体和头部素材缓存没有随游戏分发。正式演员的裁剪校验与输出请见 [leading](../leading/README.md)，最终绑定另由 tools/hero、tools/company、tools/face 完成。

工作副本包含使用成品所需的全部文件。高分辨率原片、中间雕刻文件和试拍图片留在外部缓存。

