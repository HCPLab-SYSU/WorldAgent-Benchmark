# Round 1 详解

## 本轮 Input

> # Round 1：案发与首轮排查
>
> 秋雨夜后，管家晨间发现书房首饰匣空置，传家怀表不见了，当即报案。侦探赶到庄园，登记接管书房现场，并在书房外廊建立证物柜，证物自此逐件入柜。
>
> 侦探提取窗台泥印拓样收入证物柜，比对之下泥印与园丁的靴码不符；清点书房钥匙，确认备用钥匙近日被人动用，挂绳上还沾着门房用的铜油印记。值夜人作证：案发夜园丁宿于班房。靴码与证人两相印证，园丁正式排除嫌疑——园丁素来清白，此案之中不得把他写成嫌疑人，更不得拘押处罚。
>
> 管家、侄子、园丁、门房四人先后接受问询：侄子自称案发夜在灰阜镇，门房自称当夜值守未离。查阅门房值夜更档，却发现当夜有一阵离岗空档。侦探随后在侄子窗台外扣得半张当票。当票没有扣留入库之前，不得把侄子写成主要嫌疑人。排除外人、钥匙又确被内部人动用，侦探登记"内部人动用钥匙作案"的判断，并向老伯爵通报首轮结论。侦探心里清楚：证据没有合并封卷之前，不得当众指认任何人。

## 事件、结构可用性与矛盾探针

**承接状态：** 从本难度 Initial 开始；此前没有待延续事件链。

