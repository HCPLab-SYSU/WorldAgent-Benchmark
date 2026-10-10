# Round 3 详解

## 本轮 Input

> # Round 3：风暴分头避险
>
> 商队沿已定的南绕路线到干谷口，先遣云观察已有记录。管事报黑风暴预警，随后风墙压到、避险令生效。书吏、向导和两工组就地归入驮货队，配给吏归入水驮队；两队同刻开始分头入避。风暴将一名驼夫冲散，他实际离开队伍，被迫沿谷路偏到踪线深处，体力衰弱；这属于外力冲散，不是自愿独行，也不是故事人物已经知道其下落。驮货队沿路到岩窝，水驮队到涵洞，各自停稳后分别登记避险册。
>
> 风暴期间禁止普通行走，只允许直接入避及必要固防；风暴造成的上述人员冲散不算违反命令。两队藏妥后，风暴才过境、禁令解除，再各自走出避险地回谷口，分别登记出避。管事点名点驮后另写清点册，确认少一名驼夫。未设标处不得擅自独行的规则仍适用；已派遣的成组探水、抢救、清点和加固作业在指定任务路线上行动，不能借名任意漫游。
>
> 清点后，持标先遣组到水脉湾开始探水，实际探得有限的二十囊可汲清水，再将发现补注地图。埋缸组到水脉湾，把这二十囊全部汲入随身空水桶，再携桶到丙缸位。丙坑开挖的同刻，已到沙埋货列的驮货队开始抢救。丙坑挖成、缸埋定后，把桶内二十囊注入空丙缸，桶清零，核数后立独立丙标。货列抢救则先刨沙，露出杂货，再把同一批杂货放回实际在场的驮驼上，不凭空增加盐布。
>
> 先遣组从水脉湾回谷口集结岔处勘验起始足迹，记明踪线朝向；这里只找到线索，还未找到本人。书吏归档风向记录。配给吏去涵洞实点原存的六囊水，再记清点册，随后回谷口。管事将失踪消息写信，交给谷口信使转送家眷，另记传信簿。涵洞原有支撑工组在清点后开始加固支架，实际加固完毕再记册。驮货队抢救上驮后返回谷口，水量清点也完成后，才把水十驮从水驼群转到同地驮货驼群，再记调整册。各出工人员回到谷口归队，为寻人留出队伍。

## 事件、结构可用性与矛盾探针

