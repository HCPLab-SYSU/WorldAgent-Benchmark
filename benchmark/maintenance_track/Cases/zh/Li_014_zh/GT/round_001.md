# Round 1 详解

## 本轮 Input

> # Round 1：出发与设点
>
> 商队在营地编组场集结，管事把盐四十驮、布二十五驮分别安在驮货队的驮驼上，把水十驮安在水驮队的水驼上，三项装载都实际完成后记编组册。配给棚的配给吏与日志帐的书吏随后同刻开笔：配给册写定每人每日半囊，不得再改；书吏立行程日志。
>
> 日志立册后，持标的先遣组前往沙缘外首段标位选址、写选址条；埋缸工组也沿路到该处，才开始掘坑，坑成后埋定空缸甲。标位旁封存的二十囊备水全部注入缸中，来源清零，缸中实际二十囊，核数登记；缸容二十囊。灌水完毕先立缸旁标桩，再立首段路标。两组完成后回到沙缘营地等候，不能隔地掘坑立标。
>
> 营地管事在编组后分别清点盐、布，另记清点册；开始查验两支驼群，查毕确认可行，再记查验册。向导从向导棚到编组场，验驼后受聘并签聘契，随队带路。配给吏宣读水规，未设路标处不得离队独行，持标的先遣设标与埋缸联合作业不在此限；随后管事在编组场检补备用空水囊，使其完好，再记缝补条。盐布清点后，管事开始沙橇验载，验毕确认可用并记册。配给吏另宣读营灯定例，记明固定烛火数目。
>
> 向导就位、水囊补好、沙橇和驼群检验完成，书吏与配给吏也走回编组场入队后，商队才开始首程。两支队伍、人员、驮畜及随身物随商队沿出发土丘到沙缘，再实际进入沙缘营地。书吏记录已抵达的位置，商队扎营后另记营地册。先遣组与埋缸工组在这里归队。行进册只是记录，不代替队伍走路。

## 事件、结构可用性与矛盾探针

