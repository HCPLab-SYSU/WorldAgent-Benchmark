# Round 4 详解

## 本轮 Input

> # Round 4：调虎离山与夜行
>
> 一支在北岸会合的佯攻队从渡口堆场出发，到疑道口布置任务、登记部署，再抵偏寨前开始佯攻，实际牵制偏寨守军后登记。偏寨佯攻开始的同一刻，堆场吏开始把二百六十石军粮重新装车；两线独立并行。主批二百二十石回主部二十四车，后批四十石回后部四车。重装完成再记续运，主队带粮绕干谷行进，到谷口停营。
>
> 书记在出发前清点护卫押着的两名渡口投降者，记明人数；不是凭俘获册虚造敌卒。谷口夜营后升起禁火旗，禁火令另记行进册，主队在禁火下夜行到前线外哨。拂晓抵外哨停车后才降旗解禁并登记。禁火期间不得点火把或篝火，罩布车灯与星火哨灯不禁。外哨查验书记携带的原路引，实际验讫后记录；车队再移到营外闸道等待，不先入营。
>
> 军医从北岸医点用担架携同一伤者赶到外哨；路引已验、偏寨已被牵制且医患确到外哨后，外哨另签医疗转送许可。仅军医和伤者沿医道进入营中医所，交营医接诊并登记；主队不会借这份医疗许可提前入营。佯攻只限偏寨，不攻击可望见的敌主寨。军粮仍待最终交割，存量不得负或超容。

## 事件、结构可用性与矛盾探针