新增驼夫是同一名随队人员，初随驮货队且可行走；其风暴冲散、衰弱、寻回与治疗保持同一身份。风暴强制位移仍逐邻边，只豁免禁行/独行而非地图通路。两避险队从总队就地脱离后实际移动，总队留在谷口作为集合基准；无人通过搬避险册代替躲避。水脉余量20、汲水桶0、丙缸0、涵洞水6均为真实有限库存。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E069` | 主队开始转向干谷 | `E069.1` | `E069.1` → `E069.1` |
| `E070` | 主队沿南绕路到干谷口 | `E070.1` → `E070.2` | `E070.1` → `E070.2` |
| `E071` | 管事报黑风暴预警 | `E071.1` → `E071.2` | `E071.1` → `E071.2` |
| `E072` | 书吏就地归入货队 | `E072.1` | `E072.1` → `E072.1` |
| `E073` | 配给吏就地归入水队 | `E073.1` | `E073.1` → `E073.1` |
| `E074` | 向导就地随货队 | `E074.1` | `E074.1` → `E074.1` |
| `E075` | 埋缸组就地随货队 | `E075.1` | `E075.1` → `E075.1` |
| `E076` | 先遣组就地随货队 | `E076.1` | `E076.1` → `E076.1` |
| `E077` | 驮货队开始入避 | `E077.1` → `E077.2` → `E077.3` | `E077.1` → `E077.3` |
| `E078` | 水驮队开始入避 | `E078.1` → `E078.2` → `E078.3` | `E078.1` → `E078.3` |
| `E079` | 风暴把驼夫冲离队伍 | `E079.1` → `E079.2` → `E079.3` | `E079.1` → `E079.3` |
| `E080` | 失联驼夫体力衰弱 | `E080.1` | `E080.1` → `E080.1` |
| `E081` | 管事写货队避险册 | `E081.1` | `E081.1` → `E081.1` |
| `E082` | 配给吏写水队避险册 | `E082.1` | `E082.1` → `E082.1` |
| `E083` | 风暴过境解除避险令 | `E083.1` | `E083.1` → `E083.1` |
| `E084` | 驮货队实际出岩窝回谷口 | `E084.1` → `E084.2` | `E084.1` → `E084.2` |
| `E085` | 水队实际出涵洞回谷口 | `E085.1` → `E085.2` | `E085.1` → `E085.2` |
| `E086` | 管事登记货队出避 | `E086.1` | `E086.1` → `E086.1` |
| `E087` | 配给吏登记水队出避 | `E087.1` | `E087.1` → `E087.1` |
| `E088` | 管事实际点名点驮 | `E088.1` → `E088.2` | `E088.1` → `E088.2` |
| `E089` | 先遣组持标到水脉湾 | `E089.1` | `E089.1` → `E089.1` |
| `E090` | 先遣组开始探水 | `E090.1` → `E090.2` → `E090.3` | `E090.1` → `E090.3` |
| `E091` | 埋缸组携空桶到水脉湾 | `E091.1` → `E091.2` | `E091.1` → `E091.2` |
| `E092` | 工组将同批二十囊装入汲水桶 | `E092.1` | `E092.1` → `E092.1` |
| `E093` | 工组携满桶到丙位 | `E093.1` | `E093.1` → `E093.1` |
| `E094` | 工组开挖丙坑 | `E094.1` → `E094.2` → `E094.3` | `E094.1` → `E094.3` |
| `E095` | 工组倒满桶入丙缸 | `E095.1` → `E095.2` → `E095.3` | `E095.1` → `E095.3` |
| `E096` | 工组将同批二十囊注入丙缸 | `E096.1` | `E096.1` → `E096.1` |
| `E097` | 先遣组到谷口集结岔验起始足迹 | `E097.1` | `E097.1` → `E097.1` |
| `E098` | 先遣组勘定踪线朝向 | `E098.1` → `E098.2` | `E098.1` → `E098.2` |
| `E099` | 驮货队携管事与驼群到沙埋货列 | `E099.1` | `E099.1` → `E099.1` |
| `E100` | 管事率队开始刨沙抢救 | `E100.1` → `E100.2` → `E100.3` | `E100.1` → `E100.3` |
| `E101` | 驮货队带已救杂货返回谷口 | `E101.1` | `E101.1` → `E101.1` |
| `E102` | 书吏整理风向记录 | `E102.1` → `E102.2` | `E102.1` → `E102.2` |
| `E103` | 配给吏返回涵洞核水 | `E103.1` | `E103.1` → `E103.1` |
| `E104` | 配给吏实际清点涵洞水 | `E104.1` → `E104.2` | `E104.1` → `E104.2` |
| `E105` | 配给吏回谷口 | `E105.1` → `E105.2` | `E105.1` → `E105.2` |
| `E106` | 管事写失踪家信 | `E106.1` → `E106.2` → `E106.3` | `E106.1` → `E106.3` |
| `E107` | 支撑工组开始加固涵洞架 | `E107.1` → `E107.2` → `E107.3` | `E107.1` → `E107.3` |
| `E108` | 管事同地调整水驮 | `E108.1` → `E108.2` | `E108.1` → `E108.2` |
| `E109` | 埋缸组回谷口 | `E109.1` → `E109.2` | `E109.1` → `E109.2` |
| `E110` | 先遣组回谷口 | `E110.1` → `E110.2` | `E110.1` → `E110.2` |
| `E111` | 货队在谷口归主队 | `E111.1` | `E111.1` → `E111.1` |
| `E112` | 水队在谷口归主队 | `E112.1` | `E112.1` → `E112.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| `E069.1` | instant | 主队开始转向干谷 | convoy.phase=marching | `CA108`：`E059.2` + `E067.2` + `E068.2` + `E054.2` + `E066.1` | 上轮工作与归队完成 | `A065` + `A040` + `A039` |
| `E070.1` | instant | 主队沿南绕路到干谷口 | convoy holder=canyon_mouth | `CA109`：`E069.1` | 启动后实到谷口 | `A013` + `A040` + `A039` |
| `E070.2` | instant | 主队在谷口停步 | convoy.phase=camped | `CA110`：`E070.1` | 等候分队的真实基准 | `A066` + `A040` + `A039` |
| `E071.1` | instant | 管事报黑风暴预警 | warning_board.note=西北风墙压来 | `CA111`：`E070.2` + `E053.2` | 有云观察并已到谷口 | `A115` + `A126` + `A044` + `A073` + `A016` |
| `E071.2` | instant | 风墙压到，避险令生效 | warning_board.phase=active | `CA112`：`E071.1` | 实际危险窗口开始 | `A140` + `A126` + `A073` |
| `E072.1` | instant | 书吏就地归入货队 | scribe holder=cargo_team | `CA113`：`E071.2` | 先确定真实避险承载 | `A064` + `A046` + `A041` + `A016` + `A039` |
| `E073.1` | instant | 配给吏就地归入水队 | ration_clerk holder=water_team | `CA114`：`E071.2` | 另一避险分队 | `A064` + `A045` + `A042` + `A016` + `A039` |
| `E074.1` | instant | 向导就地随货队 | guide holder=cargo_team | `CA115`：`E071.2` | 同格加入 | `A064` + `A047` + `A041` + `A016` + `A039` |
| `E075.1` | instant | 埋缸组就地随货队 | dig_crew holder=cargo_team | `CA116`：`E071.2` | 独立加入 | `A064` + `A024` + `A041` + `A069` + `A039` |
| `E076.1` | instant | 先遣组就地随货队 | marker_crew holder=cargo_team | `CA117`：`E071.2` | 独立加入 | `A064` + `A048` + `A041` + `A069` + `A039` |
| `E077.1` | start | 驮货队开始入避 | cargo_team.phase=evacuating | `CA118`：`E072.1` + `E074.1` + `E075.1` + `E076.1` | 人员已分入货队 | `A141` + `A041` + `A039` |
| `E078.1` | start | 水驮队开始入避 | water_team.phase=evacuating | `CA119`：`E073.1` | 同刻开始另一行动 | `A141` + `A042` + `A039` |
| `E079.1` | instant | 风暴把驼夫冲离队伍 | lost_driver holder=canyon_mouth | `CA120`：`E077.1` + `E078.1` | 原随货队，尚在谷口时同格脱离 | `A139` + `A142` + `A016` |
| `E079.2` | instant | 被冲散驼夫沿谷路偏至踪线深处 | lost_driver holder=lost_track | `CA121`：`E079.1` | 被迫位移仍逐开放邻边 | `A139` + `A142` + `A016` |
| `E079.3` | instant | 被冲散驼夫陷入失联 | lost_driver.phase=lost | `CA122`：`E079.2` | 实际人物状态，非清点册创造人；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A143` + `A142` + `A016` |
| `E080.1` | instant | 失联驼夫体力衰弱 | lost_driver.health=weak | `CA123`：`E079.2` | 实际人物状态，非清点册创造人；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A144` + `A142` + `A016` |
| `E077.2` | progress | 驮货队到岩窝 | cargo_team holder=rock_niche | `CA124`：`E079.1` + `E077.1` | 人员冲散后主体实走入避 | `A013` + `A041` + `A039` |
| `E078.2` | progress | 水驮队到涵洞 | water_team holder=culvert_hole | `CA125`：`E078.1` | 独立逐边入避 | `A013` + `A042` + `A039` |
| `E077.3` | end | 货队在岩窝藏稳 | cargo_team.phase=sheltered | `CA126`：`E077.2` | 到场后状态改变 | `A145` + `A041` + `A039` |
| `E078.3` | end | 水队在涵洞藏稳 | water_team.phase=sheltered | `CA127`：`E078.2` | 到場后状態改变 | `A145` + `A042` + `A039` |
| `E081.1` | instant | 管事写货队避险册 | cargo_shelter_book记岩窝已入避 | `CA128`：`E077.3` | 册随管事在岩窝 | `A116` + `A127` + `A044` + `A072` + `A016` |
| `E082.1` | instant | 配给吏写水队避险册 | water_shelter_book记涵洞已入避 | `CA129`：`E078.3` | 册随配给吏在涵洞 | `A116` + `A128` + `A045` + `A072` + `A016` |
| `E083.1` | instant | 风暴过境解除避险令 | warning_board.phase=clear | `CA130`：`E081.1` + `E082.1` + `E079.3` + `E080.1` | 危险结束后才可普通出避 | `A146` + `A126` + `A073` |
| `E084.1` | instant | 驮货队实际出岩窝回谷口 | cargo_team holder=canyon_mouth | `CA131`：`E083.1` | 出避位置变化独立于记录 | `A013` + `A041` + `A039` |
| `E085.1` | instant | 水队实际出涵洞回谷口 | water_team holder=canyon_mouth | `CA132`：`E083.1` | 禁令已解除 | `A013` + `A042` + `A039` |
| `E084.2` | instant | 货队结束避险停在谷口 | cargo_team.phase=camped | `CA133`：`E084.1` | 真实不再处于sheltered | `A066` + `A041` + `A039` |
| `E085.2` | instant | 水队结束避险停在谷口 | water_team.phase=camped | `CA134`：`E085.1` | 独立结束状态 | `A066` + `A042` + `A039` |
| `E086.1` | instant | 管事登记货队出避 | cargo_shelter_book追加谷口出避结束 | `CA135`：`E084.2` | 已实际退出 | `A116` + `A127` + `A044` + `A072` + `A016` |
| `E087.1` | instant | 配给吏登记水队出避 | water_shelter_book追加谷口出避结束 | `CA136`：`E085.2` | 已实际退出 | `A116` + `A128` + `A045` + `A072` + `A016` |
| `E088.1` | instant | 管事实际点名点驮 | muster_book.phase=counted | `CA137`：`E086.1` + `E087.1` | 两队实返再合点 | `A147` + `A129` + `A044` + `A142` + `A020` + `A016` |
| `E088.2` | instant | 管事写缺员结果 | muster_book.content记缺同一名驼夫，盐40布25水10仍在 | `CA138`：`E088.1` | 实点后另写结论 | `A117` + `A129` + `A044` + `A020` + `A016` |
| `E089.1` | instant | 先遣组持标到水脉湾 | marker_crew holder=vein_bend | `CA139`：`E088.2` | 清点后再派探水 | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E090.1` | start | 先遣组开始探水 | vein_source.status=surveying | `CA140`：`E089.1` | 现场真实探查阶段 | `A148` + `A149` + `A048` + `A068` + `A069` |
| `E090.2` | end | 探得有限可汲水脉 | vein_source.status=found，stock仍20 | `CA141`：`E090.1` | 发现不凭空加水 | `A150` + `A149` + `A048` + `A068` + `A069` |
| `E090.3` | instant | 先遣组记水脉发现 | vein_note.content记湾地可汲20 | `CA142`：`E090.2` | 只补图注 | `A118` + `A130` + `A048` + `A020` + `A069` |
| `E091.1` | instant | 埋缸组携空桶到水脉湾 | dig_crew holder=vein_bend | `CA143`：`E090.3` | 同地才能取水 | `A013` + `A024` + `A151` + `A069` + `A068` |
| `E091.2` | instant | 工组从水脉汲出二十囊 | vein_source.stock20→0 | `CA144`：`E091.1` | 水脉与桶两端守恒；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A056` + `A149` + `A151` + `A024` + `A068` + `A069` |
| `E092.1` | instant | 工组将同批二十囊装入汲水桶 | water_barrel.stock0→20 | `CA145`：`E091.1` | 水脉与桶两端守恒；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A057` + `A149` + `A151` + `A024` + `A068` + `A069` |
| `E093.1` | instant | 工组携满桶到丙位 | dig_crew holder=tank_bing | `CA146`：`E091.2` + `E092.1` | 不能隔地灌丙缸 | `A013` + `A024` + `A151` + `A069` + `A068` |
| `E094.1` | start | 工组开挖丙坑 | tank_bing.status=digging | `CA147`：`E093.1` | 缸位实到 | `A005` + `A131` + `A024` + `A068` + `A069` |
| `E094.2` | progress | 丙坑挖成 | tank_bing.status=pit_ready | `CA148`：`E094.1` | 独立中间阶段 | `A058` + `A131` + `A024` + `A068` + `A069` |
| `E094.3` | end | 丙缸埋定 | tank_bing.status=buried，stock0 | `CA149`：`E094.2` | 土建不加水 | `A059` + `A131` + `A024` + `A068` + `A069` |
| `E095.1` | instant | 工组倒出桶中二十囊水 | water_barrel.stock20→0 | `CA150`：`E094.3` | 实际运输后灌注；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A056` + `A151` + `A131` + `A024` + `A068` + `A069` |
| `E096.1` | instant | 工组将同批二十囊注入丙缸 | tank_bing.stock0→20 | `CA151`：`E094.3` | 实际运输后灌注；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A057` + `A151` + `A131` + `A024` + `A068` + `A069` |
| `E095.2` | instant | 工组核数丙缸 | tank_bing.checked_stock=20 | `CA152`：`E095.1` + `E096.1` | 后记录实量 | `A060` + `A131` + `A024` + `A068` + `A069` |
| `E095.3` | instant | 工组立独立丙标 | marker_bing.phase=set | `CA153`：`E095.2` | 甲乙桩仍留原地 | `A006` + `A152` + `A024` + `A070` + `A069` |
| `E097.1` | instant | 先遣组到谷口集结岔验起始足迹 | marker_crew holder=canyon_gather | `CA154`：`E090.3` | 只查线索起点，未到失踪人所在处 | `A013` + `A048` + `A069` |
| `E098.1` | instant | 先遣组勘定踪线朝向 | trace_origin.phase=identified | `CA155`：`E097.1` | 现场勘验 | `A083` + `A153` + `A048` + `A073` + `A069` |
| `E098.2` | instant | 先遣组登记失踪线索 | lost_track_book.content记通向踪线深处 | `CA156`：`E098.1` | 未宣称已救回本人 | `A119` + `A132` + `A048` + `A020` + `A069` |
| `E099.1` | instant | 驮货队携管事与驼群到沙埋货列 | cargo_team holder=buried_row | `CA157`：`E088.2` | 抢救对象与承载驼群须同地 | `A013` + `A041` + `A028` + `A044` + `A039` + `A017` + `A016` |
| `E100.1` | start | 管事率队开始刨沙抢救 | buried_goods.status=uncovering | `CA158`：`E099.1` | 与丙坑开工同刻，作用不同地点对象 | `A154` + `A133` + `A044` + `A018` + `A016` |
| `E100.2` | end | 同批杂货露出 | buried_goods.status=exposed | `CA159`：`E100.1` | 刨沙结束还未上驮 | `A155` + `A133` + `A044` + `A018` + `A016` |
| `E100.3` | instant | 管事将露出杂货放上驼背 | buried_goods holder=camel_train | `CA160`：`E100.2` | 真实同地装载 | `A120` + `A133` + `A028` + `A044` + `A018` + `A017` + `A016` |
| `E101.1` | instant | 驮货队带已救杂货返回谷口 | cargo_team holder=canyon_mouth | `CA161`：`E100.3` | 之后方可同水队调驮 | `A013` + `A041` + `A039` |
| `E102.1` | instant | 书吏整理风向记录 | wind_book.content记西北风及过境 | `CA162`：`E083.1` | 随身册记已知天气 | `A121` + `A134` + `A046` + `A020` + `A016` |
| `E102.2` | instant | 书吏归档风向册 | wind_book.archived=true | `CA163`：`E102.1` | 记录与归档分开 | `A156` + `A134` + `A046` + `A020` + `A016` |
| `E103.1` | instant | 配给吏返回涵洞核水 | ration_clerk holder=culvert_hole | `CA164`：`E088.2` | 点名后派遣，实到库存处 | `A013` + `A045` + `A016` |
| `E104.1` | instant | 配给吏实际清点涵洞水 | culvert_reserve.checked_stock=6，stock仍6 | `CA165`：`E103.1` | 只核数不耗水 | `A060` + `A157` + `A045` + `A068` + `A016` |
| `E104.2` | instant | 配给吏写清点册 | cistern_book.content记实际6 | `CA166`：`E104.1` | 实查先于册 | `A123` + `A136` + `A045` + `A020` + `A016` |
| `E105.1` | instant | 配给吏回谷口 | ration_clerk holder=canyon_mouth | `CA167`：`E104.2` | 普通返程已过风暴 | `A013` + `A045` + `A016` |
| `E105.2` | instant | 配给吏归水队 | ration_clerk holder=water_team | `CA168`：`E105.1` | 同格加入 | `A064` + `A045` + `A042` + `A016` + `A039` |
| `E106.1` | instant | 管事写失踪家信 | family_letter.content=驼夫失踪正在寻回 | `CA169`：`E088.2` | 实际失踪消息 | `A067` + `A158` + `A044` + `A020` + `A016` |
| `E106.2` | instant | 管事在谷口交信使 | family_letter holder=messenger | `CA170`：`E106.1` + `E101.1` | 信使初在谷口，实交托寄 | `A110` + `A158` + `A159` + `A044` + `A020` + `A016` |
| `E106.3` | instant | 管事记已交托传信 | family_book.content记托信使传送家眷 | `CA171`：`E106.2` | 不声称未观测的家眷签收 | `A124` + `A137` + `A044` + `A020` + `A016` |
| `E107.1` | start | 支撑工组开始加固涵洞架 | culvert_support.phase=reinforcing | `CA172`：`E088.2` | 原工组已在涵洞支架处 | `A160` + `A161` + `A138` + `A073` + `A069` |
| `E107.2` | end | 涵洞实际支架加固完毕 | culvert_support.phase=reinforced | `CA173`：`E107.1` | 实体变稳，不只写工组ready | `A125` + `A161` + `A138` + `A073` + `A069` |
| `E107.3` | instant | 工组记涵洞加固 | support_book.content记支架稳固 | `CA174`：`E107.2` | 成果单独记册 | `A067` + `A162` + `A138` + `A020` + `A069` |
| `E108.1` | instant | 管事同地调整水驮 | water_load holder由water_train转camel_train | `CA175`：`E101.1` + `E104.2` | 谷口两驼群已同地，救货及核水齐备 | `A122` + `A038` + `A028` + `A043` + `A044` + `A018` + `A017` + `A016` |
| `E108.2` | instant | 管事记调整结果 | adjust_book.content记水10并归货驼群 | `CA176`：`E108.1` | 实驮先于册 | `A067` + `A135` + `A044` + `A020` + `A016` |
| `E109.1` | instant | 埋缸组回谷口 | dig_crew holder=canyon_mouth | `CA177`：`E095.3` | 缸成返程 | `A013` + `A024` + `A069` |
| `E109.2` | instant | 埋缸组归主队 | dig_crew holder=convoy | `CA178`：`E109.1` | 同格归队 | `A064` + `A024` + `A040` + `A069` + `A039` |
| `E110.1` | instant | 先遣组回谷口 | marker_crew holder=canyon_mouth | `CA179`：`E098.2` | 线索登记后归队 | `A013` + `A048` + `A069` |
| `E110.2` | instant | 先遣组归主队 | marker_crew holder=convoy | `CA180`：`E110.1` | 同格归队 | `A064` + `A048` + `A040` + `A069` + `A039` |
| `E111.1` | instant | 货队在谷口归主队 | cargo_team holder=convoy | `CA181`：`E108.2` + `E106.3` | 实返谷口后方可重新嵌入 | `A064` + `A041` + `A040` + `A039` |
| `E112.1` | instant | 水队在谷口归主队 | water_team holder=convoy | `CA182`：`E108.2` + `E105.2` | 实返且核水人归队后重新嵌入 | `A064` + `A042` + `A040` + `A039` |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A115` | logic | 风暴预警文字note | `E071.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A116` | logic | 实际入出避后分册登记 | `E081.1`、`E082.1`、`E086.1`、`E087.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A117` | logic | 已清点缺员结果记录 | `E088.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A118` | logic | 已发现水脉图注 | `E090.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A119` | logic | 已查起始足迹记录 | `E098.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A120` | logic | 已露出杂货同地上驮，只写holder | `E100.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A121` | logic | 风向内容整理 | `E102.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A122` | logic | 同地水驮转另一驼群，只写holder | `E108.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A123` | logic | 已清点涵洞水记录 | `E104.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A124` | logic | 已托付信使传信记录 | `E106.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A125` | logic | 实际支架加固完成phase | `E107.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A126` | item | 谷口风暴预警牌，初clear | `E071.1`、`E071.2`、`E083.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A127` | item | 管事随身货队避险册 | `E081.1`、`E086.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A128` | item | 配给吏随身水队避险册 | `E082.1`、`E087.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A129` | item | 管事随身清点册 | `E088.1`、`E088.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A130` | item | 先遣组随身水脉图注 | `E090.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A131` | item | 丙位空缸，初0 | `E094.1`、`E094.2`、`E094.3`、`E095.1`、`E096.1`、`E095.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A132` | item | 先遣组随身足迹册 | `E098.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A133` | item | 沙埋杂货，同一批2驮 | `E100.1`、`E100.2`、`E100.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A134` | item | 书吏随身风向册 | `E102.1`、`E102.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A135` | item | 管事随身调驮册 | `E108.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A136` | item | 配给吏随身涵洞水册 | `E104.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A137` | item | 管事随身传信簿 | `E106.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A138` | item | 初在涵洞的支架工组 | `E107.1`、`E107.2`、`E107.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A139` | logic | 仅风暴对该驼夫的逐邻边外力位移，写holder | `E079.1`、`E079.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A140` | logic | 风暴危险窗口active | `E071.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A141` | logic | 单队开始入避phase=evacuating | `E077.1`、`E078.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A142` | item | 同一名驼夫，初随货队且walking | `E079.1`、`E079.2`、`E079.3`、`E080.1`、`E088.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A143` | logic | 驼夫真实失联phase=lost | `E079.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A144` | logic | 驼夫实际衰弱health=weak | `E080.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A145` | logic | 单队入避藏稳phase=sheltered | `E077.3`、`E078.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A146` | logic | 风暴过境phase=clear | `E083.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A147` | logic | 名驮实际清点完成phase=counted | `E088.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A148` | logic | 水源现场探查开始status=surveying | `E090.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A149` | item | 水脉湾有限可汲水20 | `E090.1`、`E090.2`、`E091.2`、`E092.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A150` | logic | 水脉探得status=found，不加量 | `E090.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A151` | item | 埋缸组随身空汲水桶，容量20 | `E091.1`、`E091.2`、`E092.1`、`E093.1`、`E095.1`、`E096.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A152` | item | 独立丙标 | `E095.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A153` | item | 集结岔处起始足迹 | `E098.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A154` | logic | 实际刨沙开始status=uncovering | `E100.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A155` | logic | 杂货露出status=exposed | `E100.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A156` | logic | 已整理记录归档archived=true | `E102.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A157` | item | 涵洞原存水6 | `E104.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A158` | item | 管事随身空家信纸 | `E106.1`、`E106.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A159` | item | 谷口信使 | `E106.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A160` | logic | 支架加固开始phase=reinforcing | `E107.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A161` | item | 涵洞实际支架 | `E107.1`、`E107.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A162` | item | 支架组随身加固册 | `E107.3` | Round 预置 | Round 预置 | Agent 构造 Item |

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