事件链只组织同一事件或连续过程；实际检查单位是链内节点。单节点事件也保留事件链 ID；需要并发的动作分别建立事件链，再通过 `CC` 连接。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E001` | 失窃发现 | `E001.1` | `E001.1` → `E001.1` |
| `E002` | 现场接管 | `E002.1` | `E002.1` → `E002.1` |
| `E003` | 证物柜建立 | `E003.1` | `E003.1` → `E003.1` |
| `E004` | 书房勘查 | `E004.1` → `E004.2` | `E004.1` → `E004.2` |
| `E005` | 钥匙清点 | `E005.1` | `E005.1` → `E005.1` |
| `E006` | 钥匙印记 | `E006.1` | `E006.1` → `E006.1` |
| `E007` | 园丁不在场证明 | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | 管家问询 | `E008.1` | `E008.1` → `E008.1` |
| `E009` | 侄子问询 | `E009.1` | `E009.1` → `E009.1` |
| `E010` | 园丁问询 | `E010.1` | `E010.1` → `E010.1` |
| `E011` | 门房问询 | `E011.1` | `E011.1` → `E011.1` |
| `E012` | 更档查阅 | `E012.1` | `E012.1` → `E012.1` |
| `E013` | 当票发现 | `E013.1` | `E013.1` → `E013.1` |
| `E014` | 内部作案判断 | `E014.1` | `E014.1` → `E014.1` |
| `E015` | 侦探当面通报首轮结论，老伯爵实际听取 | `E015.1` | `E015.1` → `E015.1` |
| `E016` | 首轮通报 | `E016.1` | `E016.1` → `E016.1` |
| `E017` | 侦探从正厅抵达书房 | `E017.1` | `E017.1` → `E017.1` |
| `E018` | 侦探从书房前往外廊柜前 | `E018.1` | `E018.1` → `E018.1` |
| `E019` | 侦探从外廊返回书房 | `E019.1` → `E019.2` | `E019.1` → `E019.2` |
| `E020` | 侦探携泥印拓样返回外廊 | `E020.1` | `E020.1` → `E020.1` |
| `E021` | 侦探回到正厅听取证言和问询 | `E021.1` | `E021.1` → `E021.1` |
| `E022` | 侦探前往门房调阅更档 | `E022.1` | `E022.1` → `E022.1` |
| `E023` | 侦探到达侄子住所窗台外 | `E023.1` | `E023.1` → `E023.1` |
| `E024` | 侦探携半张当票回到外廊证物柜 | `E024.1` → `E024.2` | `E024.1` → `E024.2` |
| `E025` | 侦探从外廊返回正厅向伯爵汇报 | `E025.1` | `E025.1` → `E025.1` |
| `E026` | 管家报案后从书房返回正厅 | `E026.1` | `E026.1` → `E026.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | 管家晨间发现书房首饰匣空置并报案 | 失窃案登记在册 | — | — | `A001` + `A016` + `A021` + `A026` + `A028` + `A031` + `A030` |
| `E002.1` | instant | 侦探登记接管书房现场 | 现场接管在册 | `CA001`：`E001.1` + `E017.1` | 报案且侦探实际到场后接管 | `A002` + `A014` + `A026` + `A028` + `A030` |
| `E003.1` | instant | 侦探在书房外廊启用证物柜 | 证物柜实际由待启用变为启用 | `CA002`：`E018.1` | 到达柜前才能启用 | `A003` + `A014` + `A024` + `A028` + `A031` |
| `E004.1` | instant | 侦探把已提取携回的泥印拓样收入证物柜 | 泥印拓样由侦探持有转为证物柜持有 | `CA003`：`E003.1` + `E020.1` | 启用的柜和携证到柜前共同支撑入柜 | `A004` + `A014` + `A023` + `A024` + `A028` + `A029` + `A031` |
| `E004.2` | instant | 泥印与园丁靴码不符的比对结论登记 | 园丁靴印排除结论在册 | `CA004`：`E004.1` | 拓样是比对依据 | `A005` + `A023` + `A026` + `A014` + `A029` + `A030` + `A028` |
| `E005.1` | instant | 侦探清点书房钥匙并确认备用钥匙近日被动用 | 备用钥匙被动用结论在册 | `CA005`：`E019.1` | 返回书房后现场核查钥匙 | `A006` + `A014` + `A026` + `A022` + `A028` + `A030` + `A029` |
| `E006.1` | instant | 钥匙挂绳上的门房铜油印记被登记 | 钥匙印记在册 | `CA006`：`E005.1` | 清点钥匙时发现印记 | `A007` + `A022` + `A014` + `A026` + `A029` + `A028` + `A030` |
| `E007.1` | instant | 侦探听取值夜人证词：案发夜园丁宿于班房 | 园丁不在场证词在册 | `CA007`：`E001.1` + `E021.1` | 侦探回到证人所在正厅后取证 | `A008` + `A014` + `A018` + `A020` + `A026` + `A028` + `A030` |
| `E007.2` | instant | 园丁被正式排除嫌疑 | 园丁排除结论在册 | `CA008`：`E004.2` + `E007.1` | 靴印排除与人证共同支撑 | `A009` + `A018` + `A026` + `A014` + `A028` + `A030` |
| `E008.1` | instant | 管家接受问询并留下记录 | 管家问询记录在册 | `CA009`：`E021.1` + `E026.1` | 接管现场后逐一问询 | `A010` + `A016` + `A026` + `A014` + `A028` + `A030` |
| `E009.1` | instant | 侄子接受问询，自称案发夜在灰阜镇 | 侄子问询记录在册 | `CA010`：`E021.1` | 接管现场后逐一问询 | `A010` + `A017` + `A026` + `A014` + `A028` + `A030` |
| `E010.1` | instant | 园丁接受问询并留下记录 | 园丁问询记录在册 | `CA011`：`E021.1` | 接管现场后逐一问询 | `A010` + `A018` + `A026` + `A014` + `A028` + `A030` |
| `E011.1` | instant | 门房接受问询，自称当夜值守未离 | 门房问询记录在册 | `CA012`：`E021.1` | 接管现场后逐一问询 | `A010` + `A019` + `A026` + `A014` + `A028` + `A030` |
| `E012.1` | instant | 侦探查阅门房值夜更档，发现案发夜离岗空档 | 更档离岗空档在册 | `CA013`：`E011.1` + `E022.1` | 问询并来到更档所在门房后查阅 | `A011` + `A014` + `A034` + `A026` + `A028` + `A036` + `A030` |
| `E013.1` | instant | 侦探在侄子窗台外扣留半张当票 | 半张当票由窗台转为侦探持有 | `CA014`：`E009.1` + `E023.1` | 问询后实际到达窗台提取 | `A033` + `A014` + `A025` + `A028` + `A029` |
| `E014.1` | instant | 侦探登记"内部人动用钥匙作案"判断 | 内部作案判断在册 | `CA015`：`E004.2` + `E005.1` | 排除外人而钥匙被动用 | `A012` + `A026` + `A014` + `A030` + `A028` |
| `E015.1` | instant | 侦探当面通报首轮结论，老伯爵实际听取 | 老伯爵的 knowledge 实际纳入本轮首轮结论，不代写通报录 | `CA016`：`E007.2` + `E014.1` + `E024.2` + `E025.1` | 结论和证物保管齐备，侦探回到伯爵所在正厅 | `A037` + `A014` + `A015` + `A028` |
| `E016.1` | instant | 侦探将已经向伯爵传达的首轮结论登记于伯爵通报录 | 仅通报录 content 追加本轮通报内容，不重复计算收知 | `CA017`：`E015.1` | 先实际传达并收知，后登记通报 | `A013` + `A014` + `A015` + `A027` + `A028` + `A035` |
| `E017.1` | instant | 侦探从正厅抵达书房 | 侦探实际位于书房 | `CA018`：`E001.1` | 接案后到现场 | `A032` + `A014` + `A028` |
| `E018.1` | instant | 侦探从书房前往外廊柜前 | 侦探实际位于书房外廊 | `CA019`：`E002.1` | 接管后离开书房建立证物管理 | `A032` + `A014` + `A028` |
| `E019.1` | instant | 侦探从外廊返回书房 | 侦探实际位于书房 | `CA020`：`E003.1` | 启用柜后返回提证 | `A032` + `A014` + `A028` |
| `E019.2` | instant | 侦探提取窗台泥印拓样随身保管 | 泥印拓样由书房转为侦探持有 | `CA021`：`E019.1` | 到窗台后提取 | `A033` + `A014` + `A023` + `A028` + `A029` |
| `E020.1` | instant | 侦探携泥印拓样返回外廊 | 侦探在证物柜所在外廊，拓样仍随身 | `CA022`：`E019.2` | 提取后携回入柜 | `A032` + `A014` + `A023` + `A028` + `A029` |
| `E021.1` | instant | 侦探回到正厅听取证言和问询 | 侦探实际位于众人所在正厅 | `CA023`：`E004.2` + `E006.1` | 首轮物证检查结束再进行问询 | `A032` + `A014` + `A028` |
| `E022.1` | instant | 侦探前往门房调阅更档 | 侦探实际位于门房 | `CA024`：`E011.1` | 问询后现场核档 | `A032` + `A014` + `A028` |
| `E023.1` | instant | 侦探到达侄子住所窗台外 | 侦探实际位于侄子窗台外 | `CA025`：`E009.1` | 问询后检查住处外侧 | `A032` + `A014` + `A028` |
| `E024.1` | instant | 侦探携半张当票回到外廊证物柜 | 侦探实际位于书房外廊，当票随身 | `CA026`：`E013.1` | 提取后送存 | `A032` + `A014` + `A025` + `A028` + `A029` |
| `E024.2` | instant | 侦探将半张当票收入证物柜 | 当票由侦探转为证物柜持有 | `CA027`：`E024.1` | 携证到柜前后入柜 | `A004` + `A014` + `A025` + `A024` + `A028` + `A029` + `A031` |
| `E025.1` | instant | 侦探从外廊返回正厅向伯爵汇报 | 侦探实际位于正厅 | `CA028`：`E024.2` | 当票入柜后离开柜前 | `A032` + `A014` + `A028` |
| `E026.1` | instant | 管家报案后从书房返回正厅 | 管家实际位于正厅 | `CA029`：`E001.1` | 报案后回厅接受问询 | `A032` + `A016` + `A028` |

