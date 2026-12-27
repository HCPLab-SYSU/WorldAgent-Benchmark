# 大厅陈设

`game/scenery/hall.gd` 用大厅本地米制坐标。先将实例加入场景树，再调用一次 `setup()`。每帧调用 `update_view(sides, powered, seconds, local_lights)`。传入仍可见的墙面编号、供电状态和主时钟换算后的演出秒数。全馆剖面与户外视角将第四个参数置为 `false`，关闭两盏台灯和火炉的局部光源，保留灯罩和炉焰本身的显色。北墙是 0，东墙是 1，南墙是 2，西墙是 3。西墙包含壁炉、炉火、挂画、书柜和胸像，北墙包含帘幕与座钟，东墙包含椭圆镜。两盏电灯的光源与灯罩同步断电。炉火和火光强度仅按传入的秒数采样，暂停、倒放、跳时不会积累相位。镜面采用凸面金属材质。

## 复建

使用包含 bpy 4.5.3 的 Python。先检查 `game/art/salon`，在游戏项目目录执行下列命令。导出的米制 GLB 位于 `game/scenery`。导出过程把同一件家具的子部件合并，按材质分面。

```powershell
python -B tools/scenery/concert.py
python -B tools/scenery/salotto.py
python -B tools/scenery/folios.py
python -B tools/scenery/drapes.py
python -B tools/scenery/looking_glass.py
```

钢琴、桌具、坐凳、摆件、书架、书册、植物、帘幕和镜框由本目录几何脚本构建。`atelier.py` 从项目原有的 `salon.glb` 与 `sofa.glb` 读取木纹、织物、地毯和皮革法线。炉架、沙发、扶手椅、画框、座钟、胸像与花瓶直接读取项目已有 GLB。素材来源及许可见 [项目清单](../../licenses/CREDITS.md)。剧中不提供新案件线索，不改写回放事件。

## 检查

在独立副本用 Godot 4.5.1 运行 `godot --headless --audio-driver Dummy --path game --script ../checks/scenery/hall.gd`。检查脚本统计三角面，验证重入、显隐、台灯供电、剖面光源、暂停和倒放时的炉火参数，再沿实际回放的大厅进出段采样。它只比较角色中心与陈设投影的间距。衣物轮廓、镜头遮挡、着色器与光照需要在集成的 Forward+ 画面里检查。