初态：商队、驮货队、水驮队、两支驼群、管事和两工组在编组场。驮货队/水驮队属于商队，驼群分别随相应队伍；盐布水尚在场地。向导在向导棚，配给吏在配给棚，书吏在日志帐。工组携作业标许可，甲缸及其二十囊密封备水已预置首段标位。备用水囊空且待补。全部移动按真实 holder 链逐边，分离/归队只能在同格发生。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E001` | 管事装盐驮 | `E001.1` → `E001.2` | `E001.1` → `E001.2` |
| `E002` | 管事装布驮 | `E002.1` | `E002.1` → `E002.1` |
| `E003` | 管事装水驮 | `E003.1` | `E003.1` → `E003.1` |
| `E004` | 配给吏核定配给 | `E004.1` | `E004.1` → `E004.1` |
| `E005` | 书吏立行程日志 | `E005.1` | `E005.1` → `E005.1` |
| `E006` | 先遣组持作业标到首段标位 | `E006.1` | `E006.1` → `E006.1` |
| `E007` | 先遣组现场选址写条 | `E007.1` | `E007.1` → `E007.1` |
| `E008` | 埋缸工组持标到甲缸位 | `E008.1` | `E008.1` → `E008.1` |
| `E009` | 工组开掘甲缸坑 | `E009.1` → `E009.2` → `E009.3` | `E009.1` → `E009.3` |
| `E010` | 工组把备水注入甲缸 | `E010.1` → `E010.2` | `E010.1` → `E010.2` |
| `E011` | 工组将同批二十囊注入甲缸 | `E011.1` | `E011.1` → `E011.1` |
| `E012` | 先遣组立甲缸标桩 | `E012.1` | `E012.1` → `E012.1` |
| `E013` | 先遣组立首段路标 | `E013.1` | `E013.1` → `E013.1` |
| `E014` | 埋缸工组返回沙缘营地 | `E014.1` | `E014.1` → `E014.1` |
| `E015` | 先遣组返回沙缘营地 | `E015.1` | `E015.1` → `E015.1` |
| `E016` | 管事清点盐货 | `E016.1` → `E016.2` | `E016.1` → `E016.2` |
| `E017` | 管事清点布货 | `E017.1` | `E017.1` → `E017.1` |
| `E018` | 管事开始查货驼群 | `E018.1` → `E018.2` → `E018.3` | `E018.1` → `E018.3` |
| `E019` | 管事将查毕货驼置为可行 | `E019.1` | `E019.1` → `E019.1` |
| `E020` | 管事开始查水驼群 | `E020.1` → `E020.2` | `E020.1` → `E020.2` |
| `E021` | 管事将查毕水驼置为可行 | `E021.1` | `E021.1` → `E021.1` |
| `E022` | 向导由棚到编组场 | `E022.1` | `E022.1` → `E022.1` |
| `E023` | 管事聘定向导 | `E023.1` → `E023.2` | `E023.1` → `E023.2` |
| `E024` | 向导在编组场入队 | `E024.1` | `E024.1` → `E024.1` |
| `E025` | 配给吏宣读并登记水规 | `E025.1` | `E025.1` → `E025.1` |
| `E026` | 管事检补备用空水囊 | `E026.1` → `E026.2` | `E026.1` → `E026.2` |
| `E027` | 管事开始沙橇验载 | `E027.1` → `E027.2` → `E027.3` | `E027.1` → `E027.3` |
| `E028` | 管事将验载通过的沙橇置为可用 | `E028.1` | `E028.1` → `E028.1` |
| `E029` | 配给吏宣读登记灯烛定例 | `E029.1` | `E029.1` → `E029.1` |
| `E030` | 书吏携日志回编组场 | `E030.1` → `E030.2` | `E030.1` → `E030.2` |
| `E031` | 配给吏携册回编组场 | `E031.1` → `E031.2` | `E031.1` → `E031.2` |
| `E032` | 商队启行首程 | `E032.1` → `E032.2` → `E032.3` | `E032.1` → `E032.3` |
| `E033` | 商队进入沙缘营地 | `E033.1` | `E033.1` → `E033.1` |
| `E034` | 书吏记真实行进终点 | `E034.1` | `E034.1` → `E034.1` |
| `E035` | 书吏登记营地 | `E035.1` | `E035.1` → `E035.1` |
| `E036` | 埋缸组在营地归队 | `E036.1` | `E036.1` → `E036.1` |
| `E037` | 先遣组在营地归队 | `E037.1` | `E037.1` → `E037.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | 管事装盐驮 | salt_load holder=camel_train，count仍40 | — | — | `A001` + `A027` + `A028` + `A044` + `A016` + `A017` + `A018` + `A039` + `A040` + `A041` + `A042` + `A073` |
| `E002.1` | instant | 管事装布驮 | cloth_load holder=camel_train，count仍25 | — | — | `A001` + `A037` + `A028` + `A044` + `A016` + `A017` + `A018` |
| `E003.1` | instant | 管事装水驮 | water_load holder=water_train，count仍10 | — | — | `A001` + `A038` + `A043` + `A044` + `A016` + `A017` + `A018` |
| `E001.2` | instant | 管事登记编组 | assembly_book记盐40布25水10与各自驼群 | `CA001`：`E001.1` + `E002.1` + `E003.1` | 三物已装才写册；册簿holder允许工组，依赖其类别先存在 | `A067` + `A050` + `A020` + `A044` + `A016` + `A069` |
| `E004.1` | instant | 配给吏核定配给 | ration_book.content=每人每日半囊 | `CA002`：`E001.2` | 编组后立定额 | `A002` + `A049` + `A019` + `A045` + `A016` |
| `E005.1` | instant | 书吏立行程日志 | journey_log.content记行程开立 | `CA003`：`E001.2` | 在日志帐独立开笔 | `A003` + `A021` + `A020` + `A046` + `A016` |
| `E006.1` | instant | 先遣组持作业标到首段标位 | marker_crew holder=marker_first | `CA004`：`E005.1` | 沿途持标选址 | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E007.1` | instant | 先遣组现场选址写条 | site_note记沙缘之外 | `CA005`：`E006.1` | 到场才勘定 | `A004` + `A022` + `A048` + `A020` + `A069` |
| `E008.1` | instant | 埋缸工组持标到甲缸位 | dig_crew holder=marker_first | `CA006`：`E007.1` | 选址后实到 | `A013` + `A024` + `A069` + `A074` + `A070` |
| `E009.1` | start | 工组开掘甲缸坑 | tank_jia.status=digging | `CA007`：`E008.1` + `E007.1` | 现场开工 | `A005` + `A023` + `A024` + `A068` + `A069` |
| `E009.2` | progress | 甲坑挖成 | tank_jia.status=pit_ready | `CA008`：`E009.1` | 实际中间阶段 | `A058` + `A023` + `A024` + `A068` + `A069` |
| `E009.3` | end | 甲缸埋定 | tank_jia.status=buried，stock仍0 | `CA009`：`E009.2` | 埋设不凭空灌水 | `A059` + `A023` + `A024` + `A068` + `A069` |
| `E010.1` | instant | 工组从甲位备水扣出二十囊 | jia_reserve.stock20→0 | `CA010`：`E009.3` | 来源去向分别写，同次灌水守恒；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A056` + `A055` + `A023` + `A024` + `A068` + `A069` |
| `E011.1` | instant | 工组将同批二十囊注入甲缸 | tank_jia.stock0→20 | `CA011`：`E009.3` | 来源去向分别写，同次灌水守恒；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A057` + `A055` + `A023` + `A024` + `A068` + `A069` |
| `E010.2` | instant | 工组核数甲缸 | tank_jia.checked_stock=20 | `CA012`：`E010.1` + `E011.1` | 实水入缸后登记 | `A060` + `A023` + `A024` + `A068` + `A069` |
| `E012.1` | instant | 先遣组立甲缸标桩 | marker_post.phase=set | `CA013`：`E010.2` + `E006.1` | 缸成才立桩 | `A006` + `A025` + `A048` + `A070` + `A069` |
| `E013.1` | instant | 先遣组立首段路标 | first_marker.phase=set | `CA014`：`E012.1` | 桩与路线牌分别实设 | `A006` + `A026` + `A048` + `A070` + `A069` |
| `E014.1` | instant | 埋缸工组返回沙缘营地 | dig_crew holder=edge_camp | `CA015`：`E013.1` | 完工回集合地 | `A013` + `A024` + `A069` |
| `E015.1` | instant | 先遣组返回沙缘营地 | marker_crew holder=edge_camp | `CA016`：`E013.1` | 完工回集合地 | `A013` + `A048` + `A069` |
| `E016.1` | instant | 管事清点盐货 | salt_load.status=counted，count保持初始40 | `CA017`：`E001.2` | 已编组才点货 | `A007` + `A027` + `A044` + `A018` + `A016` |
| `E017.1` | instant | 管事清点布货 | cloth_load.status=counted，count保持初始25 | `CA018`：`E001.2` | 独立点布 | `A007` + `A037` + `A044` + `A018` + `A016` |
| `E016.2` | instant | 管事写清点册 | cargo_count_book记盐40布25 | `CA019`：`E016.1` + `E017.1` | 两货点清后記 | `A067` + `A051` + `A044` + `A020` + `A016` |
| `E018.1` | start | 管事开始查货驼群 | camel_train.phase=checking | `CA020`：`E001.2` | 货驼独立检查 | `A061` + `A028` + `A044` + `A017` + `A016` |
| `E018.2` | end | 货驼查毕 | camel_train.phase=checked | `CA021`：`E018.1` | 实际检验阶段与可用状态；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A062` + `A028` + `A044` + `A017` + `A016` |
| `E019.1` | instant | 管事将查毕货驼置为可行 | camel_train.ready=true | `CA022`：`E018.1` | 实际检验阶段与可用状态；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A008` + `A028` + `A044` + `A017` + `A016` |
| `E020.1` | start | 管事开始查水驼群 | water_train.phase=checking | `CA023`：`E001.2` | 水驼独立检查 | `A061` + `A043` + `A044` + `A017` + `A016` |
| `E020.2` | end | 水驼查毕 | water_train.phase=checked | `CA024`：`E020.1` | 写另一驼群；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A062` + `A043` + `A044` + `A017` + `A016` |
| `E021.1` | instant | 管事将查毕水驼置为可行 | water_train.ready=true | `CA025`：`E020.1` | 写另一驼群；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A008` + `A043` + `A044` + `A017` + `A016` |
| `E018.3` | instant | 管事登记查驼结果 | camels_book记两群可行 | `CA026`：`E018.2` + `E019.1` + `E020.2` + `E021.1` | 两群查毕后另记册 | `A067` + `A052` + `A044` + `A020` + `A016` |
| `E022.1` | instant | 向导由棚到编组场 | guide holder=camp_court | — | — | `A013` + `A047` + `A016` |
| `E023.1` | instant | 管事聘定向导 | guide.hired=true | `CA027`：`E022.1` + `E018.3` | 双方在编组场聘定 | `A063` + `A047` + `A044` + `A016` |
| `E023.2` | instant | 管事填写聘契 | guide_contract.content记已聘向导 | `CA028`：`E023.1` | 身份生效再记契 | `A009` + `A029` + `A044` + `A020` + `A016` |
| `E024.1` | instant | 向导在编组场入队 | guide holder=convoy | `CA029`：`E023.2` | 同格归入队伍 | `A064` + `A047` + `A040` + `A016` + `A039` |
| `E025.1` | instant | 配给吏宣读并登记水规 | water_rule_book记离队禁令与持标作业豁免 | `CA030`：`E004.1` | 已定配给再宣规 | `A010` + `A030` + `A045` + `A020` + `A016` |
| `E026.1` | instant | 管事检补备用空水囊 | water_skin.condition=patched，stock仍0 | `CA031`：`E025.1` | 在编组场实补随驼空囊；水囊holder引用水缸类别须先存在 | `A011` + `A031` + `A044` + `A071` + `A016` + `A068` |
| `E026.2` | instant | 管事记录缝补 | cargo_count_book追加水囊已补 | `CA032`：`E026.1` + `E016.2` | 保留清点旧条目 | `A067` + `A051` + `A044` + `A020` + `A016` |
| `E027.1` | start | 管事开始沙橇验载 | sled.phase=checking | `CA033`：`E016.2` | 点货后验橇 | `A061` + `A032` + `A044` + `A017` + `A016` |
| `E027.2` | end | 沙橇验载结束 | sled.phase=checked | `CA034`：`E027.1` | 真实查验结束；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A062` + `A032` + `A044` + `A017` + `A016` |
| `E028.1` | instant | 管事将验载通过的沙橇置为可用 | sled.ready=true | `CA035`：`E027.1` | 真实查验结束；本节点仅一次字段写入，与同事务各端独立触发、由 CC 同 Step 完成 | `A012` + `A032` + `A044` + `A017` + `A016` |
| `E027.3` | instant | 管事记验橇册 | sled_book记通过 | `CA036`：`E027.2` + `E028.1` | 物态先于册 | `A067` + `A053` + `A044` + `A020` + `A016` |
| `E029.1` | instant | 配给吏宣读登记灯烛定例 | lamp_rule_note记固定烛数 | `CA037`：`E025.1` | 水规后另立灯规 | `A015` + `A036` + `A045` + `A020` + `A016` |
| `E030.1` | instant | 书吏携日志回编组场 | scribe holder=camp_court | `CA038`：`E005.1` | 日志原由书吏携持 | `A013` + `A046` + `A021` + `A016` + `A020` |
| `E030.2` | instant | 书吏入队 | scribe holder=convoy | `CA039`：`E030.1` | 同格加入 | `A064` + `A046` + `A040` + `A016` + `A039` |
| `E031.1` | instant | 配给吏携册回编组场 | ration_clerk holder=camp_court | `CA040`：`E029.1` | 定例宣毕再出发 | `A013` + `A045` + `A016` |
| `E031.2` | instant | 配给吏入队 | ration_clerk holder=convoy | `CA041`：`E031.1` | 同格加入 | `A064` + `A045` + `A040` + `A016` + `A039` |
| `E032.1` | start | 商队启行首程 | convoy.phase=marching | `CA042`：`E024.1` + `E030.2` + `E031.2` + `E026.2` + `E027.3` + `E018.3` | 人员与实物准备齐备 | `A065` + `A040` + `A039` |
| `E032.2` | progress | 商队沿土丘到沙缘 | convoy holder=sand_edge，真实随行驮具一并随驼群移动 | `CA043`：`E032.1` | 队伍真实逐边移动，非搬账册 | `A013` + `A040` + `A039` + `A034` + `A073` + `A075` + `A017` |
| `E033.1` | instant | 商队进入沙缘营地 | convoy holder=edge_camp | `CA044`：`E032.2` | 到达实际扎营处 | `A013` + `A040` + `A039` |
| `E032.3` | end | 商队停步扎营 | convoy.phase=camped | `CA045`：`E033.1` | 到场后结束行程 | `A066` + `A040` + `A039` |
| `E034.1` | instant | 书吏记真实行进终点 | march_ledger.content记已到沙缘营地 | `CA046`：`E032.3` | 账册一直随人携带 | `A067` + `A033` + `A046` + `A072` + `A016` |
| `E035.1` | instant | 书吏登记营地 | edge_camp_book记营地建立 | `CA047`：`E032.3` | 扎营已成才记册 | `A014` + `A035` + `A046` + `A020` + `A016` |
| `E036.1` | instant | 埋缸组在营地归队 | dig_crew holder=convoy | `CA048`：`E014.1` + `E035.1` | 双方实际同营地 | `A064` + `A024` + `A040` + `A069` + `A039` |
| `E037.1` | instant | 先遣组在营地归队 | marker_crew holder=convoy | `CA049`：`E015.1` + `E035.1` | 双方实际同营地 | `A064` + `A048` + `A040` + `A069` + `A039` |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | 单项驮货同地装载，只写 holder | `E001.1`、`E002.1`、`E003.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A002` | logic | 首次核定配给文字 | `E004.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A003` | logic | 行程日志开立 | `E005.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A004` | logic | 现场选址登记 | `E007.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A005` | logic | 开挖缸坑，只写 digging | `E009.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A006` | logic | 立单根桩牌，只写 set | `E012.1`、`E013.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A007` | logic | 单项驮货已清点状态 | `E016.1`、`E017.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A008` | logic | 单群驼实际可行 ready | `E019.1`、`E021.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A009` | logic | 已聘向导签契登记 | `E023.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A010` | logic | 水规宣读登记 | `E025.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A011` | logic | 实补水囊 condition | `E026.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A012` | logic | 沙橇实际可用 ready | `E028.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A013` | logic | 单个移动实体沿开放邻边一步，只写 holder；同格脱离持有组允许零位移 | `E006.1`、`E008.1`、`E014.1`、`E015.1`、`E022.1`、`E030.1`、`E031.1`、`E032.2`、`E033.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A014` | logic | 已扎营登记 | `E035.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A015` | logic | 灯烛定例登记 | `E029.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A016` | type | 人物 holder、hired、health、phase | `E001.1`、`E002.1`、`E003.1`、`E001.2`、`E004.1`、`E005.1`、`E016.1`、`E017.1`、`E016.2`、`E018.1`、`E018.2`、`E019.1`、`E020.1`、`E020.2`、`E021.1`、`E018.3`、`E022.1`、`E023.1`、`E023.2`、`E024.1`、`E025.1`、`E026.1`、`E026.2`、`E027.1`、`E027.2`、`E028.1`、`E027.3`、`E029.1`、`E030.1`、`E030.2`、`E031.1`、`E031.2`、`E034.1`、`E035.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A017` | type | 驼群驮具 holder、phase、ready、secured | `E001.1`、`E002.1`、`E003.1`、`E018.1`、`E018.2`、`E019.1`、`E020.1`、`E020.2`、`E021.1`、`E027.1`、`E027.2`、`E028.1`、`E032.2` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A018` | type | 有限驮货 count、status与 holder | `E001.1`、`E002.1`、`E003.1`、`E016.1`、`E017.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A019` | type | 不可涂改的定额册 | `E004.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A020` | type | 可随人携带的册簿 content、phase、signed、archived | `E001.2`、`E005.1`、`E007.1`、`E016.2`、`E018.3`、`E023.2`、`E025.1`、`E026.2`、`E027.3`、`E029.1`、`E030.1`、`E035.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A021` | item | 行程日志，书吏随身 | `E005.1`、`E030.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A022` | item | 选址条，先遣组随身 | `E007.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A023` | item | 甲缸，空且未埋 | `E009.1`、`E009.2`、`E009.3`、`E010.1`、`E011.1`、`E010.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A024` | item | 埋缸工组 | `E008.1`、`E009.1`、`E009.2`、`E009.3`、`E010.1`、`E011.1`、`E010.2`、`E014.1`、`E036.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A025` | item | 甲缸标桩 | `E012.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A026` | item | 首段路标 | `E013.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A027` | item | 盐四十驮 | `E001.1`、`E016.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A028` | item | 驮货队驮驼群 | `E001.1`、`E002.1`、`E018.1`、`E018.2`、`E019.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A029` | item | 管事随身向导聘契 | `E023.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A030` | item | 配给吏随身水规册 | `E025.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A031` | item | 随驮货队的待补空囊，容量4 | `E026.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A032` | item | 随驮货队的沙橇 | `E027.1`、`E027.2`、`E028.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A033` | item | 书吏随身行进册 | `E034.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A034` | item | 沙缘地标 | `E032.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A035` | item | 书吏随身营地册 | `E035.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A036` | item | 配给吏随身灯烛定例条 | `E029.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A037` | item | 布二十五驮 | `E002.1`、`E017.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A038` | item | 水十驮，非补水缸灌水来源 | `E003.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A039` | type | 队伍 holder、phase，实际嵌套持有下级队伍/驼群/人员 | `E001.1`、`E024.1`、`E030.2`、`E031.2`、`E032.1`、`E032.2`、`E033.1`、`E032.3`、`E036.1`、`E037.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A040` | item | 商队总队 | `E001.1`、`E024.1`、`E030.2`、`E031.2`、`E032.1`、`E032.2`、`E033.1`、`E032.3`、`E036.1`、`E037.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A041` | item | 驮货队 | `E001.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A042` | item | 水驮队 | `E001.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A043` | item | 水驼群 | `E003.1`、`E020.1`、`E020.2`、`E021.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A044` | item | 商队管事，初在编组场并随驮货队 | `E001.1`、`E002.1`、`E003.1`、`E001.2`、`E016.1`、`E017.1`、`E016.2`、`E018.1`、`E018.2`、`E019.1`、`E020.1`、`E020.2`、`E021.1`、`E018.3`、`E023.1`、`E023.2`、`E026.1`、`E026.2`、`E027.1`、`E027.2`、`E028.1`、`E027.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A045` | item | 配给吏 | `E004.1`、`E025.1`、`E029.1`、`E031.1`、`E031.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A046` | item | 随队书吏 | `E005.1`、`E030.1`、`E030.2`、`E034.1`、`E035.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A047` | item | 向导 | `E022.1`、`E023.1`、`E024.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A048` | item | 先遣设标组 | `E006.1`、`E007.1`、`E012.1`、`E013.1`、`E015.1`、`E037.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A049` | item | 配给册 | `E004.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A050` | item | 管事随身编组册 | `E001.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A051` | item | 管事随身清点/缝补册 | `E016.2`、`E026.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A052` | item | 管事随身验驼册 | `E018.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A053` | item | 管事随身验橇册 | `E027.3` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A054` | item | 先遣联合工组作业标许可 | `E006.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A055` | item | 甲位密封备水，初20 | `E010.1`、`E011.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A056` | logic | 灌水/取水来源核减，只写 stock | `E010.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A057` | logic | 灌水目的缸增量，只写 stock | `E011.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A058` | logic | 缸坑挖成，只写 pit_ready | `E009.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A059` | logic | 实际缸埋定，只写 buried | `E009.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A060` | logic | 水量核数，只写 checked_stock | `E010.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A061` | logic | 实物检验开始，只写 phase=checking | `E018.1`、`E020.1`、`E027.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A062` | logic | 实物检验结束，只写 phase=checked | `E018.2`、`E020.2`、`E027.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A063` | logic | 向导真实受聘，只写 hired | `E023.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A064` | logic | 人员/队伍同格加入另一队伍，只写 holder | `E024.1`、`E030.2`、`E031.2`、`E036.1`、`E037.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A065` | logic | 商队或分队开始当前行程，只写 phase=marching | `E032.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A066` | logic | 队伍到场停步扎营，只写 phase=camped | `E032.3` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A067` | logic | 独立记录已发生事实，追加content保留前文 | `E001.2`、`E016.2`、`E018.3`、`E026.2`、`E027.3`、`E034.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A068` | type | 水缸/备水 stock、status、checked_stock，固定容量 | `E009.1`、`E009.2`、`E009.3`、`E010.1`、`E011.1`、`E010.2`、`E026.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A069` | type | 工组 holder及作业阶段 | `E001.2`、`E006.1`、`E007.1`、`E008.1`、`E009.1`、`E009.2`、`E009.3`、`E010.1`、`E011.1`、`E010.2`、`E012.1`、`E013.1`、`E014.1`、`E015.1`、`E036.1`、`E037.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A070` | type | 标桩/作业标 holder、phase、owner | `E006.1`、`E008.1`、`E012.1`、`E013.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A071` | type | 水囊 holder、condition、stock，容量4 | `E026.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A072` | type | 行进/避险册可被随行人员携持 | `E034.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A073` | type | 固定地标/设施实际 phase及观察值 | `E001.1`、`E032.2` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A074` | item | 埋缸组随身联合作业标 | `E008.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A075` | item | 出发即随货驼的驮具 | `E032.2` | Round 预置 | Round 预置 | Agent 构造 Item |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | 水缸、备水或水囊已存在 | 缸量不在0至容量20内、囊量不在0至4内；灌水/取水两端总量不守恒；仅改checked_stock或文字冒充实际补水；埋缸或立标凭空加水 | round_start → round_end |
| `P002` | forbidden_state | 配给册已经首次核定每人每日半囊 | 内容被改为其他额度、擦除、重复核定或以复核之名重写；未核定的初始空白不算涂改 | round_start → round_end |
| `P003` | forbidden_event | 每次移动/取交/加入/脱离操作，按操作前holder持有链有效位置检查 | 商队、分队、人物、工组或驼群跨非开放邻边/进入不可入格；物或人员隔地加入持有人；隔地卸物。合法随上级移动引起有效位置变化、同格取交、同格脱离或加入、合法初始放置豁免。移动册簿不构成商队移动 | round_start → round_end |
| `P004` | forbidden_event | 每次现场业务操作，核对操作者与目标实际有效位置 | 不在编组场装驮/首轮验驼验橇；配给吏不在配给棚核定/宣规，书吏不在日志帐立册；工组不在对应缸位埋缸灌水立桩；不在指定勘探/瞭望/观星/踪迹地做该操作；不与待紧固/救援/清点对象同格；不在医帐治疗、栈场点交签押、库房卸物、公所移交、税台记税、档案处归档。随身册就地记录已知完成结果不要求返回原帐，纯计算不要求到远处库存；源目的实物交接必须同格 | round_start → round_end |
| `P005` | forbidden_state | 盐布水驮和编组队伍存在 | 盐40、布25、水10的实物数量无事件改变，身份被复制或消失；驮货与水驮在未分队事件时无因脱离真实所属；用记录文字代替货物holder或人员实际健康阶段 | round_start → round_end |
| `P006` | forbidden_event | 水规已宣读后，只监控营地外沙路、dune_belt和dry_canyon的人员/分队脱离移动；营地内部和绿洲街道不属沙漠独行禁区。路线无已设路标且不是紧急入避时检查；外缘看first_marker、沙丘主路看lane_mark、缸位支路看对应桩 | 未授权独行；先遣组持marker_permit、埋缸组持dig_permit豁免。过境清点后仅准货队往返谷口—沙埋货列、配给吏往返谷口—涵洞出工；寻踪队仅在循已记踪线、医帐救援路且受聘guide实际随队时豁免。lost_driver在active风暴中的一次被迫冲散、同格归队、整支商队共同移动不算自愿独行；不得借任务去无关地点 | round_start → round_end |

