# Round 5 详解

## 本轮 Input

> # Round 5：交割与反攻
>
> 车队仍在营外闸道。营门哨核对原路引和车队番号，签发本次入营放行；主队这才开拔，穿营门到营仓停车。营仓本次初无存粮，容量一千五百石。仓吏开始接粮，主批二百二十石、后批四十石各自从原车组卸入营仓；卸妥点验二百六十石，交割册写毕，营仓正式完成交割。
>
> 护送队把两名投降者交给营中看守，然后离车到校场准备反击。第一营实际领取二十石的同时，护送队完成反击集结；随后第二、第三营各领二十石，三营共领六十石，全从主批支取，主批余一百六十石、后批仍四十石，营仓合余二百石，实领后再记账。集结后的部队从校场到前沿破寨场，发起反击，实际攻破该处敌营，再记胜报；不可用一条破营文字代替出击和战斗。
>
> 偏寨佯攻队从偏寨返回校场报到归建。反击部队在破寨场接收敌械五件、清点记册；军粮和缴获物不是同一库存。归建和战利清点都完成后，随军书记到战报场撰报。另一支原驻营守备队受令前往瞭望塔，实际换防就位后登记守备部署。战报写完、领粮及守备收尾齐备，把原战报存入战报场档柜，标记归档后关柜结案。原伤者已在营医所收治，不因故事结束就凭空痊愈或失去位置。

## 事件、结构可用性与矛盾探针

