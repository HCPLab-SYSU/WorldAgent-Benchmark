# 乌木庄园角色肖像

游戏从 `game/portraits/<id>.png` 读取 512×640 的透明 RGBA 半身像。矩形档案可使用整幅，圆形头像建议裁取像素区域 `Rect2(47, 41, 418, 418)` 后加圆形遮罩。帽顶较高的厨师可向下移动 25 像素取脸。成品没有文字或底色。

## 重拍

在 Windows 游戏项目目录的 PowerShell 指定 Godot 4.5.1 控制台程序和仓库外的工作目录。以下示例的两个变量应为绝对路径。

```powershell
.\tools\portraits\render.ps1 -Godot $GodotExe -Work $Work -Role detective,pianist,butler
```

省略 `-Role` 时重拍全部 13 人。脚本启动独立隐藏进程，以 Forward+ 在每秒 20 帧上限内离屏渲染，禁用声音。输出保存在工作目录下的 `portraits`。检查头顶余量、眼睛高度、领口和发丝在深浅背景下的轮廓后，将需要替换的 PNG 复制到游戏目录。重拍使用本地模型，无需进入游戏或加载案件。

## 资产与构图

基础模型为 `game/art/people/<id>_rig.glb`。身体、衣饰、脸和贴图沿用项目的角色资产。三位主要角色的源模型与许可见[资产清单](../../licenses/CREDITS.md)，其余角色的源文件映射见[服装工具清单](../art/wardrobe/sources.json)，Microsoft Rocketbox 的 MIT 声明见[许可原文](../../licenses/LICENSE-ROCKETBOX.md)。此工具没有加入额外的人像、纹理或背景素材。

`studio.gd` 调用游戏的 GLB 加载、服装、蒙皮饰件和休息姿势代码。重拍整套肖像时检视帽檐、驳领、手帕与镜架，并一并核对动态场景中的同款配饰。眼神仅使用原模型的形变通道，庄园主人保留闭眼造型。角色重新绑定后，检查 `EYES` 中的双眼中点是否还在原位。`SITTINGS` 的四列依次控制身体朝向、取样秒数、画面垂直跨度和双眼距顶边的比例。`INCLINATION` 在休息姿势基础上补充小幅头部旋转。透明轮廓由两倍尺寸的画面和 4× MSAA 采样后缩小，局部关闭睫毛材质的 Alpha-to-Coverage，避免脸部被写入半透明像素。