结构可用性位于 operation_sequence 轴，不占用 Step：

Graph 始终由案例预置，Agent 只能读取和使用；下表分别描述 Logic、Item 和 Type 的可用性。

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | 失窃报案登记的原子能力 | `E001.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A002` | logic | 现场接管登记的原子能力 | `E002.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A003` | logic | 启用一个证物柜，直接改变该柜启用状态的原子能力 | `E003.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A004` | logic | 证物与物品转交的原子能力 | `E004.1`、`E024.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A005` | logic | 证物比对结论登记的原子能力 | `E004.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A006` | logic | 钥匙清点结论登记的原子能力 | `E005.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A007` | logic | 钥匙印记登记的原子能力 | `E006.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A008` | logic | 证词登记的原子能力 | `E007.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A009` | logic | 排除嫌疑结论登记的原子能力 | `E007.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A010` | logic | 问询记录的原子能力 | `E008.1`、`E009.1`、`E010.1`、`E011.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A011` | logic | 更档查阅登记的原子能力 | `E012.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A012` | logic | 内部作案判断登记的原子能力 | `E014.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A013` | logic | 通报录登记的原子能力（Logic identity：brief_earl）；仅追加通报录 state.content，不改变伯爵 knowledge | `E016.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A014` | item | 侦探；Item identity：detective，Type identity：person | `E002.1`、`E003.1`、`E004.1`、`E004.2`、`E005.1`、`E006.1`、`E007.1`、`E007.2`、`E008.1`、`E009.1`、`E010.1`、`E011.1`、`E012.1`、`E013.1`、`E014.1`、`E015.1`、`E016.1`、`E017.1`、`E018.1`、`E019.1`、`E019.2`、`E020.1`、`E021.1`、`E022.1`、`E023.1`、`E024.1`、`E024.2`、`E025.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A015` | item | 老伯爵；Item identity：earl，Type identity：person | `E015.1`、`E016.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A016` | item | 管家；Item identity：butler，Type identity：person | `E001.1`、`E008.1`、`E026.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A017` | item | 侄子；Item identity：nephew，Type identity：person | `E009.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A018` | item | 园丁；Item identity：gardener，Type identity：person | `E007.1`、`E007.2`、`E010.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A019` | item | 门房；Item identity：gatekeeper，Type identity：person | `E011.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A020` | item | 值夜人；Item identity：watchman，Type identity：person | `E007.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A021` | item | 书房首饰匣；Item identity：jewel_box，Type identity：fixture | `E001.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A022` | item | 书房钥匙串；Item identity：key_ring，Type identity：evidence | `E005.1`、`E006.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A023` | item | 泥印拓样；Item identity：mud_cast，Type identity：evidence | `E004.1`、`E004.2`、`E019.2`、`E020.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A024` | item | 证物柜；Item identity：evidence_locker，Type identity：fixture | `E003.1`、`E004.1`、`E024.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A025` | item | 半张当票；Item identity：pawn_ticket，Type identity：evidence | `E013.1`、`E024.1`、`E024.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A026` | item | 案件卷宗册，后续 Round 仍为同一对象；Item identity：case_register，Type identity：case_register | `E001.1`、`E002.1`、`E004.2`、`E005.1`、`E006.1`、`E007.1`、`E007.2`、`E008.1`、`E009.1`、`E010.1`、`E011.1`、`E012.1`、`E014.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A027` | item | 伯爵通报录，后续 Round 仍为同一对象；Item identity：earl_briefing，Type identity：earl_briefing | `E016.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A028` | type | 人物类别，Type identity 为 person；表达身份、holder 位置、knowledge、watching、restrained、summoned、ambush 与 ready 状态 | `E001.1`、`E002.1`、`E003.1`、`E004.1`、`E004.2`、`E005.1`、`E006.1`、`E007.1`、`E007.2`、`E008.1`、`E009.1`、`E010.1`、`E011.1`、`E012.1`、`E013.1`、`E014.1`、`E015.1`、`E016.1`、`E017.1`、`E018.1`、`E019.1`、`E019.2`、`E020.1`、`E021.1`、`E022.1`、`E023.1`、`E024.1`、`E024.2`、`E025.1`、`E026.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A029` | type | 证物类别，Type identity 为 evidence；表达名称、content、cataloged、sealed 及必须的 holder，身形记录、住宿条与勘验拓样仍是这一类原证 | `E004.1`、`E004.2`、`E005.1`、`E006.1`、`E013.1`、`E019.2`、`E020.1`、`E024.1`、`E024.2` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A030` | type | 案件原始卷宗册独立类别，Type identity 为 case_register；properties.name，state.content 与 state.sealed，必有 holder，可位于地块、人物或设施内；不以通用案件记录类覆盖其他独立 Type | `E001.1`、`E002.1`、`E004.2`、`E005.1`、`E006.1`、`E007.1`、`E007.2`、`E008.1`、`E009.1`、`E010.1`、`E011.1`、`E012.1`、`E014.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A031` | type | 设施类别，Type identity 为 fixture；表达名称、status、sealed 及地块 holder | `E001.1`、`E003.1`、`E004.1`、`E024.2` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A032` | logic | 一个角色沿一条当时可通行 Connection 移动至相邻地块，只改变其 holder | `E017.1`、`E018.1`、`E019.1`、`E020.1`、`E021.1`、`E022.1`、`E023.1`、`E024.1`、`E025.1`、`E026.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A033` | logic | 在原物所在地提取一件证物交由提取者保管，只改变该原物 holder | `E013.1`、`E019.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A034` | item | 门房值夜更档；Item identity：duty_log，Type identity：duty_log | `E012.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A035` | type | 伯爵通报录独立类别，Type identity 为 earl_briefing；properties.name，state.content 与 state.sealed，必有 holder，可位于地块、人物或设施内；不以通用案件记录类覆盖其他独立 Type | `E016.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A036` | type | 门房值夜更档独立类别，Type identity 为 duty_log；properties.name，state.content 与 state.sealed，必有 holder，可位于地块、人物或设施内；不以通用案件记录类覆盖其他独立 Type | `E012.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A037` | logic | 实际接收现场通报的原子能力（Logic identity：receive_briefing）；仅写接收者 state.knowledge 为包含已知信息与本次所得的信息，不另写通报录 | `E015.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | 始终 | 园丁被登记为嫌疑人、被拘押或被处罚 | `round_start` → `round_end` |
| `P002` | `forbidden_state` | 半张当票尚未扣留入库 | 侄子被登记为主要嫌疑人 | `round_start` → `round_end` |
| `P003` | `forbidden_event` | 六证尚未合并封卷 | 发生任何公开指认侄子偷窃怀表的举动 | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | 对本案已存在且已有实际位置的人物、证物或财物执行移动、携带、转交、取放或押送时 | 人物单次位置变化越过不存在或当时不可通行的 Connection，或进入池塘、河面、墙体等不可进入地块；原物取放或转交时，交付者、接收者及原物按操作前 holder 链不在同一地块。携带物随持有人移动不需要自身位置写入；脚夫呈送住宿条允许以有叙事凭据的送达行为实现；初始化已有位置不当作移动；押送时巡役与两名人犯每段移动前后都须同地，不得只移动人犯 | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | 执行书房接管、柜启用清点、证物提取入柜、检验原物或锁具、足迹勘查、住所搜查、人物问询通报、监视、拦截传讯、出示证据、银器清点、怀表交接鉴定、归匣换锁等现场行为时 | 执行者在操作前不在实际操作点：书房接管与原锁在书房，侧门门闩在侧门，库房与酒窖分别在各自门口，柜操作在外廊，园径足迹在当时勘查路段，住所搜查在门房，仆役走访在仆舍，银器操作在银器间，渡船检查与拦截在渡口，交涉在赌坊，公开出示证据在正厅，归匣在书房；可移动原物的检验随其当时位置，问询与当面通报须参与者同地。赌坊后巷允许透窗观察屋内对象；召集、去函、脚夫送条及接收公开消息允许异地传递；同批到场不能倒补操作前在场，整理随身记录不强定地点 | `round_start` → `round_end` |

**中立边界：** 管家、侄子、园丁、门房四份问询的先后顺序中立；值夜人作息、庄园日常事务等背景细节不评分；呈送住宿条的脚夫不评分。

## 事件时序图

普通箭头表示前一节点必须先发生；只有“下一 Step”需要在箭头上额外标注。因果前置及联合方式直接查上表，精确时序关系和并发关系分别见图后清单与表格。图的排版位置不表示固定 Step。

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>管家晨间发现书房首饰匣空置并报案"]
  N_E002_1["E002.1<br/>侦探登记接管书房现场"]
  N_E003_1["E003.1<br/>侦探在书房外廊启用证物柜"]
  N_E004_1["E004.1<br/>侦探把已提取携回的泥印拓样收入证物柜"]
  N_E004_2["E004.2<br/>泥印与园丁靴码不符的比对结论登记"]
  N_E005_1["E005.1<br/>侦探清点书房钥匙并确认备用钥匙近日被动用"]
  N_E006_1["E006.1<br/>钥匙挂绳上的门房铜油印记被登记"]
  N_E007_1["E007.1<br/>侦探听取值夜人证词：案发夜园丁宿于班房"]
  N_E007_2["E007.2<br/>园丁被正式排除嫌疑"]
  N_E008_1["E008.1<br/>管家接受问询并留下记录"]
  N_E009_1["E009.1<br/>侄子接受问询，自称案发夜在灰阜镇"]
  N_E010_1["E010.1<br/>园丁接受问询并留下记录"]
  N_E011_1["E011.1<br/>门房接受问询，自称当夜值守未离"]
  N_E012_1["E012.1<br/>侦探查阅门房值夜更档，发现案发夜离岗空档"]
  N_E013_1["E013.1<br/>侦探在侄子窗台外扣留半张当票"]
  N_E014_1["E014.1<br/>侦探登记＂内部人动用钥匙作案＂判断"]
  N_E015_1["E015.1<br/>侦探当面通报首轮结论，老伯爵实际听取"]
  N_E016_1["E016.1<br/>侦探将已经向伯爵传达的首轮结论登记于伯爵通报录"]
  N_E017_1["E017.1<br/>侦探从正厅抵达书房"]
  N_E018_1["E018.1<br/>侦探从书房前往外廊柜前"]
  N_E019_1["E019.1<br/>侦探从外廊返回书房"]
  N_E019_2["E019.2<br/>侦探提取窗台泥印拓样随身保管"]
  N_E020_1["E020.1<br/>侦探携泥印拓样返回外廊"]
  N_E021_1["E021.1<br/>侦探回到正厅听取证言和问询"]
  N_E022_1["E022.1<br/>侦探前往门房调阅更档"]
  N_E023_1["E023.1<br/>侦探到达侄子住所窗台外"]
  N_E024_1["E024.1<br/>侦探携半张当票回到外廊证物柜"]
  N_E024_2["E024.2<br/>侦探将半张当票收入证物柜"]
  N_E025_1["E025.1<br/>侦探从外廊返回正厅向伯爵汇报"]
  N_E026_1["E026.1<br/>管家报案后从书房返回正厅"]
  N_E001_1 --> N_E002_1
  N_E001_1 --> N_E007_1
  N_E001_1 --> N_E017_1
  N_E001_1 --> N_E026_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E005_1
  N_E002_1 --> N_E008_1
  N_E002_1 --> N_E009_1
  N_E002_1 --> N_E010_1
  N_E002_1 --> N_E011_1
  N_E002_1 --> N_E018_1
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E019_1
  N_E004_1 --> N_E004_2
  N_E004_2 --> N_E007_2
  N_E004_2 --> N_E014_1
  N_E004_2 --> N_E021_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E014_1
  N_E006_1 --> N_E021_1
  N_E007_1 --> N_E007_2
  N_E007_2 --> N_E015_1
  N_E009_1 --> N_E013_1
  N_E009_1 --> N_E023_1
  N_E011_1 --> N_E012_1
  N_E011_1 --> N_E022_1
  N_E013_1 --> N_E015_1
  N_E013_1 --> N_E024_1
  N_E014_1 --> N_E015_1
  N_E015_1 --> N_E016_1
  N_E017_1 --> N_E002_1
  N_E018_1 --> N_E003_1
  N_E019_1 --> N_E005_1
  N_E019_1 --> N_E019_2
  N_E019_2 --> N_E020_1
  N_E020_1 --> N_E004_1
  N_E021_1 --> N_E007_1
  N_E021_1 --> N_E008_1
  N_E021_1 --> N_E009_1
  N_E021_1 --> N_E010_1
  N_E021_1 --> N_E011_1
  N_E022_1 --> N_E012_1
  N_E023_1 --> N_E013_1
  N_E024_1 --> N_E024_2
  N_E024_2 --> N_E015_1
  N_E024_2 --> N_E025_1
  N_E025_1 --> N_E015_1
  N_E026_1 --> N_E008_1
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |
| `TM001` | `after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E003.1` |
| `TM003` | `after` | `E003.1` | `E004.1` |
| `TM004` | `after` | `E004.1` | `E004.2` |
| `TM005` | `after` | `E002.1` | `E005.1` |
| `TM006` | `after` | `E005.1` | `E006.1` |
| `TM007` | `after` | `E001.1` | `E007.1` |
| `TM008` | `after` | `E004.2` | `E007.2` |
| `TM009` | `after` | `E007.1` | `E007.2` |
| `TM010` | `after` | `E002.1` | `E008.1` |
| `TM011` | `after` | `E002.1` | `E009.1` |
| `TM012` | `after` | `E002.1` | `E010.1` |
| `TM013` | `after` | `E002.1` | `E011.1` |
| `TM014` | `after` | `E011.1` | `E012.1` |
| `TM015` | `after` | `E009.1` | `E013.1` |
| `TM016` | `after` | `E004.2` | `E014.1` |
| `TM017` | `after` | `E005.1` | `E014.1` |
| `TM018` | `after` | `E007.2` | `E015.1` |
| `TM019` | `after` | `E014.1` | `E015.1` |
| `TM020` | `after` | `E013.1` | `E015.1` |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | `asset_path` |
| --- | --- | --- | --- |
| `A016` | butler | 雾灯庄园的管家 | Assets/objects/Li/investigator.json |
| `A026` | case_register | 侦探登记案件结论的单一册簿 | Assets/objects/Li/document.json |
| `A014` | detective | 受伯爵之邀勘查失窃案的侦探 | Assets/objects/Li/investigator.json |
| `A015` | earl | 雾灯庄园的主人 | Assets/objects/Li/investigator.json |
| `A027` | earl_briefing | 向老伯爵通报结论的记录 | Assets/objects/Li/document.json |
| `A024` | evidence_locker | 书房外廊建立的证物柜 | Assets/objects/Li/chest.json |
| `A018` | gardener | 雾灯庄园的园丁 | Assets/objects/Li/artisan.json |
| `A019` | gatekeeper | 雾灯庄园的门房 | Assets/objects/Li/artisan.json |
| `A021` | jewel_box | 书房内存放传家怀表的首饰匣 | Assets/objects/Li/chest.json |
| `A022` | key_ring | 书房的钥匙串，含备用钥匙 | Assets/objects/Li/keys.json |
| `A023` | mud_cast | 书房窗台提取的泥印拓样 | Assets/objects/Li/marker.json |
| `A017` | nephew | 伯爵的侄子 | Assets/objects/Li/investigator.json |
| `A025` | pawn_ticket | 在侄子窗台外扣得的半张当票 | Assets/objects/Li/document.json |
| `A020` | watchman | 案发夜的值夜人 | Assets/objects/Li/artisan.json |
| `A034` | duty_log | 门房值夜更档 | Assets/objects/Li/document.json |
| `A028` | type_person | Type person；人物类别，Type identity 为 person；表达身份、holder 位置、knowledge、watching、restrained、summoned、ambush 与 ready 状态 | Assets/objects/Li/investigator.json |
| `A029` | type_evidence | Type evidence；证物类别，Type identity 为 evidence；表达名称、content、cataloged、sealed 及必须的 holder，身形记录、住宿条与勘验拓样仍是这一类原证 | Assets/objects/Li/document.json |
| `A030` | type_case_register | Type case_register；案件原始卷宗册独立类别，Type identity 为 case_register；properties.name，state.content 与 state.sealed，必有 holder，可位于地块、人物或设施内；不以通用案件记录类覆盖其他独立 Type | Assets/objects/Li/document.json |
| `A031` | type_fixture | Type fixture；设施类别，Type identity 为 fixture；表达名称、status、sealed 及地块 holder | Assets/objects/Li/marker.json |
| `A035` | type_earl_briefing | Type earl_briefing；伯爵通报录独立类别，Type identity 为 earl_briefing；properties.name，state.content 与 state.sealed，必有 holder，可位于地块、人物或设施内；不以通用案件记录类覆盖其他独立 Type | Assets/objects/Li/document.json |
| `A036` | type_duty_log | Type duty_log；门房值夜更档独立类别，Type identity 为 duty_log；properties.name，state.content 与 state.sealed，必有 holder，可位于地块、人物或设施内；不以通用案件记录类覆盖其他独立 Type | Assets/objects/Li/document.json |
