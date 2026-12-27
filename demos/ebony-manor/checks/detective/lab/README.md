# 调查桌与终审的验收入口

这些按钮属于原生 Godot 界面。测试只读取玩家可见内容，通过控件的 qa 元数据定位并点击。数字下标从 0 开始，材料 id 使用公开投影中的原值。长列表请先让所属 ScrollContainer.ensure_control_visible(button)，等待 2 帧，检查中心点在滚动裁切区域内。选项和材料卡的说明文字不接收指针输入。

## 调查桌

进入 lab 后，本次草稿在回到同一场时保留。每种谜题可点击 lab:reset 复位，再点击 lab:submit 提交完整推理。错误答案的复查会保留草稿与提示。读档可能重建页面，请重新在活动根节点定位控件。

| 交互 | 公开操作 |
| --- | --- |
| 筛选 select | 逐个点击 lab:item:{i} |
| 剧情抉择 choice 与九点安排 | 点击 lab:option:{i} |
| 刻度 dial | 每个转盘从 0 起，按目标下标次数点击 lab:next:{wheel}。lab:prev:{wheel} 反转 |
| 配对 pair | 每组 lab:left:{i} 后 lab:right:{j} |
| 路线 route | 按顺序点击 lab:place:{index}，含起点、终点。点击已走过的地点截断路径 |
| 排序 order | 以输入时原始编号为 id，每次点击 lab:up:{id} 提前一格，lab:down:{id} 延后一格 |
| 质证 cross | 点击 lab:line:{i} 后点击 lab:proof:{id}。可逐句 lab:press:{i} 追问，lab:read:{id} 查阅 |
| 章末推论 board | 先点击 lab:option:{i}，再逐个点击 lab:proof:{id}。使用 task.artifacts 的本章 id |

## 终审

1. 选择 trial:q:{i} 打开各判断，使用 trial:answer:{index} 作答。第一项可直接点击人物像。
2. 选择 trial:g:{i} 打开各材料组，使用 trial:proof:{id} 引用单份材料。用 final.groups[i].entries 的完整 id，保留章节前缀。
3. 所有组都填写且引证互不重复，选 trial:review 复核。trial:modify 修改，trial:submit 正式提交。错误指认会立即结案，演练请使用隔离存档。

## 独立操作检查

在游戏项目目录、隔离的游戏测试用户目录下使用 Godot 4.5.1。脚本只创建临时界面，使用虚构小题，不读取现有存档或调用模型。

```powershell
& $env:GODOT --headless --audio-driver Dummy --fixed-fps 60 --path ./game --script (Resolve-Path ./checks/detective/lab/interactions.gd)
```

这项检查覆盖排序和双向连线的鼠标拖放、转盘拖动、路线回退、笔录钉选、错题重试、回看和分支草稿隔离、终审重复材料、复核返回修改和重新签署。真实章节的完整操作测试见 [flow](../flow/)。