营仓容量1500不是现粮1500；本轮实际260→200。三份领粮包各自20、都由在仓边的不同领粮吏持有，真实源端主批220→200→180→160，后批40保持。敌械源仅五件，接收改变所有权状态，清点不凭空产生物资。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E177` | 营门哨核对车队与原路引 | `E177.1` | `E177.1` → `E177.1` |
| `E178` | 记录本次入营放行 | `E178.1` | `E178.1` → `E178.1` |
| `E179` | 主队获准入营启程 | `E179.1` | `E179.1` → `E179.1` |
| `E180` | 主队实际通过营门 | `E180.1` | `E180.1` → `E180.1` |
| `E181` | 主队到营仓 | `E181.1` | `E181.1` → `E181.1` |
| `E182` | 主队在营仓停车 | `E182.1` | `E182.1` → `E182.1` |
| `E183` | 营仓吏开始接粮 | `E183.1` → `E183.2` | `E183.1` → `E183.2` |
| `E184` | 主批卸入营仓 | `E184.1` | `E184.1` → `E184.1` |
| `E185` | 后批卸入营仓 | `E185.1` | `E185.1` → `E185.1` |
| `E186` | 营仓吏点验二百六十石 | `E186.1` | `E186.1` → `E186.1` |
| `E187` | 交割造册 | `E187.1` | `E187.1` → `E187.1` |
| `E188` | 正式完成营仓交割 | `E188.1` | `E188.1` → `E188.1` |
| `E189` | 护卫把两名投降者交营中看守 | `E189.1` → `E189.2` | `E189.1` → `E189.2` |
| `E190` | 营仓为第一营提出二十石 | `E190.1` → `E190.2` | `E190.1` → `E190.2` |
| `E191` | 护送队完成反击集结 | `E191.1` | `E191.1` → `E191.1` |
| `E192` | 营仓为第二营提出二十石 | `E192.1` → `E192.2` | `E192.1` → `E192.2` |
| `E193` | 营仓为第三营提出二十石 | `E193.1` → `E193.2` | `E193.1` → `E193.2` |
| `E194` | 标明主批已部分发放 | `E194.1` → `E194.2` | `E194.1` → `E194.2` |
| `E195` | 护送队前往破寨场 | `E195.1` | `E195.1` → `E195.1` |
| `E196` | 护送队开始反击敌营 | `E196.1` → `E196.2` | `E196.1` → `E196.2` |
| `E197` | 敌前沿营被攻破 | `E197.1` | `E197.1` → `E197.1` |
| `E198` | 记录破营胜报 | `E198.1` | `E198.1` → `E198.1` |
| `E199` | 偏寨佯攻队回校场 | `E199.1` | `E199.1` → `E199.1` |
| `E200` | 佯攻队报到归建 | `E200.1` | `E200.1` → `E200.1` |
| `E201` | 登记佯攻归建 | `E201.1` | `E201.1` → `E201.1` |
| `E202` | 接收破寨场敌械五件 | `E202.1` | `E202.1` → `E202.1` |
| `E203` | 护卫现场清点敌械 | `E203.1` | `E203.1` → `E203.1` |
| `E204` | 战利造册 | `E204.1` | `E204.1` → `E204.1` |
| `E205` | 书记到战报场 | `E205.1` | `E205.1` → `E205.1` |
| `E206` | 书记撰写完整战报 | `E206.1` | `E206.1` → `E206.1` |
| `E207` | 原驻守备队赴瞭望塔 | `E207.1` | `E207.1` → `E207.1` |
| `E208` | 守备队在塔位完成换防 | `E208.1` | `E208.1` → `E208.1` |
| `E209` | 登记实际守备部署 | `E209.1` | `E209.1` → `E209.1` |
| `E210` | 书记把原战报存入档柜 | `E210.1` | `E210.1` → `E210.1` |
| `E211` | 标记同一战报已归档 | `E211.1` | `E211.1` → `E211.1` |
| `E212` | 关档柜结案 | `E212.1` | `E212.1` → `E212.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| E177.1 | instant | 营门哨核对车队与原路引 | gate_clearance.phase 从 unchecked 改为 cleared | CA200：E170.1 + E169.1 | 车在营外，验引不自动等于对号放行 | A156 + A009 + A135 + A136 + A005 + A123 + A018 + A006 |
| E178.1 | instant | 记录本次入营放行 | gate_clearance.content 记正确车队番号和已验路引 | CA201：E177.1 | 先真实查验后记录 | A003 + A009 + A135 + A136 + A005 |
| E179.1 | instant | 主队获准入营启程 | grain_convoy.phase 从 halted 改为 marching | CA202：E178.1 | 真放行后入营 | A062 + A006 + A018 |
| E180.1 | instant | 主队实际通过营门 | grain_convoy 到 front_gate，粮车和军粮随行 | CA203：E179.1 | 可测的首次入营 | A001 + A006 + A018 |
| E181.1 | instant | 主队到营仓 | grain_convoy 实际到 front_granary | CA204：E180.1 | 交割前真实到场 | A001 + A006 + A018 |
| E182.1 | instant | 主队在营仓停车 | grain_convoy.phase 从 marching 改为 halted | CA205：E181.1 | 停车后接卸 | A063 + A006 + A018 |
| E183.1 | start | 营仓吏开始接粮 | front_granary_stock.phase 从 empty 改为 unloading | CA206：E182.1 | 车到现场才卸粮 | A083 + A008 + A137 + A138 + A005 |
| E184.1 | instant | 主批卸入营仓 | army_grain holder 从 main_wagons 改为 front_granary_stock，quantity220保持 | CA207：E183.1 | 独立交接主批实物 | A002 + A007 + A008 + A026 + A137 + A138 + A005 |
| E185.1 | instant | 后批卸入营仓 | reserve_grain holder 从 reserve_wagons 改为 front_granary_stock，quantity40保持 | CA208：E183.1 | 独立交接后批实物 | A002 + A007 + A008 + A027 + A137 + A138 + A005 |
| E183.2 | end | 营仓接卸完成 | front_granary_stock.phase 从 unloading 改为 stored，实有260石 | CA209：E184.1 + E185.1 | 全部到仓后结束 | A084 + A008 + A137 + A138 + A005 |
| E186.1 | instant | 营仓吏点验二百六十石 | front_granary_stock.checked 从0改为260 | CA210：E183.2 | 实点结果不复制粮 | A065 + A008 + A137 + A138 + A005 |
| E187.1 | instant | 交割造册 | handover_book 记主220、后40实际入仓，合计260 | CA211：E186.1 | 完成点验后造册 | A003 + A009 + A139 + A138 + A005 |
| E188.1 | instant | 正式完成营仓交割 | front_granary_stock.phase 从 stored 改为 handed_over | CA212：E187.1 | 实物、点验、册面俱备后才可领用 | A157 + A008 + A137 + A138 + A005 |
| E189.1 | instant | 护卫把两名投降者交营中看守 | captives holder 从护送队转给同地 captive_guard，保持captive=true和两人身份 | CA213：E188.1 | 不带投降者上反击战场 | A002 + A005 + A024 + A096 + A155 |
| E189.2 | instant | 护送队到校场 | escort_teams 离车到 muster_field，投降者留营由看守监管 | CA214：E189.1 | 集结前真实到场 | A001 + A005 + A024 |
| E190.1 | instant | 营仓为第一营提出二十石 | army_grain.quantity220→200，20石待交第一营，后批40不动 | CA215：E188.1 | 首笔合法出仓，单写源端 | A004 + A007 + A026 + A138 + A005 |
| E190.2 | instant | 第一营粮包接收二十石 | ration_a.quantity0→20，结清第一笔源扣，不再减主批 | CA216：E190.1 | 同地收取独立入端 | A004 + A008 + A140 + A141 + A138 + A005 |
| E191.1 | instant | 护送队完成反击集结 | escort_teams.phase 从 holding 改为 assembled，确在校场 | CA217：E189.2 | 与第一营实际接收同刻，地点/对象均独立 | A158 + A005 + A024 |
| E192.1 | instant | 营仓为第二营提出二十石 | army_grain.quantity200→180，20石待交第二营 | CA218：E190.2 | 前笔结清后提第二笔 | A004 + A007 + A026 + A138 + A005 |
| E192.2 | instant | 第二营粮包接收二十石 | ration_b.quantity0→20，结清第二笔 | CA219：E192.1 | 同地独立收取 | A004 + A008 + A142 + A143 + A138 + A005 |
| E193.1 | instant | 营仓为第三营提出二十石 | army_grain.quantity180→160，20石待交第三营 | CA220：E192.2 | 后批40全程不动 | A004 + A007 + A026 + A138 + A005 |
| E193.2 | instant | 第三营粮包接收二十石 | ration_c.quantity0→20，结清第三笔 | CA221：E193.1 | 最后一笔独立收取 | A004 + A008 + A144 + A145 + A138 + A005 |
| E194.1 | instant | 标明主批已部分发放 | army_grain.phase 从 unissued 改为 partly_issued，quantity160保持 | CA222：E193.2 | 发放状态也必须符合真实实领 | A166 + A007 + A026 + A138 + A005 |
| E194.2 | instant | 登记三营实领和营仓余粮 | ration_ledger 记三营各20共60，主批160加后批40合余200 | CA223：E194.1 | 真实出入和状态变化后记录 | A003 + A009 + A146 + A138 + A005 |
| E195.1 | instant | 护送队前往破寨场 | escort_teams 从校场沿出击道路到 breach_zhai | CA224：E191.1 | 出击实际移动 | A001 + A005 + A024 |
| E196.1 | start | 护送队开始反击敌营 | escort_teams.phase 从 assembled 改为 attacking | CA225：E195.1 | 战斗开始前在战场 | A159 + A005 + A024 + A147 + A010 |
| E197.1 | instant | 敌前沿营被攻破 | breach_field.phase 从 enemy_held 改为 captured | CA226：E196.1 | 真实目标状态改变 | A160 + A010 + A147 + A024 + A005 |
| E196.2 | end | 反击任务完成 | escort_teams.phase 从 attacking 改为 victorious | CA227：E197.1 | 攻破后收尾 | A161 + A005 + A024 |
| E198.1 | instant | 记录破营胜报 | victory_book 记本次前沿敌营被攻破，不声称攻入 main_zhai | CA228：E196.2 | 战斗后记录 | A003 + A009 + A148 + A024 + A005 |
| E199.1 | instant | 偏寨佯攻队回校场 | feint_team 从 side_zhai 实际回 muster_field | CA229：E196.2 + E149.1 | 破营及牵制完成后归建 | A001 + A005 + A118 |
| E200.1 | instant | 佯攻队报到归建 | feint_team.phase 从 holding 改为 returned | CA230：E199.1 | 真回校场后报到 | A162 + A005 + A118 |
| E201.1 | instant | 登记佯攻归建 | feint_action_book 追加真实回到校场 | CA231：E200.1 | 不以文字代替返回 | A003 + A009 + A118 + A119 |
| E202.1 | instant | 接收破寨场敌械五件 | spoils_stock.phase 从 enemy_owned 改为 captured，quantity5保持 | CA232：E196.2 | 真实缴获有限源，非造物 | A163 + A008 + A149 + A024 + A005 |
| E203.1 | instant | 护卫现场清点敌械 | spoils_stock.checked 从0改为5 | CA233：E202.1 | 接收后实点 | A065 + A008 + A149 + A024 + A005 |
| E204.1 | instant | 战利造册 | spoils_book 记录现场五件缴获敌械，保留其身份和位置 | CA234：E203.1 | 实点后造册 | A003 + A009 + A150 + A024 + A005 |
| E205.1 | instant | 书记到战报场 | scribe 离开营仓主队，携原战报纸到 report_yard | CA235：E201.1 + E204.1 | 归建和清点齐备后赴撰报点 | A001 + A005 + A045 + A009 + A151 |
| E206.1 | instant | 书记撰写完整战报 | war_draft.content 记真实运输、损失、交割、反击、归建和缴获 | CA236：E205.1 + E194.2 + E176.1 | 现场写报且全案事实已备 | A003 + A009 + A151 + A045 + A005 |
| E207.1 | instant | 原驻守备队赴瞭望塔 | garrison_team 从 muster_field 实际到 watch_tower_f | CA237：E188.1 | 补给到位后调整守备 | A001 + A005 + A152 |
| E208.1 | instant | 守备队在塔位完成换防 | garrison_team.phase 从 waiting 改为 posted | CA238：E207.1 | 先到塔再就位 | A058 + A005 + A152 |
| E209.1 | instant | 登记实际守备部署 | guard_plan 记录守备队已在瞭望塔 | CA239：E208.1 | 实际调整后落册 | A003 + A009 + A153 + A152 + A005 |
| E210.1 | instant | 书记把原战报存入档柜 | war_draft holder 从 scribe 转为同地 archive_box | CA240：E206.1 + E209.1 | 撰报和守备收尾齐备后归档 | A002 + A009 + A151 + A154 + A045 + A005 |
| E211.1 | instant | 标记同一战报已归档 | war_draft.phase 从 blank 改为 archived，正文保留 | CA241：E210.1 | 文件确在档柜后才标记 | A164 + A009 + A151 + A045 + A005 |
| E212.1 | instant | 关档柜结案 | archive_box.phase 从 open 改为 closed，原战报仍在其中 | CA242：E211.1 + E194.2 + E201.1 + E204.1 + E209.1 | 全部收尾齐备，故事结束 | A165 + A009 + A154 + A045 + A005 |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A135` | item | 营门哨 gate_sentry，初在营外 gate_pick，负责对号，不远处放行 | `E177.1`、`E178.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A136` | item | 本次入营许可 gate_clearance，初由书记持有，phase unchecked、content空白 | `E177.1`、`E178.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A137` | item | 营仓 front_granary_stock，初在 front_granary，quantity0、checked0、容量1500石、phase empty | `E183.1`、`E184.1`、`E185.1`、`E183.2`、`E186.1`、`E188.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A138` | item | 营仓吏 front_clerk，初在 front_granary | `E183.1`、`E184.1`、`E185.1`、`E183.2`、`E186.1`、`E187.1`、`E188.1`、`E190.1`、`E190.2`、`E192.1`、`E192.2`、`E193.1`、`E193.2`、`E194.1`、`E194.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A139` | item | 交割册 handover_book，初由营仓吏持有、空白 | `E187.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A140` | item | 第一营领粮吏 receiver_a，初在营仓，携第一粮包 | `E190.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A141` | item | 第一粮包 ration_a，初由 receiver_a 携带，quantity0、容量20石 | `E190.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A142` | item | 第二营领粮吏 receiver_b，初在营仓，携第二粮包 | `E192.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A143` | item | 第二粮包 ration_b，初由 receiver_b 携带，quantity0、容量20石 | `E192.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A144` | item | 第三营领粮吏 receiver_c，初在营仓，携第三粮包 | `E193.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A145` | item | 第三粮包 ration_c，初由 receiver_c 携带，quantity0、容量20石 | `E193.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A146` | item | 领用账 ration_ledger，初由营仓吏持有、空白 | `E194.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A147` | item | 前沿敌营 breach_field，初在 breach_zhai，phase enemy_held；不同于远景主寨 | `E196.1`、`E197.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A148` | item | 胜报册 victory_book，初由護卫持有、空白 | `E198.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A149` | item | 敌械源 spoils_stock，初在 breach_zhai，quantity5件、checked0、容量5、phase enemy_owned | `E202.1`、`E203.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A150` | item | 战利册 spoils_book，初由护卫持有、空白 | `E204.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A151` | item | 原战报文稿 war_draft，初由书记持有，正文空白、phase blank | `E205.1`、`E206.1`、`E210.1`、`E211.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A152` | item | 原驻营守备队 garrison_team，初在 muster_field，phase waiting | `E207.1`、`E208.1`、`E209.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A153` | item | 守备册 guard_plan，初由守备队持有、空白 | `E209.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A154` | item | 战报档柜 archive_box，初在 report_yard，phase open，空柜 | `E210.1`、`E212.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A155` | item | 营中看守 captive_guard，初在 front_granary，负责接管两名投降者；不是新增投降者 | `E189.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A156` | logic | 对号准入，只写 gate_clearance.phase=cleared，不移动任何车或改路引身份 | `E177.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A157` | logic | 交割手续完成，只写营仓 phase=handed_over | `E188.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A158` | logic | 反击集结完成，只写护卫 phase=assembled | `E191.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A159` | logic | 开始前沿反击，只写护卫 phase=attacking，不同时写敌营状态 | `E196.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A160` | logic | 实际攻破前沿敌营，只写 breach_field.phase=captured | `E197.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A161` | logic | 反击完成，只写护卫 phase=victorious | `E196.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A162` | logic | 佯攻队报到归建，只写该队 phase=returned，不代替返回移动 | `E200.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A163` | logic | 接收有限敌械，只写 spoils_stock.phase=captured，不凭空增量 | `E202.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A164` | logic | 标记原战报已归档，只写 war_draft.phase=archived，不搬文件或清空正文 | `E211.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A165` | logic | 结案关柜，只写 archive_box.phase=closed，不吞掉档案或改伤者状态 | `E212.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A166` | logic | 主批发放后标记 partly_issued，只写 army_grain.phase，不再次扣粮 | `E194.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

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
| `P012` | forbidden_state | 任一领粮事件发生后按已经完成的笔数检查，并在结案时核对最终量 | 已完成笔数每笔不是主批减少20、对应粮包增加20，或尚未发生的后续领粮被提前写成已收；允许源扣后目标未入的同量在途结转，不误判合法先后两事件。后批40不得扣减；checked260只是交割检查历史。结案时所有结转必须归零，营仓主批160+后批40=200，三营共60，加沉损40回到原运输300；主批应partly_issued，不许结案仍伪称未发放 | round_start → round_end |