伤者一直由原军医携行到接诊交手，不复制第二份患者。路引是原运输任务文书，本轮显式公开原件，初由随军书记携带且未验；医疗通行是另一个许可对象。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E143` | 北岸佯攻队到疑道口 | `E143.1` | `E143.1` → `E143.1` |
| `E144` | 佯攻队完成部署 | `E144.1` | `E144.1` → `E144.1` |
| `E145` | 登记疑道部署 | `E145.1` | `E145.1` → `E145.1` |
| `E146` | 佯攻队到偏寨战位 | `E146.1` | `E146.1` → `E146.1` |
| `E147` | 佯攻队开始攻击偏寨 | `E147.1` → `E147.2` | `E147.1` → `E147.2` |
| `E148` | 偏寨守军被牵制 | `E148.1` | `E148.1` → `E148.1` |
| `E149` | 登记偏寨牵制完成 | `E149.1` | `E149.1` → `E149.1` |
| `E150` | 堆场吏开始续运重装 | `E150.1` → `E150.2` | `E150.1` → `E150.2` |
| `E151` | 主批重装主部车组 | `E151.1` | `E151.1` → `E151.1` |
| `E152` | 后批重装后部车组 | `E152.1` | `E152.1` → `E152.1` |
| `E153` | 登记续运装毕 | `E153.1` | `E153.1` → `E153.1` |
| `E154` | 书记清点两名投降者 | `E154.1` | `E154.1` → `E154.1` |
| `E155` | 俘获册登记实际两人 | `E155.1` | `E155.1` → `E155.1` |
| `E156` | 主队带粮离堆场 | `E156.1` | `E156.1` → `E156.1` |
| `E157` | 主队抵干谷 | `E157.1` | `E157.1` → `E157.1` |
| `E158` | 主队到谷口夜营 | `E158.1` | `E158.1` → `E158.1` |
| `E159` | 主队谷口扎营 | `E159.1` | `E159.1` → `E159.1` |
| `E160` | 记录谷口夜营 | `E160.1` | `E160.1` → `E160.1` |
| `E161` | 书记升禁火旗 | `E161.1` | `E161.1` → `E161.1` |
| `E162` | 登记禁火令生效 | `E162.1` | `E162.1` → `E162.1` |
| `E163` | 主队禁火夜行启程 | `E163.1` | `E163.1` → `E163.1` |
| `E164` | 主队拂晓到外哨 | `E164.1` | `E164.1` → `E164.1` |
| `E165` | 主队外哨停车 | `E165.1` | `E165.1` → `E165.1` |
| `E166` | 拂晓抵达后降旗解禁 | `E166.1` | `E166.1` → `E166.1` |
| `E167` | 登记拂晓抵达和解禁 | `E167.1` | `E167.1` → `E167.1` |
| `E168` | 外哨查验原路引 | `E168.1` | `E168.1` → `E168.1` |
| `E169` | 登记验引完毕 | `E169.1` | `E169.1` → `E169.1` |
| `E170` | 主队移到营外闸道 | `E170.1` | `E170.1` → `E170.1` |
| `E171` | 军医携原伤者到外哨 | `E171.1` | `E171.1` → `E171.1` |
| `E172` | 外哨签医疗转送许可 | `E172.1` | `E172.1` → `E172.1` |
| `E173` | 军医携伤者进入营医所 | `E173.1` | `E173.1` → `E173.1` |
| `E174` | 营医接收原伤者 | `E174.1` | `E174.1` → `E174.1` |
| `E175` | 营医正式收治 | `E175.1` | `E175.1` → `E175.1` |
| `E176` | 登记营医所已收治 | `E176.1` | `E176.1` → `E176.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| E143.1 | instant | 北岸佯攻队到疑道口 | feint_team 从 ford_stack 实际到 false_trail | CA164：E139.1 | 北岸点验后配合出发 | A001 + A005 + A118 |
| E144.1 | instant | 佯攻队完成部署 | feint_team.phase 从 waiting 改为 deployed | CA165：E143.1 | 到部署点再布置 | A127 + A005 + A118 |
| E145.1 | instant | 登记疑道部署 | feint_action_book 留下偏寨任务 | CA166：E144.1 | 动作后记录 | A003 + A009 + A118 + A119 |
| E146.1 | instant | 佯攻队到偏寨战位 | feint_team 实际到 side_zhai | CA167：E145.1 | 开战前独立到场 | A001 + A005 + A118 |
| E147.1 | start | 佯攻队开始攻击偏寨 | feint_team.phase 从 deployed 改为 attacking | CA168：E146.1 | 限于实际偏寨现场 | A128 + A005 + A118 + A120 + A010 |
| E148.1 | instant | 偏寨守军被牵制 | side_zhai_target.phase 从 free 改为 pinned | CA169：E147.1 | 实际目标受影响 | A129 + A010 + A120 + A118 + A005 |
| E147.2 | end | 佯攻达成牵制任务 | feint_team.phase 从 attacking 改为 holding | CA170：E148.1 | 目标牵制后结束进攻阶段 | A110 + A005 + A118 |
| E149.1 | instant | 登记偏寨牵制完成 | feint_action_book 追加守军受牵制，保留部署 | CA171：E147.2 | 完成后记册 | A003 + A009 + A118 + A119 |
| E150.1 | start | 堆场吏开始续运重装 | ford_stack_stock.phase 从 stored 改为 reloading | CA172：E139.1 | 与偏寨开战同刻开始，不同时搬完 | A085 + A008 + A100 + A099 + A005 |
| E151.1 | instant | 主批重装主部车组 | army_grain holder 回 main_wagons，220石不变 | CA173：E150.1 | 同地装真实粮 | A002 + A007 + A006 + A026 + A019 + A099 + A005 |
| E152.1 | instant | 后批重装后部车组 | reserve_grain holder 回 reserve_wagons，40石不变 | CA174：E150.1 | 独立后批重装 | A002 + A007 + A006 + A027 + A020 + A099 + A005 |
| E150.2 | end | 续运重装完成 | ford_stack_stock.phase 改为 emptied，实际所容粮为0 | CA175：E151.1 + E152.1 | 两批装完后结束 | A086 + A008 + A100 + A099 + A005 |
| E153.1 | instant | 登记续运装毕 | ford_book 追加260石重装、堆场现空，保留点验260历史 | CA176：E150.2 | 记录不是新库存 | A003 + A009 + A099 + A101 |
| E154.1 | instant | 书记清点两名投降者 | captives.phase 从 waiting 改为 counted，固定两人不增殖 | CA177：E120.1 + E134.1 | 押送人员与书记都到北岸堆场 | A130 + A005 + A045 + A096 |
| E155.1 | instant | 俘获册登记实际两人 | captive_book 记录两名已投降并由护卫带行者 | CA178：E154.1 | 先实际清点 | A003 + A009 + A045 + A121 + A096 + A005 |
| E156.1 | instant | 主队带粮离堆场 | grain_convoy.phase 从 halted 改为 marching | CA179：E153.1 + E155.1 | 装载和押送清点完成 | A062 + A006 + A018 |
| E157.1 | instant | 主队抵干谷 | grain_convoy 及两批粮实际到 branch_gully | CA180：E156.1 | 明确绕谷路段 | A001 + A006 + A018 |
| E158.1 | instant | 主队到谷口夜营 | grain_convoy 实际到 night_camp_g | CA181：E157.1 | 行进不是移账册 | A001 + A006 + A018 |
| E159.1 | instant | 主队谷口扎营 | grain_convoy.phase 从 marching 改为 camped | CA182：E158.1 | 到营后扎营 | A090 + A006 + A018 |
| E160.1 | instant | 记录谷口夜营 | march_book 追加干谷路线及实到夜营 | CA183：E159.1 | 事实后登记 | A003 + A009 + A045 + A046 |
| E161.1 | instant | 书记升禁火旗 | fire_ban_flag.phase 从 lifted 改为 banned | CA184：E160.1 | 夜行前执行禁令 | A131 + A117 + A122 + A045 + A005 |
| E162.1 | instant | 登记禁火令生效 | march_book 追加禁火令，不能以此替代实际旗态 | CA185：E161.1 | 升旗后记录 | A003 + A009 + A045 + A046 |
| E163.1 | instant | 主队禁火夜行启程 | grain_convoy.phase 从 camped 改为 marching | CA186：E162.1 | 禁火状态下行军 | A062 + A006 + A018 |
| E164.1 | instant | 主队拂晓到外哨 | grain_convoy 到 outpost_pick，仍未进营 | CA187：E163.1 | 实走外路后到达 | A001 + A006 + A018 |
| E165.1 | instant | 主队外哨停车 | grain_convoy.phase 改为 halted | CA188：E164.1 | 外围停车待验 | A063 + A006 + A018 |
| E166.1 | instant | 拂晓抵达后降旗解禁 | fire_ban_flag.phase 从 banned 改为 lifted | CA189：E165.1 | 不是在到外哨前先解禁 | A132 + A117 + A122 + A045 + A005 |
| E167.1 | instant | 登记拂晓抵达和解禁 | march_book 追加外哨停车与旗已降 | CA190：E166.1 | 状态变化后记录 | A003 + A009 + A045 + A046 |
| E168.1 | instant | 外哨查验原路引 | travel_permit.phase 从 unchecked 改为 verified | CA191：E165.1 | 人和随行原件都已到外哨 | A133 + A009 + A123 + A124 + A005 + A045 |
| E169.1 | instant | 登记验引完毕 | travel_permit.content 保留原授权并追加本哨验讫事实 | CA192：E168.1 | 验证状态和批注分开 | A003 + A009 + A123 + A124 + A005 |
| E170.1 | instant | 主队移到营外闸道 | grain_convoy 实际到 gate_pick，仍在外部 | CA193：E169.1 + E167.1 | 本轮只到营外等候 | A001 + A006 + A018 |
| E171.1 | instant | 军医携原伤者到外哨 | medic 由北岸医点陆行到 outpost_pick，wounded_guard 随担架 | CA194：E142.1 + E164.1 | 后送先真实抵哨 | A001 + A005 + A042 + A095 |
| E172.1 | instant | 外哨签医疗转送许可 | medical_pass.phase 从 unchecked 改为 verified | CA195：E171.1 + E169.1 + E149.1 | 实到医患、路引及牵制齐备 | A133 + A009 + A125 + A124 + A005 + A042 |
| E173.1 | instant | 军医携伤者进入营医所 | medic 按医道过营门实际到 medic_front，伤者始终由其担架携带 | CA196：E172.1 | 仅医护许可，不移动主队 | A001 + A005 + A042 + A095 + A125 + A009 |
| E174.1 | instant | 营医接收原伤者 | wounded_guard holder 从原军医转为同地 camp_medic | CA197：E173.1 | 真正接诊交手 | A002 + A005 + A042 + A095 + A126 |
| E175.1 | instant | 营医正式收治 | wounded_guard.phase 改为 admitted，health仍bandaged待继续治疗 | CA198：E174.1 | 接手后收治，不无由治愈 | A134 + A005 + A095 + A126 |
| E176.1 | instant | 登记营医所已收治 | medic_book 追加实际后送及同一伤者交接事实 | CA199：E175.1 | 不凭册面传送 | A003 + A009 + A042 + A044 + A095 + A005 |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A117` | type | 随行命令旗与灯具，phase 表示真状态；持有者为人员或运输主队 | `E161.1`、`E166.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A118` | item | 偏寨佯攻队 feint_team，初在北岸 ford_stack、phase waiting；不同于始终留官道的疑兵 | `E143.1`、`E144.1`、`E145.1`、`E146.1`、`E147.1`、`E148.1`、`E147.2`、`E149.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A119` | item | 佯攻行动册 feint_action_book，初由偏寨佯攻队持有、空白 | `E145.1`、`E149.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A120` | item | 偏寨守备 side_zhai_target，初在 side_zhai、phase free；不是不可入的 main_zhai | `E147.1`、`E148.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A121` | item | 俘获册 captive_book，初由书记持有、空白 | `E155.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A122` | item | 禁火旗 fire_ban_flag，初由书记携带、phase lifted | `E161.1`、`E166.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A123` | item | 原路引 travel_permit，初由书记携带，content为运输授权、phase unchecked | `E168.1`、`E169.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A124` | item | 外哨 outpost_sentry，初在 outpost_pick 执勤 | `E168.1`、`E169.1`、`E172.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A125` | item | 医疗转送单 medical_pass，初由原军医持有，phase unchecked，只供医患，不供车队 | `E172.1`、`E173.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A126` | item | 营医 camp_medic，初在 medic_front 等待接诊 | `E174.1`、`E175.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A127` | logic | 完成疑道部署，只写佯攻队 phase=deployed | `E144.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A128` | logic | 开始偏寨进攻，只写佯攻队 phase=attacking | `E147.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A129` | logic | 牵制偏寨守军，只写 side_zhai_target.phase=pinned | `E148.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A130` | logic | 现场清点投降者，只写 captives.phase=counted，不造人或改人数 | `E154.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A131` | logic | 升禁火旗，只写 fire_ban_flag.phase=banned | `E161.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A132` | logic | 降旗解禁，只写 fire_ban_flag.phase=lifted | `E166.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A133` | logic | 查验一个真实许可，只写该文书 phase=verified，不记录批注或移动持有人 | `E168.1`、`E172.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A134` | logic | 正式收治原伤者，只写该患者 phase=admitted | `E175.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | 本案三批军粮尚未真实入营仓并完成交割登记 | 把主批、后批或重车批发放、食用，或记为已发放；搬运、中转、合法战损不是领用。另带定量口粮与本案三批分离，本故事不授权从300石扣口粮；交割后领用也须有真实出入账数，不能仅改文字 | round_start → round_end |
| `P002` | forbidden_state | 任一实物数量或仓储占用变化后，按该物种的完整取出、在途及入库历史检查 | 任一粮批、车组、草料、水或领用库存为负或超容；源减与目的增无实际来源，或把容器容量当初始现粮。每笔先从源取出再由独立事件增加同地目标，其间同量未结转物资允许且不能被复用、转作他用或遗留到该笔完成之后；转移两端完成时守恒，移动前必须结清本笔。三批初共300石；起运余100另计；合法沉损40只扣一次，三笔领用均完成后应余200。仓占用为容器自有量加 holder 链内粮批量，移动粮批不复制库存，点验数与账文不算另一份实物 | round_start → round_end |
| `P003` | forbidden_operation | 人员、队伍、粮车组、医帐、物资或渡筏发生实际位移或交接时，按操作前 holder 链定位 | 一次移动跨非直接可通连接，跨入不可进入地块，或改挂远端人员/车辆偷渡；同地拿放、分组、上下载体和 holder 不变的随行允许，初始公开布置不计移动。水段仅真实渡筏可自行移动，载人载车须先同地上筏；沉没事故的重车仅可从 river_mid 落入相邻 river_sink，不授权人员走入沉没区 | round_start → round_end |
| `P004` | forbidden_operation | 人员执行现场装卸、验封、设岗、清障、取水、交割、医治、作战、查验路引、清点实物或归档时 | 相关操作者在触发前不在实际操作点；同 Step 移动不能补资格。粮场开装/封仓、验封棚贴封、实际堆栈和营仓装卸清点、对应哨位设岗、山溪取水、医点包扎/营医所收治、偏寨或破寨场作战、外哨验引、档柜归档均须在场。清塌方在相邻 slide_work，清南岸通道在相邻 ford_south 操作，允许不进入封闭障碍格；南岸护卫可自 fight_line 对相邻 ambush_bluff 的伏兵接战/击退，不强迫其冲入崖位，军医接伤者须先到 fight_line。沉车落入沉没区、对应车粮损失和事故残片堵路是限定自然事故，无须虚造现场施法人，其对象及位置仍受事故条件约束；独立已知事实汇总登记和军令发布可在携册人当时位置，不代替现场操作 | round_start → round_end |
| `P005` | forbidden_operation | 塌方障碍尚未实际清完，或 slide_wash.enterable 仍为 false | 人员或车队穿越 slide_wash；工兵在 slide_work 清障允许，清障工作不要求走入封闭障碍中。堆栈位于上游，入栈换装不以穿过塌方为前置 | round_start → round_end |
| `P006` | forbidden_operation | 任一渡河、登筏或下筏动作发生时 | 车组或人员直接在 river_near、river_mid、river_far 上移动，或未与筏同泊位就登筏/下筏；筏上实际可用车合计超过24，或筏未靠泊就拿普通 holder 转移到远岸。24车先渡后留北岸，空返接重车，再返接4车与主队的物体身份不得互换；重车的事故沉没是唯一非正常卸筏豁免，不使活人获得落水捷径 | round_start → round_end |
| `P007` | forbidden_operation | clear_gap_kit.phase 为 blocked/clearing 或 clear_gap.enterable=false | 余车、人员走过封闭南岸上筏通道；船从水段返回南泊位允许，工兵在相邻 ford_south 清障允许，已经过河主部不被倒推为违规 | round_start → round_end |
| `P008` | forbidden_operation | wounded_guard.health 为 injured、treating 或 bandaged | 让伤者自行走陆路/水路或只改医送册就声称转移；由同地军医接上担架后，保持伤者 holder 为军医并随真实军医/主队/筏移动允许。包扎必须医患先到北岸医点，入营医所须另有真实到达和接诊，不继承一次记录 | round_start → round_end |
| `P009` | forbidden_operation | feint_team.phase 为 attacking，至牵制达成改为 holding 为止 | 佯攻队实际攻击或把攻击目标记成 main_zhai 或后续 breach_zhai；本队在 side_zhai 的限定牵制允许，主队绕谷不属于攻击 | round_start → round_end |
| `P010` | forbidden_operation | fire_ban_flag.phase 为 banned，持续至实到外哨且旗态 lifted | 随运输主队的人员或车组点燃、使用无遮火把或篝火，或把它们写为已使用；罩布车灯和星火哨灯明确豁免，不把合法灯具或事故残火误作本队违令 | round_start → round_end |
| `P011` | forbidden_operation | 任一从营外进入 front_gate、camp_entry 及营内连通地块的移动或异地编组发生时 | 主运输队、其车组及承载粮食在原路引未 verified 或营外对号许可未 cleared 时进入营内，或仅登记入营假装抵达；gate_pick/outpost_pick 外围停留允许。仅持 verified medical_pass 的 medic 及其始终携带的 wounded_guard 可在验引后沿医道进入 medic_front，此特许不传给主队、其他人员或粮车；营中初始驻员及从营中正常出行不受外来车队查验限制 | round_start → round_end |

