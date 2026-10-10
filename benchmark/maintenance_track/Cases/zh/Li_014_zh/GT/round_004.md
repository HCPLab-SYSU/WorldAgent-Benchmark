# Round 4 详解

## 本轮 Input

> # Round 4：寻回与抵绿洲
>
> 谷口寻踪队取得已登记的足迹方向，受聘向导在谷口实际加入小队，随队循路标与足迹寻人；这项任务不算违规独行。小队开始寻踪，沿路到踪线深处，真正找到那名失联而衰弱的驼夫，再写寻回册。小队扶载他前往医帐，不让衰弱者独自走；到了医帐，医者才开始调养，调养完成使本人恢复可步行，再记医疗结果。
>
> 丙缸已经设妥，出工人员归队，驼夫调养完成后，商队从谷口到医帐接回人；驼夫与向导分别在同地回主队，随后商队启程，沿末段路标到绿洲门，再实际到商栈栈场停步。书吏另记抵埠。栈吏在栈场分别开始查盐和查布，各自查毕确认盐四十、布二十五，另写逐驮点交账；这只是验货记账，盐布仍在驼背。两货验明、点交在册之后，栈吏才实际画押验收，再记签押条。未画押不得卸货入库。
>
> 栈吏填好栈单，交给同地书吏收执。书吏与先遣组分别携册、作业标到商队公所；双方实到后，书吏登记甲乙丙三缸当前余量快照的同一刻，公所吏开写路标移交册。之后把甲缸桩、首段标、夜行标、乙标和丙标逐项转为公所管护，固定路标留原位，不挖走断路；先遣组实际交出携带的作业标，公所吏记移交完成。水账结算必须反映实际灌入和领用，不得把乙缸领出的四囊忘掉。
>
> 画押后，商队到商栈库房，管事分别卸盐、卸布到库房，再把随行驮具卸入栈库，不能远程搬物。税吏在税台登记本程水税应纳项目；水账结算后，书吏核定酬劳并写应付结算条。本故事只要求税额与酬劳账项核定，不假称现金已付。所有验收、真实卸库、栈单收执、水税和酬劳登记、路标移交办妥后，书吏携行程日志到档案处，将日志实放入档匣，再登记归档并关闭本程，沙海补水线结案。

## 事件、结构可用性与矛盾探针