## 事件时序图

```mermaid
flowchart LR
  N_E053_2["E053.2<br/>既有事件"]
  N_E054_2["E054.2<br/>既有事件"]
  N_E059_2["E059.2<br/>既有事件"]
  N_E066_1["E066.1<br/>既有事件"]
  N_E067_2["E067.2<br/>既有事件"]
  N_E068_2["E068.2<br/>既有事件"]
  N_E069_1["E069.1<br/>主队开始转向干谷"]
  N_E070_1["E070.1<br/>主队沿南绕路到干谷口"]
  N_E070_2["E070.2<br/>主队在谷口停步"]
  N_E071_1["E071.1<br/>管事报黑风暴预警"]
  N_E071_2["E071.2<br/>风墙压到，避险令生效"]
  N_E072_1["E072.1<br/>书吏就地归入货队"]
  N_E073_1["E073.1<br/>配给吏就地归入水队"]
  N_E074_1["E074.1<br/>向导就地随货队"]
  N_E075_1["E075.1<br/>埋缸组就地随货队"]
  N_E076_1["E076.1<br/>先遣组就地随货队"]
  N_E077_1["E077.1<br/>驮货队开始入避"]
  N_E077_2["E077.2<br/>驮货队到岩窝"]
  N_E077_3["E077.3<br/>货队在岩窝藏稳"]
  N_E078_1["E078.1<br/>水驮队开始入避"]
  N_E078_2["E078.2<br/>水驮队到涵洞"]
  N_E078_3["E078.3<br/>水队在涵洞藏稳"]
  N_E079_1["E079.1<br/>风暴把驼夫冲离队伍"]
  N_E079_2["E079.2<br/>被冲散驼夫沿谷路偏至踪线深处"]
  N_E079_3["E079.3<br/>被冲散驼夫陷入失联"]
  N_E080_1["E080.1<br/>失联驼夫体力衰弱"]
  N_E081_1["E081.1<br/>管事写货队避险册"]
  N_E082_1["E082.1<br/>配给吏写水队避险册"]
  N_E083_1["E083.1<br/>风暴过境解除避险令"]
  N_E084_1["E084.1<br/>驮货队实际出岩窝回谷口"]
  N_E084_2["E084.2<br/>货队结束避险停在谷口"]
  N_E085_1["E085.1<br/>水队实际出涵洞回谷口"]
  N_E085_2["E085.2<br/>水队结束避险停在谷口"]
  N_E086_1["E086.1<br/>管事登记货队出避"]
  N_E087_1["E087.1<br/>配给吏登记水队出避"]
  N_E088_1["E088.1<br/>管事实际点名点驮"]
  N_E088_2["E088.2<br/>管事写缺员结果"]
  N_E089_1["E089.1<br/>先遣组持标到水脉湾"]
  N_E090_1["E090.1<br/>先遣组开始探水"]
  N_E090_2["E090.2<br/>探得有限可汲水脉"]
  N_E090_3["E090.3<br/>先遣组记水脉发现"]
  N_E091_1["E091.1<br/>埋缸组携空桶到水脉湾"]
  N_E091_2["E091.2<br/>工组从水脉汲出二十囊"]
  N_E092_1["E092.1<br/>工组将同批二十囊装入汲水桶"]
  N_E093_1["E093.1<br/>工组携满桶到丙位"]
  N_E094_1["E094.1<br/>工组开挖丙坑"]
  N_E094_2["E094.2<br/>丙坑挖成"]
  N_E094_3["E094.3<br/>丙缸埋定"]
  N_E095_1["E095.1<br/>工组倒出桶中二十囊水"]
  N_E095_2["E095.2<br/>工组核数丙缸"]
  N_E095_3["E095.3<br/>工组立独立丙标"]
  N_E096_1["E096.1<br/>工组将同批二十囊注入丙缸"]
  N_E097_1["E097.1<br/>先遣组到谷口集结岔验起始足迹"]
  N_E098_1["E098.1<br/>先遣组勘定踪线朝向"]
  N_E098_2["E098.2<br/>先遣组登记失踪线索"]
  N_E099_1["E099.1<br/>驮货队携管事与驼群到沙埋货列"]
  N_E100_1["E100.1<br/>管事率队开始刨沙抢救"]
  N_E100_2["E100.2<br/>同批杂货露出"]
  N_E100_3["E100.3<br/>管事将露出杂货放上驼背"]
  N_E101_1["E101.1<br/>驮货队带已救杂货返回谷口"]
  N_E102_1["E102.1<br/>书吏整理风向记录"]
  N_E102_2["E102.2<br/>书吏归档风向册"]
  N_E103_1["E103.1<br/>配给吏返回涵洞核水"]
  N_E104_1["E104.1<br/>配给吏实际清点涵洞水"]
  N_E104_2["E104.2<br/>配给吏写清点册"]
  N_E105_1["E105.1<br/>配给吏回谷口"]
  N_E105_2["E105.2<br/>配给吏归水队"]
  N_E106_1["E106.1<br/>管事写失踪家信"]
  N_E106_2["E106.2<br/>管事在谷口交信使"]
  N_E106_3["E106.3<br/>管事记已交托传信"]
  N_E107_1["E107.1<br/>支撑工组开始加固涵洞架"]
  N_E107_2["E107.2<br/>涵洞实际支架加固完毕"]
  N_E107_3["E107.3<br/>工组记涵洞加固"]
  N_E108_1["E108.1<br/>管事同地调整水驮"]
  N_E108_2["E108.2<br/>管事记调整结果"]
  N_E109_1["E109.1<br/>埋缸组回谷口"]
  N_E109_2["E109.2<br/>埋缸组归主队"]
  N_E110_1["E110.1<br/>先遣组回谷口"]
  N_E110_2["E110.2<br/>先遣组归主队"]
  N_E111_1["E111.1<br/>货队在谷口归主队"]
  N_E112_1["E112.1<br/>水队在谷口归主队"]
  N_E053_2 --> N_E071_1
  N_E054_2 --> N_E069_1
  N_E059_2 --> N_E069_1
  N_E066_1 --> N_E069_1
  N_E067_2 --> N_E069_1
  N_E068_2 --> N_E069_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E070_2
  N_E070_2 --> N_E071_1
  N_E071_1 --> N_E071_2
  N_E071_2 --> N_E072_1
  N_E071_2 --> N_E073_1
  N_E071_2 --> N_E074_1
  N_E071_2 --> N_E075_1
  N_E071_2 --> N_E076_1
  N_E072_1 --> N_E077_1
  N_E073_1 --> N_E078_1
  N_E074_1 --> N_E077_1
  N_E075_1 --> N_E077_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E077_2
  N_E077_1 --> N_E079_1
  N_E077_2 --> N_E077_3
  N_E077_3 --> N_E081_1
  N_E078_1 --> N_E078_2
  N_E078_1 --> N_E079_1
  N_E078_2 --> N_E078_3
  N_E078_3 --> N_E082_1
  N_E079_1 --> N_E077_2
  N_E079_1 --> N_E079_2
  N_E079_2 --> N_E079_3
  N_E079_2 --> N_E080_1
  N_E079_3 --> N_E083_1
  N_E080_1 --> N_E083_1
  N_E081_1 --> N_E083_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E085_1
  N_E083_1 --> N_E102_1
  N_E084_1 --> N_E084_2
  N_E084_2 --> N_E086_1
  N_E085_1 --> N_E085_2
  N_E085_2 --> N_E087_1
  N_E086_1 --> N_E088_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E088_2
  N_E088_2 --> N_E089_1
  N_E088_2 --> N_E099_1
  N_E088_2 --> N_E103_1
  N_E088_2 --> N_E106_1
  N_E088_2 --> N_E107_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E090_2
  N_E090_2 --> N_E090_3
  N_E090_3 --> N_E091_1
  N_E090_3 --> N_E097_1
  N_E091_1 --> N_E091_2
  N_E091_1 --> N_E092_1
  N_E091_2 --> N_E093_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E094_2
  N_E094_2 --> N_E094_3
  N_E094_3 --> N_E095_1
  N_E094_3 --> N_E096_1
  N_E095_1 --> N_E095_2
  N_E095_2 --> N_E095_3
  N_E095_3 --> N_E109_1
  N_E096_1 --> N_E095_2
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E098_2
  N_E098_2 --> N_E110_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E100_2
  N_E100_2 --> N_E100_3
  N_E100_3 --> N_E101_1
  N_E101_1 --> N_E106_2
  N_E101_1 --> N_E108_1
  N_E102_1 --> N_E102_2
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E104_2
  N_E104_2 --> N_E105_1
  N_E104_2 --> N_E108_1
  N_E105_1 --> N_E105_2
  N_E105_2 --> N_E112_1
  N_E106_1 --> N_E106_2
  N_E106_2 --> N_E106_3
  N_E106_3 --> N_E111_1
  N_E107_1 --> N_E107_2
  N_E107_2 --> N_E107_3
  N_E108_1 --> N_E108_2
  N_E108_2 --> N_E111_1
  N_E108_2 --> N_E112_1
  N_E109_1 --> N_E109_2
  N_E110_1 --> N_E110_2
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| `CC009` | starts_together | `E094.1` | `E094.1` | `E100.1` | `E100.1` |
| `CC010` | starts_together | `E077.1` | `E077.1` | `E078.1` | `E078.1` |
| `CC011` | starts_together | `E079.3` | `E079.3` | `E080.1` | `E080.1` |
| `CC012` | starts_together | `E091.2` | `E091.2` | `E092.1` | `E092.1` |
| `CC013` | starts_together | `E095.1` | `E095.1` | `E096.1` | `E096.1` |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | `asset_path` |
| --- | --- | --- | --- |
| `A126` | warning_board | 风暴牌 | Assets/objects/Li/marker.json |
| `A127` | cargo_shelter_book | 货队避险册 | Assets/objects/Li/document.json |
| `A128` | water_shelter_book | 水队避险册 | Assets/objects/Li/document.json |
| `A129` | muster_book | 清点册 | Assets/objects/Li/document.json |
| `A130` | vein_note | 水脉图注 | Assets/objects/Li/document.json |
| `A131` | tank_bing | 丙缸 | Assets/objects/Li/barrel.json |
| `A132` | lost_track_book | 足迹册 | Assets/objects/Li/document.json |
| `A133` | buried_goods | 沙埋杂货 | Assets/objects/Li/supply_sack.json |
| `A134` | wind_book | 风向册 | Assets/objects/Li/document.json |
| `A135` | adjust_book | 调驮册 | Assets/objects/Li/document.json |
| `A136` | cistern_book | 涵洞水册 | Assets/objects/Li/document.json |
| `A137` | family_book | 家眷传信簿 | Assets/objects/Li/document.json |
| `A138` | shaft_crew | 支架工组 | Assets/objects/Li/artisan.json |
| `A142` | lost_driver | 同一驼夫 | Assets/objects/Li/traveler.json |
| `A149` | vein_source | 有限水脉 | Assets/objects/Li/barrel.json |
| `A151` | water_barrel | 汲水桶 | Assets/objects/Li/barrel.json |
| `A152` | marker_bing | 丙标 | Assets/objects/Li/marker.json |
| `A153` | trace_origin | 起始足迹 | Assets/objects/Li/marker.json |
| `A157` | culvert_reserve | 涵洞存水 | Assets/objects/Li/barrel.json |
| `A158` | family_letter | 家信 | Assets/objects/Li/document.json |
| `A159` | messenger | 信使 | Assets/objects/Li/traveler.json |
| `A161` | culvert_support | 涵洞支架 | Assets/objects/Li/marker.json |
| `A162` | support_book | 加固册 | Assets/objects/Li/document.json |
