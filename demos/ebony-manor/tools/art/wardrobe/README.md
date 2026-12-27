# 乌木庄园 · 离线服装工坊

本目录把十名演员的授权身体、头部和配件加工成可供绑定的静态 GLB。材料来源见 [演员授权](../../../licenses/CAST.md) 及 [逐文件清单](sources.json)。三位主演的原料列入审计，不由这个服装导出脚本重建。

## 工具与目录

本轮使用 Python 3.11、bpy 4.5.3 和 NumPy 1.26.4。在游戏项目目录运行以下 PowerShell 命令。所有输入、缓存、GLB 和预览图都输出到工作树外。已配置好依赖的环境可以跳过安装。

```powershell
$qa = Join-Path (Split-Path -Parent $PWD.Path) 'EbonyQA'
$env:EBONY_SOURCES = Join-Path $qa 'inputs'
$env:EBONY_FITTINGS = Join-Path $qa 'wardrobe'
$venv = Join-Path $qa 'bpy'
py -3.11 -m venv $venv
$py = Join-Path $venv 'Scripts/python.exe'
& $py -m pip install 'numpy==1.26.4' 'bpy==4.5.3'
```

`EBONY_SOURCES` 含 `candidates/*.glb` 和 `rocket/<头像 ID>/*`。已有原料时直接指定对应目录。更换源资产或导出设置时，选择新的 `EBONY_FITTINGS`，避免复用旧的中间纹理。运行游戏无需 Python、Blender 或外部链接。

## 获取、核验和加工

```powershell
$w = 'tools/art/wardrobe'
& $py "$w/sources.py" --fetch
& $py "$w/sources.py"
& $py "$w/cut.py"
& $py "$w/inspect_fit.py"
```

- `sources.py` 默认只验证十位当前配角的 39 个输入。加 `--fetch` 才联网获取本地缺失的文件，使用 curl。已存在但摘要不同的文件会报错，不覆盖。加 `--all` 还能核对样片三人和早期主人的留档输入，共 52 件。
- `cut.py` 可在命令后追加角色，例如 `writer merchant`。每个角色用空 Blender 场景独立构建。脚底基准是 Y=0，两踝之间为原点，正面朝向 +Z。表情参数在 `CAST` 与 `expression()` 中，头部变形预处理依赖同样的姿态与数值。
- `inspect_fit.py` 核对 GLB 是否内嵌资源、几何体和索引是否合法、材质坐标是否保留、角色脚底和身高、衣物下部是否因裁袖露出破洞，并列出文件大小和 SHA-256。检查对象是绑定前的原始版本。
- `measure.py` 接受一个或多个服装来源名称，按切面打印头、肩、腰、脚的尺寸。用于重新标定，不参与游戏运行。

## 查看与交接

```powershell
& $py "$w/studio.py" --view turn,face,side,back,iso --name guest writer merchant host
& $py "$w/studio.py" --view hands --name cuffs nurse cook
& $py "$w/studio.py" --view collar --name staff doctor gardener maid
```

摄影棚使用 CPU Cycles，输出到 `EBONY_FITTINGS`。可在 `--view` 中选用 `front`、`turn`、`side`、`back`、`face`、`collar`、`hands`、`iso`。静态试装图只用于检查造型。最终仍要在 Godot 内检查人物全身、脸部、袖口、持物手、正反步态及倒地姿态。

下游 [演员绑定工具](../../company/bind.py) 可用 `--input` 指向试装目录。服装工坊本身不会覆盖游戏模型。交付原始 GLB 后，还需同步更新绑定和对应表情，再由集成负责人决定是否替换游戏资产。

## 制作约束

- 身体、衣服、服装饰件合并到 `Tailoring`。头发、眼镜及头饰合并到 `Portrait`。两个网格都把变换烘焙进顶点，复用原生 PBR 贴图，保留顶点染色通道和原脸部 UV。演员脚步与时间由下游绑定和世界采样控制。
- `finish.py` 负责修肩领、配帽与镜架，`notions.py` 和 `seams.py` 负责按身体表面缝合衬衫、外套和配件，`tint.py` 负责在原布料颜色范围内染色。医生和商人需检查仰头时的衬衫领，护士需检查领针与围裙边界。
- `hands.py` 根据手腕与掌骨支点安置六只张开的手，来源于同一人物的 Rocketbox FBX。其材质名为 `Hands`。保留已有握物姿态。手持道具仅为造型，未作为新案件物品加入逻辑。
- `sleeve.py` 分离商人上衣和左袖，用原织物 UV 采样补全两侧。移动时若出现夹腿，应先排查袖口和裤腿是否在焊接后的临时拓扑图中连通。

