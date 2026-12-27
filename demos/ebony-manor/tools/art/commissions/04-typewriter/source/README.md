# 04-typewriter · 重建与复核

本工位依据 1920 年代开架式机械打字机的一般构造自制新模型。造型把矮斜的键区、敞开的字杆篮、双卷盘和宽走纸架分成可辨识的层次。黑搪瓷与镍钢的高光取样以 Windows 第二版 01-Salon、02-Group、06-Conversation 的近景为参照，不使用其中的图像或网格。

## 离线重建

使用 Blender 4.5.3 的 bpy Python。以下命令从本工位运行；脚本以自身位置解析路径。

~~~powershell
$py = 'python'
$env:OMP_NUM_THREADS='2'
$env:OPENBLAS_NUM_THREADS='2'
& $py -u .\source\build_typewriter.py
& $py -u .\source\render_turntable.py
~~~

首条命令从零重建几何和 两张 1024² 搪瓷微纹理（底色、金属度／粗糙度），导出 GLB，并从该 GLB 的访问器重新测量交付清单。后者重新导入已导出的 GLB，而不是使用建模场景，生成正面、斜俯、背面、键区特写。渲染仅 CPU 双线程；灯光、相机和地板在导入后创建，不存在于 GLB。只重渲染一个视角可加参数，例如 `02-three-quarter`。

## 集成要点

- 标准 glTF 2.0，米制。键盘朝 +Z，底面中心为单位变换根节点的原点，台面 Y=0。安装坐标由主集成负责人放置。
- 六组语义网格按材质合并，保留可见的圆键、字杆、色带、转轴和背部弹簧；所有部件便于在本 Python 源中单独编辑。
- 静态陈设，无机械动作、碰撞、LOD 或剧情纸张。没有光源、电气或声音组件。本工位的隔离 Godot 4.5.1 --headless --import 已通过（GLB 场景和两个纹理均导入）；正式关卡光照与构图由集成人验收。