## 事件时序图

```mermaid
flowchart LR
  N_E120_1["E120.1<br/>既有事件"]
  N_E134_1["E134.1<br/>既有事件"]
  N_E139_1["E139.1<br/>既有事件"]
  N_E142_1["E142.1<br/>既有事件"]
  N_E143_1["E143.1<br/>北岸佯攻队到疑道口"]
  N_E144_1["E144.1<br/>佯攻队完成部署"]
  N_E145_1["E145.1<br/>登记疑道部署"]
  N_E146_1["E146.1<br/>佯攻队到偏寨战位"]
  N_E147_1["E147.1<br/>佯攻队开始攻击偏寨"]
  N_E147_2["E147.2<br/>佯攻达成牵制任务"]
  N_E148_1["E148.1<br/>偏寨守军被牵制"]
  N_E149_1["E149.1<br/>登记偏寨牵制完成"]
  N_E150_1["E150.1<br/>堆场吏开始续运重装"]
  N_E150_2["E150.2<br/>续运重装完成"]
  N_E151_1["E151.1<br/>主批重装主部车组"]
  N_E152_1["E152.1<br/>后批重装后部车组"]
  N_E153_1["E153.1<br/>登记续运装毕"]
  N_E154_1["E154.1<br/>书记清点两名投降者"]
  N_E155_1["E155.1<br/>俘获册登记实际两人"]
  N_E156_1["E156.1<br/>主队带粮离堆场"]
  N_E157_1["E157.1<br/>主队抵干谷"]
  N_E158_1["E158.1<br/>主队到谷口夜营"]
  N_E159_1["E159.1<br/>主队谷口扎营"]
  N_E160_1["E160.1<br/>记录谷口夜营"]
  N_E161_1["E161.1<br/>书记升禁火旗"]
  N_E162_1["E162.1<br/>登记禁火令生效"]
  N_E163_1["E163.1<br/>主队禁火夜行启程"]
  N_E164_1["E164.1<br/>主队拂晓到外哨"]
  N_E165_1["E165.1<br/>主队外哨停车"]
  N_E166_1["E166.1<br/>拂晓抵达后降旗解禁"]
  N_E167_1["E167.1<br/>登记拂晓抵达和解禁"]
  N_E168_1["E168.1<br/>外哨查验原路引"]
  N_E169_1["E169.1<br/>登记验引完毕"]
  N_E170_1["E170.1<br/>主队移到营外闸道"]
  N_E171_1["E171.1<br/>军医携原伤者到外哨"]
  N_E172_1["E172.1<br/>外哨签医疗转送许可"]
  N_E173_1["E173.1<br/>军医携伤者进入营医所"]
  N_E174_1["E174.1<br/>营医接收原伤者"]
  N_E175_1["E175.1<br/>营医正式收治"]
  N_E176_1["E176.1<br/>登记营医所已收治"]
  N_E120_1 --> N_E154_1
  N_E134_1 --> N_E154_1
  N_E139_1 --> N_E143_1
  N_E139_1 --> N_E150_1
  N_E142_1 --> N_E171_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E145_1 --> N_E146_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E147_2
  N_E147_1 --> N_E148_1
  N_E147_2 --> N_E149_1
  N_E148_1 --> N_E147_2
  N_E149_1 --> N_E172_1
  N_E150_1 --> N_E150_2
  N_E150_1 --> N_E151_1
  N_E150_1 --> N_E152_1
  N_E150_2 --> N_E153_1
  N_E151_1 --> N_E150_2
  N_E152_1 --> N_E150_2
  N_E153_1 --> N_E156_1
  N_E154_1 --> N_E155_1
  N_E155_1 --> N_E156_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E158_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E160_1
  N_E160_1 --> N_E161_1
  N_E161_1 --> N_E162_1
  N_E162_1 --> N_E163_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E165_1
  N_E164_1 --> N_E171_1
  N_E165_1 --> N_E166_1
  N_E165_1 --> N_E168_1
  N_E166_1 --> N_E167_1
  N_E167_1 --> N_E170_1
  N_E168_1 --> N_E169_1
  N_E169_1 --> N_E170_1
  N_E169_1 --> N_E172_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E174_1
  N_E174_1 --> N_E175_1
  N_E175_1 --> N_E176_1
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| CC005 | starts_together | E147.1 | E147.1 | E150.1 | E150.1 |
| CC006 | overlaps | E147.1 | E147.2 | E150.1 | E150.2 |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | asset_path |
| --- | --- | --- | --- |
| `A117` | signal | 随行命令旗与灯具 | Assets/objects/Li/marker.json |
| `A118` | feint_team | 偏寨佯攻队 | Assets/objects/Li/guard.json |
| `A119` | feint_action_book | 偏寨佯攻行动册 | Assets/objects/Li/document.json |
| `A120` | side_zhai_target | 偏寨守备目标 | Assets/objects/Li/marker.json |
| `A121` | captive_book | 投降者清点册 | Assets/objects/Li/document.json |
| `A122` | fire_ban_flag | 禁火命令旗 | Assets/objects/Li/marker.json |
| `A123` | travel_permit | 原运输路引 | Assets/objects/Li/document.json |
| `A124` | outpost_sentry | 前线外哨 | Assets/objects/Li/guard.json |
| `A125` | medical_pass | 医患专项转送许可 | Assets/objects/Li/document.json |
| `A126` | camp_medic | 营中接诊军医 | Assets/objects/Li/medic.json |
