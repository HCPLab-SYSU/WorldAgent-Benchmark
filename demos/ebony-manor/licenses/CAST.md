# 乌木庄园 · 角色资产来源及使用说明

## 衣装与人体来源

本页记录十名配角的静态制作原料。侦探、钢琴师与管家三人的样片来源详见 [CREDITS.md](CREDITS.md)。游戏中的服装、眼镜、珠宝与手持物是观察演出资产，不作为案件证据。

[逐文件清单](../tools/art/wardrobe/sources.json) 将每位角色映射到原始网格、贴图、下载页、字节数、SHA-256 和授权。清单同时收录三位样片角色及旧主人定装用的原料，便于审计。构建默认只取十名配角。

| 角色 | 身体及服装，Mint CC0 | 头部 | 手部与道具 |
| --- | --- | --- | --- |
| 作家 writer | [Professor Character](https://mint.gg/free-3d-models/professor-character) | Male_Adult_05 | 右手改用同一 Rocketbox 成人网格。左手保留书本。加领巾、别针和笔 |
| 商人 merchant | [Man in Business Suit](https://mint.gg/free-3d-models/man-in-business-suit) | Business_Male_04 | 左手来自同一 Rocketbox 角色。左袖已与上衣分离并补内侧面。加金丝眼镜、胸花及表链 |
| 庄园主人 host | [Man in Gray Suit](https://mint.gg/free-3d-models/man-in-gray-suit) | Male_Adult_14 | 左手改用同一 Rocketbox 角色。酒红色外套、硬领、领结与别针。原案保持闭眼，第一、八章回忆另有眼部动作和口型 |
| 老妇人 old_lady | [Victorian Lady](https://mint.gg/free-3d-models/victorian-lady) | [Old Woman Head](https://mint.gg/free-3d-models/old-woman-head)，Mint CC0 | 保留手套与伞。加珍珠、胸针、耳坠及眼镜 |
| 厨师 cook | [Female Chef Character](https://mint.gg/free-3d-models/female-chef-character) | Female_Adult_09 | 左手来自同一 Rocketbox 角色。保留右手与汤勺。加高帽和衣领 |
| 女佣 maid | [Hotel Maid Character](https://mint.gg/free-3d-models/hotel-maid-character) | Female_Adult_04 | 保留捧毛巾的双手。蓝色工作裙、发饰及绉领 |
| 护士 nurse | [Nurse in White Uniform](https://mint.gg/free-3d-models/nurse-in-white-uniform) | Female_Adult_05 | 两手改用同一 Rocketbox 角色。青蓝工作服及护士帽 |
| 医生 doctor | [Male Doctor Character](https://mint.gg/free-3d-models/male-doctor-character) | Business_Male_05 | 保留交叠手势。加眼镜、衬衫前襟、领带和听诊器细节 |
| 园丁 gardener | [Gardener Character](https://mint.gg/free-3d-models/gardener-character) | Male_Adult_20 | 保留手套与园艺铲。加宽沿帽、围巾及围裙扣件 |
| 猎人 hunter | [Man in Flat Cap](https://mint.gg/free-3d-models/man-in-flat-cap) | Male_Adult_02 | 保留插袋动作。加软帽、围巾、黄铜望远镜及皮带 |

早期主人试装使用过 [Old Man in Suit](https://mint.gg/free-3d-models/old-man-in-suit)，此素材在来源清单中标为 `host-pass1`。双手背后的原姿势不适合倒地动作，精修后已换用表中列出的西装。

## 授权

- 表中每个 Mint 模型页面都标示其可下载三维资产为 [CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/)。本项目使用对应 GLB 的网格和 PBR 材质。外部作者的原始制作过程未独立核实。
- 除老妇人外，表中头部来自 [Microsoft Rocketbox](https://github.com/microsoft/Microsoft-Rocketbox)，提交 `0943055db6ec570bcef9f2c8b41c9e5467c808f9`。清单保留原始 facial FBX、头部色图、可用的透明头发贴图和换手所需的 body_color。使用角色分组对应的头脸、部分手部及面部形变。Copyright (c) 2020 Microsoft，MIT 许可。发行版请随附原文 [LICENSE-ROCKETBOX.md](LICENSE-ROCKETBOX.md)。
- 剧情专用的 `cinema/acting/host.bin` 由同一版本的 `Male_Adult_14_facial.fbx` 提取。它以闭眼网格为基准，保存睁眼与两轴视线的顶点和法线变化。制作脚本为 `tools/face/host.py`，授权同上。安装包无需原始 FBX。
- 衣领结构、帽子、胸针、镜架、围巾和望远镜等配饰在开发仓库的 `tools/art/wardrobe` 中制作。服装依照原材质的颜色区间做顶点着色。没有引入参考游戏的资源或图像生成产物。

绑定、表情和姿势由各自离线工具添加。服装工坊输出的原始 GLB 不直接决定游戏内人物活动、角色身份或证词。