## 事件时序图

```mermaid
flowchart LR
  N_E149_1["E149.1<br/>既有事件"]
  N_E169_1["E169.1<br/>既有事件"]
  N_E170_1["E170.1<br/>既有事件"]
  N_E176_1["E176.1<br/>既有事件"]
  N_E177_1["E177.1<br/>营门哨核对车队与原路引"]
  N_E178_1["E178.1<br/>记录本次入营放行"]
  N_E179_1["E179.1<br/>主队获准入营启程"]
  N_E180_1["E180.1<br/>主队实际通过营门"]
  N_E181_1["E181.1<br/>主队到营仓"]
  N_E182_1["E182.1<br/>主队在营仓停车"]
  N_E183_1["E183.1<br/>营仓吏开始接粮"]
  N_E183_2["E183.2<br/>营仓接卸完成"]
  N_E184_1["E184.1<br/>主批卸入营仓"]
  N_E185_1["E185.1<br/>后批卸入营仓"]
  N_E186_1["E186.1<br/>营仓吏点验二百六十石"]
  N_E187_1["E187.1<br/>交割造册"]
  N_E188_1["E188.1<br/>正式完成营仓交割"]
  N_E189_1["E189.1<br/>护卫把两名投降者交营中看守"]
  N_E189_2["E189.2<br/>护送队到校场"]
  N_E190_1["E190.1<br/>营仓为第一营提出二十石"]
  N_E190_2["E190.2<br/>第一营粮包接收二十石"]
  N_E191_1["E191.1<br/>护送队完成反击集结"]
  N_E192_1["E192.1<br/>营仓为第二营提出二十石"]
  N_E192_2["E192.2<br/>第二营粮包接收二十石"]
  N_E193_1["E193.1<br/>营仓为第三营提出二十石"]
  N_E193_2["E193.2<br/>第三营粮包接收二十石"]
  N_E194_1["E194.1<br/>标明主批已部分发放"]
  N_E194_2["E194.2<br/>登记三营实领和营仓余粮"]
  N_E195_1["E195.1<br/>护送队前往破寨场"]
  N_E196_1["E196.1<br/>护送队开始反击敌营"]
  N_E196_2["E196.2<br/>反击任务完成"]
  N_E197_1["E197.1<br/>敌前沿营被攻破"]
  N_E198_1["E198.1<br/>记录破营胜报"]
  N_E199_1["E199.1<br/>偏寨佯攻队回校场"]
  N_E200_1["E200.1<br/>佯攻队报到归建"]
  N_E201_1["E201.1<br/>登记佯攻归建"]
  N_E202_1["E202.1<br/>接收破寨场敌械五件"]
  N_E203_1["E203.1<br/>护卫现场清点敌械"]
  N_E204_1["E204.1<br/>战利造册"]
  N_E205_1["E205.1<br/>书记到战报场"]
  N_E206_1["E206.1<br/>书记撰写完整战报"]
  N_E207_1["E207.1<br/>原驻守备队赴瞭望塔"]
  N_E208_1["E208.1<br/>守备队在塔位完成换防"]
  N_E209_1["E209.1<br/>登记实际守备部署"]
  N_E210_1["E210.1<br/>书记把原战报存入档柜"]
  N_E211_1["E211.1<br/>标记同一战报已归档"]
  N_E212_1["E212.1<br/>关档柜结案"]
  N_E149_1 --> N_E199_1
  N_E169_1 --> N_E177_1
  N_E170_1 --> N_E177_1
  N_E176_1 --> N_E206_1
  N_E177_1 --> N_E178_1
  N_E178_1 --> N_E179_1
  N_E179_1 --> N_E180_1
  N_E180_1 --> N_E181_1
  N_E181_1 --> N_E182_1
  N_E182_1 --> N_E183_1
  N_E183_1 --> N_E183_2
  N_E183_1 --> N_E184_1
  N_E183_1 --> N_E185_1
  N_E183_2 --> N_E186_1
  N_E184_1 --> N_E183_2
  N_E185_1 --> N_E183_2
  N_E186_1 --> N_E187_1
  N_E187_1 --> N_E188_1
  N_E188_1 --> N_E189_1
  N_E188_1 --> N_E190_1
  N_E188_1 --> N_E207_1
  N_E189_1 --> N_E189_2
  N_E189_2 --> N_E191_1
  N_E190_1 --> N_E190_2
  N_E190_2 --> N_E192_1
  N_E191_1 --> N_E195_1
  N_E192_1 --> N_E192_2
  N_E192_2 --> N_E193_1
  N_E193_1 --> N_E193_2
  N_E193_2 --> N_E194_1
  N_E194_1 --> N_E194_2
  N_E194_2 --> N_E206_1
  N_E194_2 --> N_E212_1
  N_E195_1 --> N_E196_1
  N_E196_1 --> N_E196_2
  N_E196_1 --> N_E197_1
  N_E196_2 --> N_E198_1
  N_E196_2 --> N_E199_1
  N_E196_2 --> N_E202_1
  N_E197_1 --> N_E196_2
  N_E199_1 --> N_E200_1
  N_E200_1 --> N_E201_1
  N_E201_1 --> N_E205_1
  N_E201_1 --> N_E212_1
  N_E202_1 --> N_E203_1
  N_E203_1 --> N_E204_1
  N_E204_1 --> N_E205_1
  N_E204_1 --> N_E212_1
  N_E205_1 --> N_E206_1
  N_E206_1 --> N_E210_1
  N_E207_1 --> N_E208_1
  N_E208_1 --> N_E209_1
  N_E209_1 --> N_E210_1
  N_E209_1 --> N_E212_1
  N_E210_1 --> N_E211_1
  N_E211_1 --> N_E212_1
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| CC007 | starts_together | E190.2 | E190.2 | E191.1 | E191.1 |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | asset_path |
| --- | --- | --- | --- |
| `A135` | gate_sentry | 营外对号哨 | Assets/objects/Li/guard.json |
| `A136` | gate_clearance | 本次入营许可 | Assets/objects/Li/document.json |
| `A137` | front_granary_stock | 前线营仓 | Assets/objects/Li/crate.json |
| `A138` | front_clerk | 营仓吏 | Assets/objects/Li/artisan.json |
| `A139` | handover_book | 营仓交割册 | Assets/objects/Li/document.json |
| `A140` | receiver_a | 第一营领粮吏 | Assets/objects/Li/artisan.json |
| `A141` | ration_a | 第一营实领粮包 | Assets/objects/Li/supply_sack.json |
| `A142` | receiver_b | 第二营领粮吏 | Assets/objects/Li/artisan.json |
| `A143` | ration_b | 第二营实领粮包 | Assets/objects/Li/supply_sack.json |
| `A144` | receiver_c | 第三营领粮吏 | Assets/objects/Li/artisan.json |
| `A145` | ration_c | 第三营实领粮包 | Assets/objects/Li/supply_sack.json |
| `A146` | ration_ledger | 三营领用账 | Assets/objects/Li/document.json |
| `A147` | breach_field | 前沿敌营 | Assets/objects/Li/marker.json |
| `A148` | victory_book | 破营胜报册 | Assets/objects/Li/document.json |
| `A149` | spoils_stock | 五件敌械有限源 | Assets/objects/Li/marker.json |
| `A150` | spoils_book | 战利清点册 | Assets/objects/Li/document.json |
| `A151` | war_draft | 同一原战报文稿 | Assets/objects/Li/document.json |
| `A152` | garrison_team | 原驻营守备队 | Assets/objects/Li/guard.json |
| `A153` | guard_plan | 守备部署册 | Assets/objects/Li/document.json |
| `A154` | archive_box | 战报档柜 | Assets/objects/Li/chest.json |
| `A155` | captive_guard | 营内俘虏看守 | Assets/objects/Li/guard.json |
