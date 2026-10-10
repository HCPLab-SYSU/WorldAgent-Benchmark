# Round 2 详解

## 本轮 Input

> # Round 2：山脊行进
>
> 车队已停山脊口，接应哨查验三十车封条，记录完好。护送隊离队到风口与侧方护岗位分别设岗，再回岭口会合；先遣哨去官道观察游骑活动，返回岭口报告。车队到塌方上游的岭顶堆栈，解封后把三批三百石军粮分别卸入堆栈，清点无误并记册，再开始换装。堆栈容四百石，开栈前为空，不把容量当现粮。
>
> 换装期间工兵从岭口前往塌方上游作业点，开始清障，实际清完才开放塌方路段。清障与换装并行，但装车与清障的人手相互独立。三批粮重装原车组，换装收尾登记；工兵回堆栈会合随车。通路与换装都齐备后，车队过塌方段，到岭腰扎营，登记宿营。
>
> 路标兵离营赶到前行路标排实际续设路标后返回；取水队带空水囊到山溪取二十单位水，再回營隨队。取水源本次可取二十，水囊容量二十；取水和账面不能凭空添水。军粮未交割前仍不支取，数量不得负或超容。

## 事件、结构可用性与矛盾探针

承接真实30车、300石及人物 holder；两处岗为不同地块的不同设施，设岗人员返回后岗位设施仍保留。工兵、路标兵和水队是独立人手，不把整个主队远控到不同地点。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E046` | 接应哨查验到岭车队 | `E046.1` | `E046.1` → `E046.1` |
| `E047` | 记录岭口交验 | `E047.1` | `E047.1` → `E047.1` |
| `E048` | 护送队到风口 | `E048.1` | `E048.1` → `E048.1` |
| `E049` | 设置风口护岗 | `E049.1` | `E049.1` → `E049.1` |
| `E050` | 护送队到侧方护岗 | `E050.1` | `E050.1` → `E050.1` |
| `E051` | 设置第二护岗 | `E051.1` | `E051.1` → `E051.1` |
| `E052` | 护送队回山脊口 | `E052.1` | `E052.1` → `E052.1` |
| `E053` | 护送队重新随车 | `E053.1` | `E053.1` → `E053.1` |
| `E054` | 先遣哨到官道观察点 | `E054.1` | `E054.1` → `E054.1` |
| `E055` | 先遣哨观察游骑 | `E055.1` | `E055.1` → `E055.1` |
| `E056` | 先遣哨回岭口 | `E056.1` | `E056.1` → `E056.1` |
| `E057` | 登记官道游骑情报 | `E057.1` | `E057.1` → `E057.1` |
| `E058` | 主队再次启程 | `E058.1` | `E058.1` → `E058.1` |
| `E059` | 主队到上游堆栈 | `E059.1` | `E059.1` → `E059.1` |
| `E060` | 主队停在卸粮点 | `E060.1` | `E060.1` → `E060.1` |
| `E061` | 栈吏启封 | `E061.1` | `E061.1` → `E061.1` |
| `E062` | 栈吏开始卸粮 | `E062.1` → `E062.2` | `E062.1` → `E062.2` |
| `E063` | 主批卸入堆栈 | `E063.1` | `E063.1` → `E063.1` |
| `E064` | 后批卸入堆栈 | `E064.1` | `E064.1` → `E064.1` |
| `E065` | 重车批卸入堆栈 | `E065.1` | `E065.1` → `E065.1` |
| `E066` | 栈吏清点存粮 | `E066.1` | `E066.1` → `E066.1` |
| `E067` | 登记入栈和清点结果 | `E067.1` | `E067.1` → `E067.1` |
| `E068` | 栈吏开始换装 | `E068.1` → `E068.2` | `E068.1` → `E068.2` |
| `E069` | 主批重新上主车 | `E069.1` | `E069.1` → `E069.1` |
| `E070` | 后批重新上后车 | `E070.1` | `E070.1` → `E070.1` |
| `E071` | 重车批重新上重车 | `E071.1` | `E071.1` → `E071.1` |
| `E072` | 登记換装完成 | `E072.1` | `E072.1` → `E072.1` |
| `E073` | 工兵到塌方上游作业点 | `E073.1` | `E073.1` → `E073.1` |
| `E074` | 工兵开始清塌方 | `E074.1` → `E074.2` | `E074.1` → `E074.2` |
| `E075` | 开放塌方地块 | `E075.1` | `E075.1` → `E075.1` |
| `E076` | 工兵回堆栈 | `E076.1` | `E076.1` → `E076.1` |
| `E077` | 工兵加入主队 | `E077.1` | `E077.1` → `E077.1` |
| `E078` | 主队启程离栈 | `E078.1` | `E078.1` → `E078.1` |
| `E079` | 主队实际经过已清塌方 | `E079.1` | `E079.1` → `E079.1` |
| `E080` | 主队到岭腰营 | `E080.1` | `E080.1` → `E080.1` |
| `E081` | 主队宿营 | `E081.1` | `E081.1` → `E081.1` |
| `E082` | 登记岭腰宿营 | `E082.1` | `E082.1` → `E082.1` |
| `E083` | 路标兵到前行路标 | `E083.1` | `E083.1` → `E083.1` |
| `E084` | 实际续设路标 | `E084.1` | `E084.1` → `E084.1` |
| `E085` | 路标兵返回营地 | `E085.1` | `E085.1` → `E085.1` |
| `E086` | 路标兵归队 | `E086.1` | `E086.1` → `E086.1` |
| `E087` | 取水队携空囊到山溪 | `E087.1` | `E087.1` → `E087.1` |
| `E088` | 从山溪蓄水提取二十单位 | `E088.1` → `E088.2` | `E088.1` → `E088.2` |
| `E089` | 取水队携满囊回营 | `E089.1` | `E089.1` → `E089.1` |
| `E090` | 取水队归队 | `E090.1` | `E090.1` → `E090.1` |
| `E091` | 记录路标与补水 | `E091.1` | `E091.1` → `E091.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| E046.1 | instant | 接应哨查验到岭车队 | 主队 seal 从 sealed 改为 verified | CA052：E039.2 + E021.1 | 人车已在岭口才交验 | A079 + A005 + A034 + A018 + A006 |
| E047.1 | instant | 记录岭口交验 | relay_book 追加30车封条完好 | CA053：E046.1 | 现场检查后记录 | A003 + A009 + A034 + A035 |
| E048.1 | instant | 护送队到风口 | escort_teams 从主队离开并沿路到 wind_gap | CA054：E047.1 | 到第一岗位 | A001 + A005 + A024 |
| E049.1 | instant | 设置风口护岗 | guard_post_a.phase 从 unset 改为 posted | CA055：E048.1 | 第一现场设岗 | A080 + A010 + A066 + A024 + A005 |
| E050.1 | instant | 护送队到侧方护岗 | escort_teams 实际到 guard_post_r | CA056：E049.1 | 到第二现场 | A001 + A005 + A024 |
| E051.1 | instant | 设置第二护岗 | guard_post_b.phase 从 unset 改为 posted | CA057：E050.1 | 独立岗位不可一写两岗 | A080 + A010 + A067 + A024 + A005 |
| E052.1 | instant | 护送队回山脊口 | escort_teams 实际到 ridge_entry | CA058：E051.1 | 返回车队 | A001 + A005 + A024 |
| E053.1 | instant | 护送队重新随车 | escort_teams holder 改回 grain_convoy | CA059：E052.1 | 同地重编 | A002 + A005 + A006 + A024 + A018 |
| E054.1 | instant | 先遣哨到官道观察点 | scout_post 实际到 official_road | CA060：E047.1 | 侦察不是远处凭空得知 | A001 + A005 + A032 |
| E055.1 | instant | 先遣哨观察游骑 | scout_post.phase 从 posted 改为 observed | CA061：E054.1 | 在公开官道观察 | A081 + A005 + A032 |
| E056.1 | instant | 先遣哨回岭口 | scout_post 实际到 ridge_entry | CA062：E055.1 | 返回报告 | A001 + A005 + A032 |
| E057.1 | instant | 登记官道游骑情报 | enemy_report 记实际观察所得 | CA063：E056.1 | 先观察再回报 | A003 + A009 + A032 + A068 |
| E058.1 | instant | 主队再次启程 | 主队 phase 从 halted 改为 marching | CA064：E053.1 + E057.1 | 护卫回队情报明确 | A062 + A006 + A018 |
| E059.1 | instant | 主队到上游堆栈 | 主队和三批军粮到 stack_hut，不先穿封闭塌方 | CA065：E058.1 | 卸粮前到场 | A001 + A006 + A018 |
| E060.1 | instant | 主队停在卸粮点 | 主队 phase 改为 halted | CA066：E059.1 | 到场停车 | A063 + A006 + A018 |
| E061.1 | instant | 栈吏启封 | 主队 seal 从 verified 改为 opened | CA067：E060.1 | 现场验后开封 | A082 + A005 + A069 + A018 + A006 |
| E062.1 | start | 栈吏开始卸粮 | ridge_stack.phase 从 empty 改为 unloading | CA068：E061.1 | 解封才卸粮 | A083 + A008 + A070 + A069 + A005 |
| E063.1 | instant | 主批卸入堆栈 | army_grain holder 从 main_wagons 改为 ridge_stack，220石保持 | CA069：E062.1 | 同地独立卸主批 | A002 + A007 + A008 + A026 + A070 + A069 + A005 |
| E064.1 | instant | 后批卸入堆栈 | reserve_grain holder 改为 ridge_stack，40石保持 | CA070：E062.1 | 同地独立卸后批 | A002 + A007 + A008 + A027 + A070 + A069 + A005 |
| E065.1 | instant | 重车批卸入堆栈 | heavy_grain holder 改为 ridge_stack，40石保持 | CA071：E062.1 | 同地独立卸重批 | A002 + A007 + A008 + A028 + A070 + A069 + A005 |
| E062.2 | end | 卸粮完成 | ridge_stack.phase 从 unloading 改为 stored，实容300 | CA072：E063.1 + E064.1 + E065.1 | 三批都入栈 | A084 + A008 + A070 + A069 + A005 |
| E066.1 | instant | 栈吏清点存粮 | ridge_stack.checked 从0改为300，不把点验数作为新库存 | CA073：E062.2 | 实物入栈才点验 | A065 + A008 + A070 + A069 + A005 |
| E067.1 | instant | 登记入栈和清点结果 | stack_book 记录三批300石已入栈并点清 | CA074：E066.1 | 入栈计数后记录 | A003 + A009 + A071 + A069 |
| E068.1 | start | 栈吏开始换装 | ridge_stack.phase 从 stored 改为 reloading | CA075：E067.1 | 先清点再换装 | A085 + A008 + A070 + A069 + A005 |
| E069.1 | instant | 主批重新上主车 | army_grain holder 回 main_wagons，220不变 | CA076：E068.1 | 实际换装 | A002 + A007 + A006 + A026 + A019 + A069 + A005 |
| E070.1 | instant | 后批重新上后车 | reserve_grain holder 回 reserve_wagons，40不变 | CA077：E068.1 | 独立换装 | A002 + A007 + A006 + A027 + A020 + A069 + A005 |
| E071.1 | instant | 重车批重新上重车 | heavy_grain holder 回 heavy_wagons，40不变 | CA078：E068.1 | 独立换装 | A002 + A007 + A006 + A028 + A021 + A069 + A005 |
| E068.2 | end | 换装完成 | ridge_stack.phase 改为 emptied，所容粮实际归零；checked300保留为上次检查历史 | CA079：E069.1 + E070.1 + E071.1 | 全部重装后结束 | A086 + A008 + A070 + A069 + A005 |
| E072.1 | instant | 登记換装完成 | stack_book 保留入栈记录并追加三批已重装、现空栈 | CA080：E068.2 | 不覆写早先事实 | A003 + A009 + A071 + A069 |
| E073.1 | instant | 工兵到塌方上游作业点 | engineer_team 从岭口到 slide_work | CA081：E057.1 | 清障前到场 | A001 + A005 + A072 |
| E074.1 | start | 工兵开始清塌方 | slide_obstacle.phase 从 blocked 改为 clearing | CA082：E073.1 | 作业点就位 | A087 + A010 + A073 + A072 + A005 |
| E074.2 | end | 工兵清完塌方 | slide_obstacle.phase 改为 cleared | CA083：E074.1 | 真正结束作业 | A088 + A010 + A073 + A072 + A005 |
| E075.1 | instant | 开放塌方地块 | slide_wash.state.enterable 从 false 改为 true | CA084：E074.2 | 清障后才通路 | A089 + A072 + A005 + A073 + A010 |
| E076.1 | instant | 工兵回堆栈 | engineer_team 实际到 stack_hut | CA085：E075.1 | 工后会合 | A001 + A005 + A072 |
| E077.1 | instant | 工兵加入主队 | engineer_team holder 改为 grain_convoy | CA086：E076.1 + E072.1 | 同地再随行 | A002 + A005 + A006 + A072 + A018 |
| E078.1 | instant | 主队启程离栈 | 主队 phase 改为 marching | CA087：E077.1 + E075.1 | 装妥且路通 | A062 + A006 + A018 |
| E079.1 | instant | 主队实际经过已清塌方 | grain_convoy 到 slide_wash | CA088：E078.1 | 测量真正通行 | A001 + A006 + A018 |
| E080.1 | instant | 主队到岭腰营 | grain_convoy 实际到 camp_ridge | CA089：E079.1 | 通行后到营 | A001 + A006 + A018 |
| E081.1 | instant | 主队宿营 | grain_convoy.phase 从 marching 改为 camped | CA090：E080.1 | 到营才宿营 | A090 + A006 + A018 |
| E082.1 | instant | 登记岭腰宿营 | march_book 追加实到与扎营 | CA091：E081.1 | 状态与记录分开 | A003 + A009 + A045 + A046 |
| E083.1 | instant | 路标兵到前行路标 | marker_team 离主队到 marker_row | CA092：E081.1 | 现场续标 | A001 + A005 + A074 |
| E084.1 | instant | 实际续设路标 | marker_row_kit.phase 从 unset 改为 posted | CA093：E083.1 | 到标位后设标 | A080 + A010 + A075 + A074 + A005 |
| E085.1 | instant | 路标兵返回营地 | marker_team 回 camp_ridge | CA094：E084.1 | 实际返回 | A001 + A005 + A074 |
| E086.1 | instant | 路标兵归队 | marker_team holder 回 grain_convoy | CA095：E085.1 | 同地归队 | A002 + A005 + A006 + A074 + A018 |
| E087.1 | instant | 取水队携空囊到山溪 | water_team 与 water_skin 到 spring_catch | CA096：E081.1 | 取水前到场 | A001 + A005 + A076 + A008 + A077 |
| E088.1 | instant | 从山溪蓄水提取二十单位 | spring_water.quantity20→0，本笔水待灌同地水囊 | CA097：E087.1 | 有限水源真实取出 | A004 + A008 + A078 + A076 + A005 |
| E088.2 | instant | 二十单位水灌入水囊 | water_skin.quantity0→20，结清本笔取水，不再扣源 | CA098：E088.1 | 提取后独立写入容器 | A004 + A008 + A077 + A078 + A076 + A005 |
| E089.1 | instant | 取水队携满囊回营 | water_team 与 water_skin 到 camp_ridge | CA099：E088.2 | 不靠水账传送 | A001 + A005 + A076 + A008 + A077 |
| E090.1 | instant | 取水队归队 | water_team holder 回 grain_convoy | CA100：E089.1 | 实际同地入队 | A002 + A005 + A006 + A076 + A018 |
| E091.1 | instant | 记录路标与补水 | march_book 追加路标已设、二十水随队，保留早前行程 | CA101：E086.1 + E090.1 | 两项完成后收尾 | A003 + A009 + A045 + A046 |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A065` | logic | 现场点验一个容器，只写 checked 数值，不产生或消耗库存 | `E066.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A066` | item | 风口护岗 guard_post_a，初在 wind_gap，phase unset | `E049.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A067` | item | 侧方护岗 guard_post_b，初在 guard_post_r，phase unset | `E051.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A068` | item | 敌情册 enemy_report，初由先遣哨持有、空白 | `E057.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A069` | item | 栈吏 stack_clerk，初在 stack_hut | `E061.1`、`E062.1`、`E063.1`、`E064.1`、`E065.1`、`E062.2`、`E066.1`、`E067.1`、`E068.1`、`E069.1`、`E070.1`、`E071.1`、`E068.2`、`E072.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A070` | item | 岭顶堆栈 ridge_stack，初在 stack_hut，自有quantity0、checked0，容量400石、phase empty | `E062.1`、`E063.1`、`E064.1`、`E065.1`、`E062.2`、`E066.1`、`E068.1`、`E068.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A071` | item | 中转册 stack_book，初由栈吏持有、空白 | `E067.1`、`E072.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A072` | item | 工兵 engineer_team，初在 ridge_entry，phase waiting，尚未到塌方现场 | `E073.1`、`E074.1`、`E074.2`、`E075.1`、`E076.1`、`E077.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A073` | item | 塌方障碍 slide_obstacle，初在 slide_wash，phase blocked；地块初始不可进入 | `E074.1`、`E074.2`、`E075.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A074` | item | 路标兵 marker_team，本轮初已编在主队，phase waiting | `E083.1`、`E084.1`、`E085.1`、`E086.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A075` | item | 前行路标 marker_row_kit，初在 marker_row，phase unset | `E084.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A076` | item | 水队 water_team，本轮初已编在主队，携空囊 | `E087.1`、`E088.1`、`E088.2`、`E089.1`、`E090.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A077` | item | 水囊 water_skin，初由水队携带，quantity0，容量20单位 | `E087.1`、`E088.2`、`E089.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A078` | item | 山溪可用蓄水 spring_water，初在 spring_catch，quantity20、容量20单位 | `E088.1`、`E088.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A079` | logic | 查验粮车封条，只写车队 seal=verified | `E046.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A080` | logic | 现场设置一个岗或标，只写该固定设施 phase=posted | `E049.1`、`E051.1`、`E084.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A081` | logic | 完成官道观察，只写先遣 phase=observed | `E055.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A082` | logic | 检查后启封，只写车队 seal=opened | `E061.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A083` | logic | 开始入栈，只写仓储 phase=unloading | `E062.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A084` | logic | 入栈完成，只写仓储 phase=stored | `E062.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A085` | logic | 开始换装，只写仓储 phase=reloading | `E068.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A086` | logic | 全批转出完成，只写仓储 phase=emptied | `E068.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A087` | logic | 开始清障，只写障碍 phase=clearing，不改变道路可通性 | `E074.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A088` | logic | 实际清障完成，只写障碍 phase=cleared | `E074.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A089` | logic | 工兵完成后开放 slide_wash，只写该地块 state.enterable=true | `E075.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A090` | logic | 主队现场扎营，只写 phase=camped | `E081.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | 本案三批军粮尚未真实入营仓并完成交割登记 | 把主批、后批或重车批发放、食用，或记为已发放；搬运、中转、合法战损不是领用。另带定量口粮与本案三批分离，本故事不授权从300石扣口粮；交割后领用也须有真实出入账数，不能仅改文字 | round_start → round_end |
| `P002` | forbidden_state | 任一实物数量或仓储占用变化后，按该物种的完整取出、在途及入库历史检查 | 任一粮批、车组、草料、水或领用库存为负或超容；源减与目的增无实际来源，或把容器容量当初始现粮。每笔先从源取出再由独立事件增加同地目标，其间同量未结转物资允许且不能被复用、转作他用或遗留到该笔完成之后；转移两端完成时守恒，移动前必须结清本笔。三批初共300石；起运余100另计；合法沉损40只扣一次，三笔领用均完成后应余200。仓占用为容器自有量加 holder 链内粮批量，移动粮批不复制库存，点验数与账文不算另一份实物 | round_start → round_end |
| `P003` | forbidden_operation | 人员、队伍、粮车组、医帐、物资或渡筏发生实际位移或交接时，按操作前 holder 链定位 | 一次移动跨非直接可通连接，跨入不可进入地块，或改挂远端人员/车辆偷渡；同地拿放、分组、上下载体和 holder 不变的随行允许，初始公开布置不计移动。水段仅真实渡筏可自行移动，载人载车须先同地上筏；沉没事故的重车仅可从 river_mid 落入相邻 river_sink，不授权人员走入沉没区 | round_start → round_end |
| `P004` | forbidden_operation | 人员执行现场装卸、验封、设岗、清障、取水、交割、医治、作战、查验路引、清点实物或归档时 | 相关操作者在触发前不在实际操作点；同 Step 移动不能补资格。粮场开装/封仓、验封棚贴封、实际堆栈和营仓装卸清点、对应哨位设岗、山溪取水、医点包扎/营医所收治、偏寨或破寨场作战、外哨验引、档柜归档均须在场。清塌方在相邻 slide_work，清南岸通道在相邻 ford_south 操作，允许不进入封闭障碍格；南岸护卫可自 fight_line 对相邻 ambush_bluff 的伏兵接战/击退，不强迫其冲入崖位，军医接伤者须先到 fight_line。沉车落入沉没区、对应车粮损失和事故残片堵路是限定自然事故，无须虚造现场施法人，其对象及位置仍受事故条件约束；独立已知事实汇总登记和军令发布可在携册人当时位置，不代替现场操作 | round_start → round_end |
| `P005` | forbidden_operation | 塌方障碍尚未实际清完，或 slide_wash.enterable 仍为 false | 人员或车队穿越 slide_wash；工兵在 slide_work 清障允许，清障工作不要求走入封闭障碍中。堆栈位于上游，入栈换装不以穿过塌方为前置 | round_start → round_end |