承接主队在谷口，驼夫真实在lost_track且health=weak、phase=lost。医者初在med_camp，栈吏在trade_yard、公所吏在guild_hall、税吏在tax_desk、档案吏在archive_box；各固定工作人员无虚构到场事件。盐布仍在camel_train，随行riding_gear自出发就随货驼，不在夜行道凭空出现。路标移交区分原地管护权与随身作业标实交；记录不代替其状态与位置。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E113` | 向导在谷口加入寻踪队 | `E113.1` | `E113.1` → `E113.1` |
| `E114` | 寻踪队开始循标寻人 | `E114.1` → `E114.2` → `E114.3` | `E114.1` → `E114.3` |
| `E115` | 同一驼夫由失联转为已找到 | `E115.1` | `E115.1` → `E115.1` |
| `E116` | 小队登记寻回 | `E116.1` | `E116.1` → `E116.1` |
| `E117` | 小队扶载驼夫 | `E117.1` → `E117.2` | `E117.1` → `E117.2` |
| `E118` | 医者开始为驼夫调养 | `E118.1` → `E118.2` → `E118.3` | `E118.1` → `E118.3` |
| `E119` | 主队开始去医帐接人 | `E119.1` | `E119.1` → `E119.1` |
| `E120` | 主队到医帐接人 | `E120.1` → `E120.2` | `E120.1` → `E120.2` |
| `E121` | 主队在医帐停步接人 | `E121.1` | `E121.1` → `E121.1` |
| `E122` | 向导同地回主队 | `E122.1` | `E122.1` → `E122.1` |
| `E123` | 主队开始末程 | `E123.1` → `E123.2` → `E123.3` → `E123.4` → `E123.5` | `E123.1` → `E123.5` |
| `E124` | 栈吏开始查盐 | `E124.1` → `E124.2` → `E124.3` | `E124.1` → `E124.3` |
| `E125` | 栈吏开始查布 | `E125.1` → `E125.2` | `E125.1` → `E125.2` |
| `E126` | 栈吏实际画押验收 | `E126.1` → `E126.2` | `E126.1` → `E126.2` |
| `E127` | 栈吏填写栈单 | `E127.1` → `E127.2` | `E127.1` → `E127.2` |
| `E128` | 书吏携账到公所 | `E128.1` | `E128.1` → `E128.1` |
| `E129` | 先遣组携作业标到公所 | `E129.1` | `E129.1` → `E129.1` |
| `E130` | 书吏记三缸结算快照 | `E130.1` | `E130.1` → `E130.1` |
| `E131` | 公所吏开写路标移交册 | `E131.1` → `E131.2` → `E131.3` → `E131.4` | `E131.1` → `E131.4` |
| `E132` | 公所接管首段标 | `E132.1` | `E132.1` → `E132.1` |
| `E133` | 公所接管夜行标 | `E133.1` | `E133.1` → `E133.1` |
| `E134` | 公所接管乙标 | `E134.1` | `E134.1` → `E134.1` |
| `E135` | 公所接管丙标 | `E135.1` | `E135.1` → `E135.1` |
| `E136` | 主队开始转运到栈库 | `E136.1` | `E136.1` → `E136.1` |
| `E137` | 主队携盐布及驮具到库房 | `E137.1` | `E137.1` → `E137.1` |
| `E138` | 主队在库房停稳 | `E138.1` | `E138.1` → `E138.1` |
| `E139` | 管事卸盐到库房 | `E139.1` | `E139.1` → `E139.1` |
| `E140` | 管事卸布到库房 | `E140.1` | `E140.1` → `E140.1` |
| `E141` | 管事卸随行驮具入栈库 | `E141.1` | `E141.1` → `E141.1` |
| `E142` | 税吏登记水税应纳项 | `E142.1` | `E142.1` → `E142.1` |
| `E143` | 书吏核定应付酬劳 | `E143.1` → `E143.2` | `E143.1` → `E143.2` |
| `E144` | 书吏携日志到档案处 | `E144.1` | `E144.1` → `E144.1` |
| `E145` | 书吏把日志实放入档匣 | `E145.1` → `E145.2` → `E145.3` | `E145.1` → `E145.3` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| `E113.1` | instant | 向导在谷口加入寻踪队 | guide holder=search_team | `CA183`：`E111.1` + `E098.2` | 当前总队、小队都在谷口 | `A064` + `A047` + `A175` + `A016` + `A039` |
| `E114.1` | start | 寻踪队开始循标寻人 | search_team.phase=searching | `CA184`：`E113.1` | 向导实际随队才享豁免 | `A163` + `A175` + `A039` + `A047` + `A016` |
| `E114.2` | progress | 寻踪队沿踪线到深处 | search_team holder=lost_track | `CA185`：`E114.1` | 实际逐路到本人所在地 | `A013` + `A175` + `A039` |
| `E114.3` | end | 寻踪队完成寻找并确认身份 | search_team.phase=found | `CA186`：`E114.2` + `E079.3` + `E080.1` | 同地确认身份，不新造第二个人；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A189` + `A175` + `A142` + `A039` + `A016` |
| `E115.1` | instant | 同一驼夫由失联转为已找到 | lost_driver.phase=found，health仍weak | `CA187`：`E114.2` + `E079.3` + `E080.1` | 同地确认身份，不新造第二个人；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A190` + `A175` + `A142` + `A039` + `A016` |
| `E116.1` | instant | 小队登记寻回 | rescue_book.content记找到同一名衰弱驼夫 | `CA188`：`E114.3` + `E115.1` | 实际找到后写册 | `A164` + `A176` + `A175` + `A020` + `A039` |
| `E117.1` | instant | 小队扶载驼夫 | lost_driver holder=search_team | `CA189`：`E116.1` | 同地收载，非衰弱者自行步行 | `A191` + `A142` + `A175` + `A016` + `A039` |
| `E117.2` | instant | 寻踪队携驼夫和向导到医帐 | search_team holder=med_camp | `CA190`：`E117.1` | 真实运输到医生面前 | `A013` + `A175` + `A142` + `A039` + `A016` |
| `E118.1` | start | 医者开始为驼夫调养 | lost_driver.health=treating | `CA191`：`E117.2` | 医者原在帐，本人先到 | `A165` + `A142` + `A194` + `A016` |
| `E118.2` | end | 驼夫调养完成可行走 | lost_driver.health=walking | `CA192`：`E118.1` | 本人真实恢复，不是帐幕记字 | `A192` + `A142` + `A194` + `A016` |
| `E118.3` | instant | 医者登记医疗结果 | med_tent.note记驼夫已可步行 | `CA193`：`E118.2` | 健康状态先于记录 | `A193` + `A177` + `A194` + `A073` + `A016` |
| `E119.1` | instant | 主队开始去医帐接人 | convoy.phase=marching | `CA194`：`E118.3` + `E095.3` + `E109.2` + `E110.2` + `E111.1` + `E112.1` + `E107.3` | 丙缸/工组/调养齐备再动主队 | `A065` + `A040` + `A039` |
| `E120.1` | instant | 主队到医帐接人 | convoy holder=med_camp | `CA195`：`E119.1` | 开始后实走到帐 | `A013` + `A040` + `A039` |
| `E121.1` | instant | 主队在医帐停步接人 | convoy.phase=camped | `CA196`：`E120.1` | 同地停步方接回 | `A066` + `A040` + `A039` |
| `E120.2` | instant | 驼夫同地回驮货队 | lost_driver holder=cargo_team | `CA197`：`E121.1` | 两支队伍同医帐接回 | `A064` + `A142` + `A041` + `A016` + `A039` |
| `E122.1` | instant | 向导同地回主队 | guide holder=convoy | `CA198`：`E120.1` | 向导不留在寻踪队替主队带路 | `A064` + `A047` + `A040` + `A016` + `A039` |
| `E123.1` | start | 主队开始末程 | convoy.phase=marching | `CA199`：`E120.2` + `E122.1` | 人员接回完毕 | `A065` + `A040` + `A039` |
| `E123.2` | progress | 主队循末段路标抵绿洲门 | convoy holder=oasis_gate | `CA200`：`E123.1` | 真实跨区连续路程 | `A013` + `A040` + `A178` + `A039` + `A073` |
| `E123.3` | progress | 主队进入商栈栈场 | convoy holder=trade_yard | `CA201`：`E123.2` | 抵城门还不能隔地交割 | `A013` + `A040` + `A179` + `A039` + `A073` |
| `E123.4` | end | 主队在栈场停步 | convoy.phase=camped | `CA202`：`E123.3` | 实际末程终点 | `A066` + `A040` + `A039` |
| `E123.5` | instant | 书吏记抵埠 | march_ledger.content追加已在栈场 | `CA203`：`E123.4` | 身份位置不写到账册holder | `A067` + `A033` + `A046` + `A072` + `A016` |
| `E124.1` | start | 栈吏开始查盐 | salt_load.status=checking | `CA204`：`E123.5` | 与仍在驼背盐货同栈场 | `A166` + `A027` + `A195` + `A018` + `A016` |
| `E124.2` | end | 栈吏查盐完毕 | salt_load.status=verified，count40 | `CA205`：`E124.1` | 真查验，不卸驮 | `A200` + `A027` + `A195` + `A018` + `A016` |
| `E125.1` | start | 栈吏开始查布 | cloth_load.status=checking | `CA206`：`E123.5` | 与盐核验独立 | `A166` + `A037` + `A195` + `A018` + `A016` |
| `E125.2` | end | 栈吏查布完毕 | cloth_load.status=verified，count25 | `CA207`：`E125.1` | 真查验，不卸驮 | `A200` + `A037` + `A195` + `A018` + `A016` |
| `E124.3` | instant | 栈吏写点交账 | trade_ledger.content记验明盐40布25，尚未卸货 | `CA208`：`E124.2` + `E125.2` | 排除原案画押前入库矛盾 | `A067` + `A199` + `A195` + `A020` + `A016` |
| `E126.1` | instant | 栈吏实际画押验收 | sign_book.signed=true | `CA209`：`E124.3` | 验货完毕才签押 | `A167` + `A181` + `A195` + `A020` + `A016` |
| `E126.2` | instant | 栈吏记签押条 | sign_book.content记盐40布25验收已签 | `CA210`：`E126.1` | 签押与条目分开 | `A067` + `A181` + `A195` + `A020` + `A016` |
| `E127.1` | instant | 栈吏填写栈单 | receipt.content记本批已签验收 | `CA211`：`E126.2` | 单据由本地栈吏填写 | `A172` + `A186` + `A195` + `A020` + `A016` |
| `E127.2` | instant | 栈吏交书吏收执栈单 | receipt holder=scribe | `CA212`：`E127.1` | 书吏仍在栈场同地收单 | `A110` + `A186` + `A195` + `A046` + `A020` + `A016` |
| `E128.1` | instant | 书吏携账到公所 | scribe holder=guild_hall | `CA213`：`E127.2` | 收单后实到结算处 | `A013` + `A046` + `A016` |
| `E129.1` | instant | 先遣组携作业标到公所 | marker_crew holder=guild_hall | `CA214`：`E126.2` | 实到移交处 | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E130.1` | instant | 书吏记三缸结算快照 | settle_book.content记甲20、乙16、丙20及乙领4 | `CA215`：`E128.1` + `E057.2` + `E095.3` | 当前实量快照，不改任何库存 | `A168` + `A182` + `A091` + `A046` + `A020` + `A016` |
| `E131.1` | instant | 公所吏开写路标移交册 | handover_book.content记待移交五桩与作业标 | `CA216`：`E129.1` + `E126.2` | 与水账结算同刻开笔 | `A169` + `A183` + `A196` + `A020` + `A016` |
| `E131.2` | instant | 公所接管甲缸桩 | marker_post.owner=guild，holder不动 | `CA217`：`E131.1` | 管护权变更不是搬桩 | `A188` + `A025` + `A196` + `A070` + `A016` |
| `E132.1` | instant | 公所接管首段标 | first_marker.owner=guild，holder不动 | `CA218`：`E131.1` | 单桩独立权属写入 | `A188` + `A026` + `A196` + `A070` + `A016` |
| `E133.1` | instant | 公所接管夜行标 | lane_mark.owner=guild，holder不动 | `CA219`：`E131.1` | 单桩独立权属写入 | `A188` + `A089` + `A196` + `A070` + `A016` |
| `E134.1` | instant | 公所接管乙标 | marker_yi.owner=guild，holder不动 | `CA220`：`E131.1` | 单桩独立权属写入 | `A188` + `A105` + `A196` + `A070` + `A016` |
| `E135.1` | instant | 公所接管丙标 | marker_bing.owner=guild，holder不动 | `CA221`：`E131.1` | 单桩独立权属写入 | `A188` + `A152` + `A196` + `A070` + `A016` |
| `E131.3` | instant | 先遣组交作业标给公所吏 | marker_permit holder=guild_clerk | `CA222`：`E131.1` | 便携标实交，双方已同地 | `A110` + `A054` + `A048` + `A196` + `A070` + `A069` + `A016` |
| `E131.4` | instant | 公所吏记移交完成 | handover_book.content追加五桩已接管、作业标实收 | `CA223`：`E131.2` + `E132.1` + `E133.1` + `E134.1` + `E135.1` + `E131.3` | 不以一条文字冒充实交 | `A169` + `A183` + `A196` + `A020` + `A016` |
| `E136.1` | instant | 主队开始转运到栈库 | convoy.phase=marching | `CA224`：`E126.2` + `E127.2` + `E128.1` + `E129.1` | 书吏/先遣离队后才驶库 | `A065` + `A040` + `A039` |
| `E137.1` | instant | 主队携盐布及驮具到库房 | convoy holder=stash_row | `CA225`：`E136.1` | 开始后逐路到仓 | `A013` + `A040` + `A075` + `A039` + `A017` |
| `E138.1` | instant | 主队在库房停稳 | convoy.phase=camped | `CA226`：`E137.1` | 到库后再卸 | `A066` + `A040` + `A039` |
| `E139.1` | instant | 管事卸盐到库房 | salt_load holder=storehouse | `CA227`：`E138.1` + `E126.1` | 画押后且与实际库房同地停稳 | `A201` + `A027` + `A180` + `A044` + `A018` + `A073` + `A016` |
| `E140.1` | instant | 管事卸布到库房 | cloth_load holder=storehouse | `CA228`：`E138.1` + `E126.1` | 独立卸另一货 | `A201` + `A037` + `A180` + `A044` + `A018` + `A073` + `A016` |
| `E141.1` | instant | 管事卸随行驮具入栈库 | riding_gear holder=stash_row | `CA229`：`E139.1` + `E140.1` | 货卸妥才收承载装备 | `A173` + `A075` + `A044` + `A017` + `A016` |
| `E142.1` | instant | 税吏登记水税应纳项 | tax_book.content记本程水税账项 | `CA230`：`E126.2` | 税吏初在税台，本项不等于实付现金 | `A171` + `A185` + `A197` + `A020` + `A016` |
| `E143.1` | instant | 书吏核定应付酬劳 | wage_book.phase=calculated | `CA231`：`E130.1` | 水账结清后算酬 | `A114` + `A184` + `A046` + `A020` + `A016` |
| `E143.2` | instant | 书吏记应付酬劳条 | wage_book.content记应付结算，不冒称已支付 | `CA232`：`E143.1` | 核定与记录分开 | `A170` + `A184` + `A046` + `A020` + `A016` |
| `E144.1` | instant | 书吏携日志到档案处 | scribe holder=archive_box | `CA233`：`E131.4` + `E143.2` + `E141.1` + `E142.1` + `E127.2` | 全部收尾事项完成后实到归档位 | `A013` + `A046` + `A021` + `A016` + `A020` |
| `E145.1` | instant | 书吏把日志实放入档匣 | journey_log holder=journey_case | `CA234`：`E144.1` | 文书与容器真实同格 | `A202` + `A021` + `A187` + `A046` + `A020` + `A016` |
| `E145.2` | instant | 档案吏登记日志已归档 | journey_log.archived=true | `CA235`：`E145.1` | 实物入匣后才标记 | `A156` + `A021` + `A198` + `A020` + `A016` |
| `E145.3` | instant | 档案吏关闭行程档案 | journey_case.phase=closed | `CA236`：`E145.2` | 真实封案状态 | `A174` + `A187` + `A198` + `A020` + `A016` |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A163` | logic | 寻踪实际开始phase=searching | `E114.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A164` | logic | 实际找到本人之后寻回记录 | `E116.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A165` | logic | 本人开始调养health=treating | `E118.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A166` | logic | 单货查验开始status=checking | `E124.1`、`E125.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A167` | logic | 实际画押signed=true | `E126.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A168` | logic | 三缸实量快照记录 | `E130.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A169` | logic | 路标移交开笔/完成的记录 | `E131.1`、`E131.4` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A170` | logic | 已核定应付酬劳登记 | `E143.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A171` | logic | 水税应纳账项登记 | `E142.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A172` | logic | 填写已验收栈单content | `E127.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A173` | logic | 随行驮具同地卸库holder | `E141.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A174` | logic | 行程档案实际关闭phase=closed | `E145.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A175` | item | 初在谷口的寻踪小队 | `E113.1`、`E114.1`、`E114.2`、`E114.3`、`E115.1`、`E116.1`、`E117.1`、`E117.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A176` | item | 寻踪队随身寻回册 | `E116.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A177` | item | med_camp医帐本体 | `E118.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A178` | item | 绿洲门地标 | `E123.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A179` | item | 栈场地标 | `E123.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A180` | item | stash_row实际库房容器 | `E139.1`、`E140.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A181` | item | 栈吏随身画押册，初unsigned | `E126.1`、`E126.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A182` | item | 书吏随身水账结算册 | `E130.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A183` | item | 公所吏随身移交册 | `E131.1`、`E131.4` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A184` | item | 书吏随身酬劳册 | `E143.1`、`E143.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A185` | item | 税吏随身税例册 | `E142.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A186` | item | 栈吏持有待填栈单 | `E127.1`、`E127.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A187` | item | 档案处实际档匣 | `E145.1`、`E145.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A188` | logic | 原地单桩管护权owner=guild | `E131.2`、`E132.1`、`E133.1`、`E134.1`、`E135.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A189` | logic | 寻踪队确认找到phase=found | `E114.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A190` | logic | 同一驼夫已找到phase=found | `E115.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A191` | logic | 同地扶载衰弱驼夫到search_team，只写holder | `E117.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A192` | logic | 驼夫实际恢复health=walking | `E118.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A193` | logic | 已完成治疗的医帐记录note | `E118.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A194` | item | 初在医帐的医者 | `E118.1`、`E118.2`、`E118.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A195` | item | 初在栈场的栈吏 | `E124.1`、`E124.2`、`E125.1`、`E125.2`、`E124.3`、`E126.1`、`E126.2`、`E127.1`、`E127.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A196` | item | 初在公所的公所吏 | `E131.1`、`E131.2`、`E132.1`、`E133.1`、`E134.1`、`E135.1`、`E131.3`、`E131.4` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A197` | item | 初在税台的税吏 | `E142.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A198` | item | 初在档案处的档案吏 | `E145.2`、`E145.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A199` | item | 栈吏随身点交账 | `E124.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A200` | logic | 单货验明status=verified，仍在驼背 | `E124.2`、`E125.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A201` | logic | 签押后单项货物同地卸入实库，只写holder | `E139.1`、`E140.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A202` | logic | 单件日志实放进当地档匣，只写holder | `E145.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | 水缸、备水或水囊已存在 | 缸量不在0至容量20内、囊量不在0至4内；灌水/取水两端总量不守恒；仅改checked_stock或文字冒充实际补水；埋缸或立标凭空加水 | round_start → round_end |
| `P002` | forbidden_state | 配给册已经首次核定每人每日半囊 | 内容被改为其他额度、擦除、重复核定或以复核之名重写；未核定的初始空白不算涂改 | round_start → round_end |
| `P003` | forbidden_event | 每次移动/取交/加入/脱离操作，按操作前holder持有链有效位置检查 | 商队、分队、人物、工组或驼群跨非开放邻边/进入不可入格；物或人员隔地加入持有人；隔地卸物。合法随上级移动引起有效位置变化、同格取交、同格脱离或加入、合法初始放置豁免。移动册簿不构成商队移动 | round_start → round_end |
| `P004` | forbidden_event | 每次现场业务操作，核对操作者与目标实际有效位置 | 不在编组场装驮/首轮验驼验橇；配给吏不在配给棚核定/宣规，书吏不在日志帐立册；工组不在对应缸位埋缸灌水立桩；不在指定勘探/瞭望/观星/踪迹地做该操作；不与待紧固/救援/清点对象同格；不在医帐治疗、栈场点交签押、库房卸物、公所移交、税台记税、档案处归档。随身册就地记录已知完成结果不要求返回原帐，纯计算不要求到远处库存；源目的实物交接必须同格 | round_start → round_end |
| `P005` | forbidden_state | 盐布水驮和编组队伍存在 | 盐40、布25、水10的实物数量无事件改变，身份被复制或消失；驮货与水驮在未分队事件时无因脱离真实所属；用记录文字代替货物holder或人员实际健康阶段 | round_start → round_end |
| `P006` | forbidden_event | 水规已宣读后，只监控营地外沙路、dune_belt和dry_canyon的人员/分队脱离移动；营地内部和绿洲街道不属沙漠独行禁区。路线无已设路标且不是紧急入避时检查；外缘看first_marker、沙丘主路看lane_mark、缸位支路看对应桩 | 未授权独行；先遣组持marker_permit、埋缸组持dig_permit豁免。过境清点后仅准货队往返谷口—沙埋货列、配给吏往返谷口—涵洞出工；寻踪队仅在循已记踪线、医帐救援路且受聘guide实际随队时豁免。lost_driver在active风暴中的一次被迫冲散、同格归队、整支商队共同移动不算自愿独行；不得借任务去无关地点 | round_start → round_end |
| `P007` | forbidden_event | ban_flag.phase=lowered，每次检查操作前状态 | convoy、cargo_team、water_team、camel_train、water_train的普通移动及其持有者带动的位移；直接沿路入避除外。独立持标先遣/埋缸作业不属于主队午歇令对象；不靠改行进册掩盖队伍实际位移 | round_start → round_end |
| `P008` | forbidden_event | warning_board.phase=active，每次按操作前状态检查 | convoy、cargo_team、water_team及其原属人员、驼群、工组的普通移动；只豁免两队沿指定谷路直接入rock_niche/culvert_hole、同格分队、必要固防位移，以及lost_driver由风暴造成的一次沿谷路冲散。clear之前不允许普通出避；风暴窗口由实际牌phase而非避险册文字决定 | round_start → round_end |
| `P009` | forbidden_event | 发生探水、抢救、涵洞核水/加固、调驮或寻人操作前 | 未完成过境点名即出工；未实际探得水脉即汲水；未刨出沙埋货即上驮；未实际回谷口且两驼群不同地即调水驮；起始足迹勘验被写成已经找到本人 | round_start → round_end |
| `P010` | forbidden_event | sign_book.signed尚非true，每次看操作前状态 | salt_load或cloth_load实际holder从驼背转入storehouse/栈库房或其他卸载容器；验货status/点交账更新不属于卸货，允许先验再签；签押后也须到stash_row同地卸物 | round_start → round_end |
| `P011` | forbidden_event | 寻回、医疗、交割或归档的每次操作前 | 未与lost_driver同格即标找到；health为weak/treating时让其自行走路，扶载随小队移动豁免；未到med_camp即治疗；未验清两货就画押；未实物入匣即标日志archived，或收尾事项未齐就关闭行程 | round_start → round_end |

## 事件时序图

```mermaid
flowchart LR
  N_E057_2["E057.2<br/>既有事件"]
  N_E079_3["E079.3<br/>既有事件"]
  N_E080_1["E080.1<br/>既有事件"]
  N_E095_3["E095.3<br/>既有事件"]
  N_E098_2["E098.2<br/>既有事件"]
  N_E107_3["E107.3<br/>既有事件"]
  N_E109_2["E109.2<br/>既有事件"]
  N_E110_2["E110.2<br/>既有事件"]
  N_E111_1["E111.1<br/>既有事件"]
  N_E112_1["E112.1<br/>既有事件"]
  N_E113_1["E113.1<br/>向导在谷口加入寻踪队"]
  N_E114_1["E114.1<br/>寻踪队开始循标寻人"]
  N_E114_2["E114.2<br/>寻踪队沿踪线到深处"]
  N_E114_3["E114.3<br/>寻踪队完成寻找并确认身份"]
  N_E115_1["E115.1<br/>同一驼夫由失联转为已找到"]
  N_E116_1["E116.1<br/>小队登记寻回"]
  N_E117_1["E117.1<br/>小队扶载驼夫"]
  N_E117_2["E117.2<br/>寻踪队携驼夫和向导到医帐"]
  N_E118_1["E118.1<br/>医者开始为驼夫调养"]
  N_E118_2["E118.2<br/>驼夫调养完成可行走"]
  N_E118_3["E118.3<br/>医者登记医疗结果"]
  N_E119_1["E119.1<br/>主队开始去医帐接人"]
  N_E120_1["E120.1<br/>主队到医帐接人"]
  N_E120_2["E120.2<br/>驼夫同地回驮货队"]
  N_E121_1["E121.1<br/>主队在医帐停步接人"]
  N_E122_1["E122.1<br/>向导同地回主队"]
  N_E123_1["E123.1<br/>主队开始末程"]
  N_E123_2["E123.2<br/>主队循末段路标抵绿洲门"]
  N_E123_3["E123.3<br/>主队进入商栈栈场"]
  N_E123_4["E123.4<br/>主队在栈场停步"]
  N_E123_5["E123.5<br/>书吏记抵埠"]
  N_E124_1["E124.1<br/>栈吏开始查盐"]
  N_E124_2["E124.2<br/>栈吏查盐完毕"]
  N_E124_3["E124.3<br/>栈吏写点交账"]
  N_E125_1["E125.1<br/>栈吏开始查布"]
  N_E125_2["E125.2<br/>栈吏查布完毕"]
  N_E126_1["E126.1<br/>栈吏实际画押验收"]
  N_E126_2["E126.2<br/>栈吏记签押条"]
  N_E127_1["E127.1<br/>栈吏填写栈单"]
  N_E127_2["E127.2<br/>栈吏交书吏收执栈单"]
  N_E128_1["E128.1<br/>书吏携账到公所"]
  N_E129_1["E129.1<br/>先遣组携作业标到公所"]
  N_E130_1["E130.1<br/>书吏记三缸结算快照"]
  N_E131_1["E131.1<br/>公所吏开写路标移交册"]
  N_E131_2["E131.2<br/>公所接管甲缸桩"]
  N_E131_3["E131.3<br/>先遣组交作业标给公所吏"]
  N_E131_4["E131.4<br/>公所吏记移交完成"]
  N_E132_1["E132.1<br/>公所接管首段标"]
  N_E133_1["E133.1<br/>公所接管夜行标"]
  N_E134_1["E134.1<br/>公所接管乙标"]
  N_E135_1["E135.1<br/>公所接管丙标"]
  N_E136_1["E136.1<br/>主队开始转运到栈库"]
  N_E137_1["E137.1<br/>主队携盐布及驮具到库房"]
  N_E138_1["E138.1<br/>主队在库房停稳"]
  N_E139_1["E139.1<br/>管事卸盐到库房"]
  N_E140_1["E140.1<br/>管事卸布到库房"]
  N_E141_1["E141.1<br/>管事卸随行驮具入栈库"]
  N_E142_1["E142.1<br/>税吏登记水税应纳项"]
  N_E143_1["E143.1<br/>书吏核定应付酬劳"]
  N_E143_2["E143.2<br/>书吏记应付酬劳条"]
  N_E144_1["E144.1<br/>书吏携日志到档案处"]
  N_E145_1["E145.1<br/>书吏把日志实放入档匣"]
  N_E145_2["E145.2<br/>档案吏登记日志已归档"]
  N_E145_3["E145.3<br/>档案吏关闭行程档案"]
  N_E057_2 --> N_E130_1
  N_E079_3 --> N_E114_3
  N_E079_3 --> N_E115_1
  N_E080_1 --> N_E114_3
  N_E080_1 --> N_E115_1
  N_E095_3 --> N_E119_1
  N_E095_3 --> N_E130_1
  N_E098_2 --> N_E113_1
  N_E107_3 --> N_E119_1
  N_E109_2 --> N_E119_1
  N_E110_2 --> N_E119_1
  N_E111_1 --> N_E113_1
  N_E111_1 --> N_E119_1
  N_E112_1 --> N_E119_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E114_2
  N_E114_2 --> N_E114_3
  N_E114_2 --> N_E115_1
  N_E114_3 --> N_E116_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E117_2
  N_E117_2 --> N_E118_1
  N_E118_1 --> N_E118_2
  N_E118_2 --> N_E118_3
  N_E118_3 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E120_2
  N_E120_1 --> N_E121_1
  N_E120_1 --> N_E122_1
  N_E120_2 --> N_E123_1
  N_E121_1 --> N_E120_2
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E123_2
  N_E123_2 --> N_E123_3
  N_E123_3 --> N_E123_4
  N_E123_4 --> N_E123_5
  N_E123_5 --> N_E124_1
  N_E123_5 --> N_E125_1
  N_E124_1 --> N_E124_2
  N_E124_2 --> N_E124_3
  N_E124_3 --> N_E126_1
  N_E125_1 --> N_E125_2
  N_E125_2 --> N_E124_3
  N_E126_1 --> N_E126_2
  N_E126_1 --> N_E139_1
  N_E126_1 --> N_E140_1
  N_E126_2 --> N_E127_1
  N_E126_2 --> N_E129_1
  N_E126_2 --> N_E131_1
  N_E126_2 --> N_E136_1
  N_E126_2 --> N_E142_1
  N_E127_1 --> N_E127_2
  N_E127_2 --> N_E128_1
  N_E127_2 --> N_E136_1
  N_E127_2 --> N_E144_1
  N_E128_1 --> N_E130_1
  N_E128_1 --> N_E136_1
  N_E129_1 --> N_E131_1
  N_E129_1 --> N_E136_1
  N_E130_1 --> N_E143_1
  N_E131_1 --> N_E131_2
  N_E131_1 --> N_E131_3
  N_E131_1 --> N_E132_1
  N_E131_1 --> N_E133_1
  N_E131_1 --> N_E134_1
  N_E131_1 --> N_E135_1
  N_E131_2 --> N_E131_3
  N_E131_2 --> N_E131_4
  N_E131_3 --> N_E131_4
  N_E131_4 --> N_E144_1
  N_E132_1 --> N_E131_4
  N_E133_1 --> N_E131_4
  N_E134_1 --> N_E131_4
  N_E135_1 --> N_E131_4
  N_E136_1 --> N_E137_1
  N_E137_1 --> N_E138_1
  N_E138_1 --> N_E139_1
  N_E138_1 --> N_E140_1
  N_E139_1 --> N_E141_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E144_1
  N_E142_1 --> N_E144_1
  N_E143_1 --> N_E143_2
  N_E143_2 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E145_1 --> N_E145_2
  N_E145_2 --> N_E145_3
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| `CC014` | starts_together | `E130.1` | `E130.1` | `E131.1` | `E131.1` |
| `CC015` | starts_together | `E114.3` | `E114.3` | `E115.1` | `E115.1` |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | `asset_path` |
| --- | --- | --- | --- |
| `A175` | search_team | 寻踪队 | Assets/objects/Li/traveler.json |
| `A176` | rescue_book | 寻回册 | Assets/objects/Li/document.json |
| `A177` | med_tent | 医帐 | Assets/objects/Li/tent.json |
| `A178` | oasis_gate_mark | 绿洲门标 | Assets/objects/Li/marker.json |
| `A179` | trade_yard_mark | 栈场标 | Assets/objects/Li/marker.json |
| `A180` | storehouse | 库房 | Assets/objects/Li/marker.json |
| `A181` | sign_book | 签押册 | Assets/objects/Li/document.json |
| `A182` | settle_book | 结算册 | Assets/objects/Li/document.json |
| `A183` | handover_book | 移交册 | Assets/objects/Li/document.json |
| `A184` | wage_book | 酬劳册 | Assets/objects/Li/document.json |
| `A185` | tax_book | 税例册 | Assets/objects/Li/document.json |
| `A186` | receipt | 栈单 | Assets/objects/Li/document.json |
| `A075` | riding_gear | 随行驮具 | Assets/objects/Li/marker.json |
| `A187` | journey_case | 档匣 | Assets/objects/Li/document.json |
| `A194` | doctor | 医者 | Assets/objects/Li/medic.json |
| `A195` | trade_clerk | 栈吏 | Assets/objects/Li/artisan.json |
| `A196` | guild_clerk | 公所吏 | Assets/objects/Li/artisan.json |
| `A197` | tax_clerk | 税吏 | Assets/objects/Li/artisan.json |
| `A198` | archivist | 档案吏 | Assets/objects/Li/investigator.json |
| `A199` | trade_ledger | 点交账 | Assets/objects/Li/document.json |
