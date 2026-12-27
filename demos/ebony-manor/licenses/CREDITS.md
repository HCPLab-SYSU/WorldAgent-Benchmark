# 乌木庄园 · 雪夜回响 · 资产与授权清单

## 三位成年角色

会客室三位演员沿用《冬日来客》的原生造型基础，在 Blender 4.5.3 中组装头部、服饰和道具，经过二次裁片、骨骼绑定和表情制作。另十位角色见 [演员来源](CAST.md)。本版肖像从游戏三维演员离屏拍摄。第三方作者的原始制作过程未独立核实。

| 角色 | 服装和身体来源 | 头部及面部形变来源 |
|---|---|---|
| 侦探 | [Mint / Man in Trench Coat](https://mint.gg/free-3d-models/man-in-trench-coat) | Business_Male_01 |
| 钢琴师 | [Mint / Woman in Evening Gown](https://mint.gg/free-3d-models/woman-in-evening-gown) | Female_Adult_07 |
| 管家 | [Mint / Butler Character](https://mint.gg/free-3d-models/butler-character) | Male_Adult_03 |

- 三个 Mint 下载页标明 GLB 文件按 [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) 发布。取用的是可下载三维资产，没有提取其他游戏的数据。
- [Microsoft Rocketbox 原始文件](https://github.com/microsoft/Microsoft-Rocketbox/tree/0943055db6ec570bcef9f2c8b41c9e5467c808f9/Assets/Avatars) © 2020 Microsoft，MIT 许可，全文见 [LICENSE-ROCKETBOX.md](LICENSE-ROCKETBOX.md)。用对应的 facial FBX、head_color 和 opacity_color 重新布置面部与头发。参考了 [ch-bas 的资产索引](https://github.com/ch-bas/rocketbox-threejs)，成品不依赖其代码或转换文件。
- 自制部分包括衣领修整、眼镜、围巾、别针、提箱、珠链、胸针、耳坠、茶杯与杯碟。侦探携带的提箱和服装颜色属于本次演出设计。游戏采用本项目制作的骨架、步态和动作。

## 会客室

- 自建图书室、墙体线脚、窗帘、书架和书本、桌上摆设、灯具、大理石壁炉、沙发与扶手椅。炉火由本地着色器绘制。
- [Poly Haven](https://polyhaven.com/license) 的 CC0 材质与环境使用 [拼花木地板](https://polyhaven.com/a/herringbone_parquet)、[深色木材](https://polyhaven.com/a/dark_wood)、[漆木](https://polyhaven.com/a/lacquered_cherry_wood)、[灰泥](https://polyhaven.com/a/plaster_grey_04)、[提花织物](https://polyhaven.com/a/quatrefoil_jacquard_fabric)以及[雪林 HDRI](https://polyhaven.com/a/snowy_forest)。
- 同站 CC0 模型包括[装饰画](https://polyhaven.com/a/fancy_picture_frame_01)、[茶几](https://polyhaven.com/a/gothic_coffee_table)、[国际象棋](https://polyhaven.com/a/chess_set)、[座地钟](https://polyhaven.com/a/vintage_grandfather_clock_01)、[玄关桌](https://polyhaven.com/a/ClassicConsole_01)、[花瓶](https://polyhaven.com/a/antique_ceramic_vase_01)、[石膏像](https://polyhaven.com/a/marble_bust_01)、[绿植](https://polyhaven.com/a/potted_plant_02)、[行李箱](https://polyhaven.com/a/vintage_suitcase)。经 Poly Haven API 取得公开 glTF 并将分散的二进制和贴图打包。
- 地毯采用大都会艺术博物馆开放的 [Indo-Persian carpet with medallions，DP265209](https://commons.wikimedia.org/wiki/File:Indo-Persian_carpet_with_medallions_MET_DP265209.jpg)，CC0。仅使用材质与 UV 映射，地毯边缘流苏为独立几何。

## 建筑与陈设

- 庄园外立面、室内建筑、灯具、吊顶、家具、机房、冬季园林和天气由项目制作。纹理与绘画采用开放馆藏和授权材质，逐项列在 [表面装饰原料](DECOR.md)。
- Dot 协作组完成 [乌木写字台](dot/01-bureau.md)、[留声机](dot/02-gramophone.md)、[炉灶](dot/03-range.md)、[打字机](dot/04-typewriter.md)、[茶车](dot/05-teacart.md) 和 [缝纫机](dot/06-sewing.md)。界面图录直接拍摄自对应模型。各制作说明中的工位相对路径指向开发仓库，发行包中只附成品和许可信息。

## 动作与声音

- 持箱步态的动作量程参考 [Utah MeLLO 数据库](https://github.com/nluttmer1/MeLLO-Data-Library/tree/ea82019e6093b85311b2c5e4865760a5d0945ce6/Data%20Library)，© 2025 Nathaniel G. Luttmer、Nathan I. Baum、Josue Flores-Gonzalez、John M. Hollerbach 和 Mark A. Minor。[原始许可](https://github.com/nluttmer1/MeLLO-Data-Library/blob/ea82019e6093b85311b2c5e4865760a5d0945ce6/LICENSE.txt)采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。项目从公开记录计算相位与幅度，调整程序步态。原始动捕数据未随游戏分发。
- 夜曲《雪下》、风雪、炉火、走时、发电机、继电器、不同地面脚步与界面提示音均由项目离线合成。
- 剧情放映的 13 位出镜角色与唱片中的薇拉均有中英文合成配音。两版各使用 324 条录音。模型、预设音色与台词复用见[中英文对白与音色来源](CINEMA-VOICE.md)。
- [配乐《窗上的霜》与动作拟音](CINEMA-MUSIC.md)和[窗雪、炉火与厨房蒸汽](CINEMA-AMBIENCE.md)均由项目合成。说明中的脚本路径相对于源码仓库，游玩时无需安装制作工具。
- 文字由操作系统字体呈现。安装包不含 Windows 字体文件。
- 故事取材于 World Agent 的 `manor_night` 零干预观察记录。剧情放映的对白、译文、调查与推理为本作改编，手记引用剧中台词。会客室试演台词和陈设说明为本作撰写，均与原案观察记录分开。

## 运行时

使用 [Godot 4.5.1](https://godotengine.org/download/archive/4.5.1-stable/) 非托管 Windows x86-64 发行模板。引擎属于 Godot Engine contributors 及其他著作权人，详见 [GODOT-LICENSE.txt](GODOT-LICENSE.txt) 和 [GODOT-COPYRIGHT.txt](GODOT-COPYRIGHT.txt)。