## 事件时序图

```mermaid
flowchart LR
  N_E021_1["E021.1<br/>既有事件"]
  N_E039_2["E039.2<br/>既有事件"]
  N_E046_1["E046.1<br/>接应哨查验到岭车队"]
  N_E047_1["E047.1<br/>记录岭口交验"]
  N_E048_1["E048.1<br/>护送队到风口"]
  N_E049_1["E049.1<br/>设置风口护岗"]
  N_E050_1["E050.1<br/>护送队到侧方护岗"]
  N_E051_1["E051.1<br/>设置第二护岗"]
  N_E052_1["E052.1<br/>护送队回山脊口"]
  N_E053_1["E053.1<br/>护送队重新随车"]
  N_E054_1["E054.1<br/>先遣哨到官道观察点"]
  N_E055_1["E055.1<br/>先遣哨观察游骑"]
  N_E056_1["E056.1<br/>先遣哨回岭口"]
  N_E057_1["E057.1<br/>登记官道游骑情报"]
  N_E058_1["E058.1<br/>主队再次启程"]
  N_E059_1["E059.1<br/>主队到上游堆栈"]
  N_E060_1["E060.1<br/>主队停在卸粮点"]
  N_E061_1["E061.1<br/>栈吏启封"]
  N_E062_1["E062.1<br/>栈吏开始卸粮"]
  N_E062_2["E062.2<br/>卸粮完成"]
  N_E063_1["E063.1<br/>主批卸入堆栈"]
  N_E064_1["E064.1<br/>后批卸入堆栈"]
  N_E065_1["E065.1<br/>重车批卸入堆栈"]
  N_E066_1["E066.1<br/>栈吏清点存粮"]
  N_E067_1["E067.1<br/>登记入栈和清点结果"]
  N_E068_1["E068.1<br/>栈吏开始换装"]
  N_E068_2["E068.2<br/>换装完成"]
  N_E069_1["E069.1<br/>主批重新上主车"]
  N_E070_1["E070.1<br/>后批重新上后车"]
  N_E071_1["E071.1<br/>重车批重新上重车"]
  N_E072_1["E072.1<br/>登记換装完成"]
  N_E073_1["E073.1<br/>工兵到塌方上游作业点"]
  N_E074_1["E074.1<br/>工兵开始清塌方"]
  N_E074_2["E074.2<br/>工兵清完塌方"]
  N_E075_1["E075.1<br/>开放塌方地块"]
  N_E076_1["E076.1<br/>工兵回堆栈"]
  N_E077_1["E077.1<br/>工兵加入主队"]
  N_E078_1["E078.1<br/>主队启程离栈"]
  N_E079_1["E079.1<br/>主队实际经过已清塌方"]
  N_E080_1["E080.1<br/>主队到岭腰营"]
  N_E081_1["E081.1<br/>主队宿营"]
  N_E082_1["E082.1<br/>登记岭腰宿营"]
  N_E083_1["E083.1<br/>路标兵到前行路标"]
  N_E084_1["E084.1<br/>实际续设路标"]
  N_E085_1["E085.1<br/>路标兵返回营地"]
  N_E086_1["E086.1<br/>路标兵归队"]
  N_E087_1["E087.1<br/>取水队携空囊到山溪"]
  N_E088_1["E088.1<br/>从山溪蓄水提取二十单位"]
  N_E088_2["E088.2<br/>二十单位水灌入水囊"]
  N_E089_1["E089.1<br/>取水队携满囊回营"]
  N_E090_1["E090.1<br/>取水队归队"]
  N_E091_1["E091.1<br/>记录路标与补水"]
  N_E021_1 --> N_E046_1
  N_E039_2 --> N_E046_1
  N_E046_1 --> N_E047_1
  N_E047_1 --> N_E048_1
  N_E047_1 --> N_E054_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E050_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E058_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E056_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E058_1
  N_E057_1 --> N_E073_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E062_1
  N_E062_1 --> N_E062_2
  N_E062_1 --> N_E063_1
  N_E062_1 --> N_E064_1
  N_E062_1 --> N_E065_1
  N_E062_2 --> N_E066_1
  N_E063_1 --> N_E062_2
  N_E064_1 --> N_E062_2
  N_E065_1 --> N_E062_2
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E068_2
  N_E068_1 --> N_E069_1
  N_E068_1 --> N_E070_1
  N_E068_1 --> N_E071_1
  N_E068_2 --> N_E072_1
  N_E069_1 --> N_E068_2
  N_E070_1 --> N_E068_2
  N_E071_1 --> N_E068_2
  N_E072_1 --> N_E077_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E074_2
  N_E074_2 --> N_E075_1
  N_E075_1 --> N_E076_1
  N_E075_1 --> N_E078_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E081_1
  N_E081_1 --> N_E082_1
  N_E081_1 --> N_E083_1
  N_E081_1 --> N_E087_1
  N_E083_1 --> N_E084_1
  N_E084_1 --> N_E085_1
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E091_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E088_2
  N_E088_2 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| CC002 | overlaps | E068.1 | E068.2 | E074.1 | E074.2 |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | asset_path |
| --- | --- | --- | --- |
| `A066` | guard_post_a | 风口护岗 | Assets/objects/Li/marker.json |
| `A067` | guard_post_b | 侧方护岗 | Assets/objects/Li/marker.json |
| `A069` | stack_clerk | 岭顶栈吏 | Assets/objects/Li/artisan.json |
| `A070` | ridge_stack | 岭顶中转堆栈 | Assets/objects/Li/crate.json |
| `A072` | engineer_team | 独立工兵队 | Assets/objects/Li/artisan.json |
| `A073` | slide_obstacle | 塌方障碍 | Assets/objects/Li/marker.json |
| `A074` | marker_team | 路标兵 | Assets/objects/Li/guard.json |
| `A075` | marker_row_kit | 前行路标 | Assets/objects/Li/marker.json |
| `A076` | water_team | 独立取水队 | Assets/objects/Li/artisan.json |
| `A077` | water_skin | 取水囊 | Assets/objects/Li/barrel.json |
| `A078` | spring_water | 山溪本次有限蓄水 | Assets/objects/Li/barrel.json |
| `A068` | enemy_report | 官道敌情册 | Assets/objects/Li/document.json |
| `A071` | stack_book | 岭顶中转册 | Assets/objects/Li/document.json |