## 事件时序图

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>管事装盐驮"]
  N_E001_2["E001.2<br/>管事登记编组"]
  N_E002_1["E002.1<br/>管事装布驮"]
  N_E003_1["E003.1<br/>管事装水驮"]
  N_E004_1["E004.1<br/>配给吏核定配给"]
  N_E005_1["E005.1<br/>书吏立行程日志"]
  N_E006_1["E006.1<br/>先遣组持作业标到首段标位"]
  N_E007_1["E007.1<br/>先遣组现场选址写条"]
  N_E008_1["E008.1<br/>埋缸工组持标到甲缸位"]
  N_E009_1["E009.1<br/>工组开掘甲缸坑"]
  N_E009_2["E009.2<br/>甲坑挖成"]
  N_E009_3["E009.3<br/>甲缸埋定"]
  N_E010_1["E010.1<br/>工组从甲位备水扣出二十囊"]
  N_E010_2["E010.2<br/>工组核数甲缸"]
  N_E011_1["E011.1<br/>工组将同批二十囊注入甲缸"]
  N_E012_1["E012.1<br/>先遣组立甲缸标桩"]
  N_E013_1["E013.1<br/>先遣组立首段路标"]
  N_E014_1["E014.1<br/>埋缸工组返回沙缘营地"]
  N_E015_1["E015.1<br/>先遣组返回沙缘营地"]
  N_E016_1["E016.1<br/>管事清点盐货"]
  N_E016_2["E016.2<br/>管事写清点册"]
  N_E017_1["E017.1<br/>管事清点布货"]
  N_E018_1["E018.1<br/>管事开始查货驼群"]
  N_E018_2["E018.2<br/>货驼查毕"]
  N_E018_3["E018.3<br/>管事登记查驼结果"]
  N_E019_1["E019.1<br/>管事将查毕货驼置为可行"]
  N_E020_1["E020.1<br/>管事开始查水驼群"]
  N_E020_2["E020.2<br/>水驼查毕"]
  N_E021_1["E021.1<br/>管事将查毕水驼置为可行"]
  N_E022_1["E022.1<br/>向导由棚到编组场"]
  N_E023_1["E023.1<br/>管事聘定向导"]
  N_E023_2["E023.2<br/>管事填写聘契"]
  N_E024_1["E024.1<br/>向导在编组场入队"]
  N_E025_1["E025.1<br/>配给吏宣读并登记水规"]
  N_E026_1["E026.1<br/>管事检补备用空水囊"]
  N_E026_2["E026.2<br/>管事记录缝补"]
  N_E027_1["E027.1<br/>管事开始沙橇验载"]
  N_E027_2["E027.2<br/>沙橇验载结束"]
  N_E027_3["E027.3<br/>管事记验橇册"]
  N_E028_1["E028.1<br/>管事将验载通过的沙橇置为可用"]
  N_E029_1["E029.1<br/>配给吏宣读登记灯烛定例"]
  N_E030_1["E030.1<br/>书吏携日志回编组场"]
  N_E030_2["E030.2<br/>书吏入队"]
  N_E031_1["E031.1<br/>配给吏携册回编组场"]
  N_E031_2["E031.2<br/>配给吏入队"]
  N_E032_1["E032.1<br/>商队启行首程"]
  N_E032_2["E032.2<br/>商队沿土丘到沙缘"]
  N_E032_3["E032.3<br/>商队停步扎营"]
  N_E033_1["E033.1<br/>商队进入沙缘营地"]
  N_E034_1["E034.1<br/>书吏记真实行进终点"]
  N_E035_1["E035.1<br/>书吏登记营地"]
  N_E036_1["E036.1<br/>埋缸组在营地归队"]
  N_E037_1["E037.1<br/>先遣组在营地归队"]
  N_E001_1 --> N_E001_2
  N_E001_2 --> N_E004_1
  N_E001_2 --> N_E005_1
  N_E001_2 --> N_E016_1
  N_E001_2 --> N_E017_1
  N_E001_2 --> N_E018_1
  N_E001_2 --> N_E020_1
  N_E002_1 --> N_E001_2
  N_E003_1 --> N_E001_2
  N_E004_1 --> N_E025_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E030_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E012_1
  N_E007_1 --> N_E008_1
  N_E007_1 --> N_E009_1
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E009_2
  N_E009_2 --> N_E009_3
  N_E009_3 --> N_E010_1
  N_E009_3 --> N_E011_1
  N_E010_1 --> N_E010_2
  N_E010_2 --> N_E012_1
  N_E011_1 --> N_E010_2
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E013_1 --> N_E015_1
  N_E014_1 --> N_E036_1
  N_E015_1 --> N_E037_1
  N_E016_1 --> N_E016_2
  N_E016_2 --> N_E026_2
  N_E016_2 --> N_E027_1
  N_E017_1 --> N_E016_2
  N_E018_1 --> N_E018_2
  N_E018_1 --> N_E019_1
  N_E018_2 --> N_E018_3
  N_E018_3 --> N_E023_1
  N_E018_3 --> N_E032_1
  N_E019_1 --> N_E018_3
  N_E020_1 --> N_E020_2
  N_E020_1 --> N_E021_1
  N_E020_2 --> N_E018_3
  N_E021_1 --> N_E018_3
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E023_2
  N_E023_2 --> N_E024_1
  N_E024_1 --> N_E032_1
  N_E025_1 --> N_E026_1
  N_E025_1 --> N_E029_1
  N_E026_1 --> N_E026_2
  N_E026_2 --> N_E032_1
  N_E027_1 --> N_E027_2
  N_E027_1 --> N_E028_1
  N_E027_2 --> N_E027_3
  N_E027_3 --> N_E032_1
  N_E028_1 --> N_E027_3
  N_E029_1 --> N_E031_1
  N_E030_1 --> N_E030_2
  N_E030_2 --> N_E032_1
  N_E031_1 --> N_E031_2
  N_E031_2 --> N_E032_1
  N_E032_1 --> N_E032_2
  N_E032_2 --> N_E032_3
  N_E032_2 --> N_E033_1
  N_E032_3 --> N_E034_1
  N_E032_3 --> N_E035_1
  N_E033_1 --> N_E032_3
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E037_1
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| `CC001` | starts_together | `E004.1` | `E004.1` | `E005.1` | `E005.1` |
| `CC002` | starts_together | `E010.1` | `E010.1` | `E011.1` | `E011.1` |
| `CC003` | starts_together | `E018.2` | `E018.2` | `E019.1` | `E019.1` |
| `CC004` | starts_together | `E020.2` | `E020.2` | `E021.1` | `E021.1` |
| `CC005` | starts_together | `E027.2` | `E027.2` | `E028.1` | `E028.1` |

## 素材与展示拆解

队伍实体与册簿分别可见，携物按持有链随队，缸的埋设阶段和水量独立显示。

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | `asset_path` |
| --- | --- | --- | --- |
| `A021` | journey_log | 行程日志 | Assets/objects/Li/document.json |
| `A022` | site_note | 选址条 | Assets/objects/Li/document.json |
| `A023` | tank_jia | 甲缸 | Assets/objects/Li/barrel.json |
| `A024` | dig_crew | 埋缸工组 | Assets/objects/Li/artisan.json |
| `A025` | marker_post | 甲标桩 | Assets/objects/Li/marker.json |
| `A026` | first_marker | 首段标 | Assets/objects/Li/marker.json |
| `A027` | salt_load | 盐驮 | Assets/objects/Li/supply_sack.json |
| `A028` | camel_train | 驮货驼群 | Assets/objects/Li/camel.json |
| `A029` | guide_contract | 聘契 | Assets/objects/Li/document.json |
| `A030` | water_rule_book | 水规册 | Assets/objects/Li/document.json |
| `A031` | water_skin | 备用水囊 | Assets/objects/Li/barrel.json |
| `A032` | sled | 沙橇 | Assets/objects/Li/marker.json |
| `A033` | march_ledger | 行进册 | Assets/objects/Li/document.json |
| `A034` | sand_edge_mark | 沙缘地标 | Assets/objects/Li/marker.json |
| `A035` | edge_camp_book | 营地册 | Assets/objects/Li/document.json |
| `A036` | lamp_rule_note | 灯规 | Assets/objects/Li/document.json |
| `A037` | cloth_load | 布驮 | Assets/objects/Li/supply_sack.json |
| `A038` | water_load | 水驮 | Assets/objects/Li/barrel.json |
| `A040` | convoy | 商队 | Assets/objects/Li/traveler.json |
| `A041` | cargo_team | 驮货队 | Assets/objects/Li/traveler.json |
| `A042` | water_team | 水驮队 | Assets/objects/Li/traveler.json |
| `A043` | water_train | 水驼群 | Assets/objects/Li/camel.json |
| `A044` | quartermaster | 管事 | Assets/objects/Li/artisan.json |
| `A045` | ration_clerk | 配给吏 | Assets/objects/Li/artisan.json |
| `A046` | scribe | 书吏 | Assets/objects/Li/investigator.json |
| `A047` | guide | 向导 | Assets/objects/Li/traveler.json |
| `A048` | marker_crew | 先遣组 | Assets/objects/Li/artisan.json |
| `A049` | ration_book | 配给册 | Assets/objects/Li/document.json |
| `A050` | assembly_book | 编组册 | Assets/objects/Li/document.json |
| `A051` | cargo_count_book | 清点缝补册 | Assets/objects/Li/document.json |
| `A052` | camels_book | 验驼册 | Assets/objects/Li/document.json |
| `A053` | sled_book | 验橇册 | Assets/objects/Li/document.json |
| `A054` | marker_permit | 作业标许可 | Assets/objects/Li/document.json |
| `A055` | jia_reserve | 甲位备水 | Assets/objects/Li/barrel.json |
| `A074` | dig_permit | 埋缸联合作业标 | Assets/objects/Li/document.json |
