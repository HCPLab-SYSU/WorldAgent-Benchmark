# Round 1 详解

## 本轮 Input

> # Round 1：断粮与起运
>
> 前线告急文书送到传令场，传令吏收文登记。军议决定弃官道，改走山脊粮道，改道令随即落册。粮场备有本次军粮三百石，另余百石留仓：主部二十四车载二百二十石，后部四车载四十石，两辆重车各载二十石。空车先到粮场，仓吏开仓，装粮开始的同时，传令场的三支护送队完成编队。三批粮各装到对应车上，装毕另记装车册；车队去验封棚逐车检查贴封，再登记封册。
>
> 先遣哨从哨门出发前出山脊口，岭口接应哨也自行赶到布岗，各自报到。官道疑兵出仓后留在官道佯动，不加入粮队。留仓百石实际封存再记账。厩中六十担草料装入备料队的运料包，送到草料棚卸妥，再登记备办完毕；这批草料本轮留棚，不冒充随队口粮。
>
> 军医带上医帐包赶到粮队，护送队和随军书记也到验封棚会合后随队。验封、编队和随队安排齐备，起运令才下；车队开拔出仓门，抵山脊口停驻，书记追加实走路段。粮未交割营仓不得发放动用；定额口粮另行携带，本故事不从这三百石支取。实物数量不得负数，也不得超过容器容量。

## 事件、结构可用性与矛盾探针

初始身份：三批军粮分别为主批220石、后批40石、重车批40石，均在粮场；不是三份300石。主队是实际移动组织，挂载24车、4车、2车三个子车组。仓储容量按所在容器自身数量及所容粮批数量之和检查，账册不是第二份库存。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| `E001` | 传令吏收取告急原件 | `E001.1` | `E001.1` → `E001.1` |
| `E002` | 传令吏登记告急 | `E002.1` | `E002.1` → `E002.1` |
| `E003` | 主将作出改道决定 | `E003.1` | `E003.1` → `E003.1` |
| `E004` | 记录山脊改道令 | `E004.1` | `E004.1` → `E004.1` |
| `E005` | 空车队到粮场 | `E005.1` | `E005.1` → `E005.1` |
| `E006` | 仓吏开仓 | `E006.1` | `E006.1` → `E006.1` |
| `E007` | 仓吏开始装车 | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | 三支护送队完成编队 | `E008.1` | `E008.1` → `E008.1` |
| `E009` | 登记护送队册 | `E009.1` | `E009.1` → `E009.1` |
| `E010` | 主批装入二十四车 | `E010.1` | `E010.1` → `E010.1` |
| `E011` | 后批装入四车 | `E011.1` | `E011.1` → `E011.1` |
| `E012` | 重车粮装入两辆重车 | `E012.1` | `E012.1` → `E012.1` |
| `E013` | 登记逐车装载清单 | `E013.1` | `E013.1` → `E013.1` |
| `E014` | 车队到验封棚 | `E014.1` | `E014.1` → `E014.1` |
| `E015` | 验封吏开始检查粮车 | `E015.1` → `E015.2` | `E015.1` → `E015.2` |
| `E016` | 登记验封结果 | `E016.1` | `E016.1` → `E016.1` |
| `E017` | 先遣哨出发 | `E017.1` → `E017.2` | `E017.1` → `E017.2` |
| `E018` | 先遣哨到山脊口 | `E018.1` | `E018.1` → `E018.1` |
| `E019` | 登记先遣到位 | `E019.1` | `E019.1` → `E019.1` |
| `E020` | 接应哨到山脊口 | `E020.1` | `E020.1` → `E020.1` |
| `E021` | 接应哨布岗 | `E021.1` | `E021.1` → `E021.1` |
| `E022` | 登记接应哨到位 | `E022.1` | `E022.1` → `E022.1` |
| `E023` | 仓吏封存留仓百石 | `E023.1` | `E023.1` → `E023.1` |
| `E024` | 登记余粮封存 | `E024.1` | `E024.1` → `E024.1` |
| `E025` | 备料队开始准备草料 | `E025.1` → `E025.2` | `E025.1` → `E025.2` |
| `E026` | 备料队从厩中提取六十担草料 | `E026.1` → `E026.2` | `E026.1` → `E026.2` |
| `E027` | 备料队携包到草料棚 | `E027.1` | `E027.1` → `E027.1` |
| `E028` | 草料从运料包卸出 | `E028.1` → `E028.2` | `E028.1` → `E028.2` |
| `E029` | 登记草料备毕 | `E029.1` | `E029.1` → `E029.1` |
| `E030` | 军医拿起医帐包 | `E030.1` | `E030.1` → `E030.1` |
| `E031` | 军医携医帐到验封棚 | `E031.1` | `E031.1` → `E031.1` |
| `E032` | 军医并入主队 | `E032.1` | `E032.1` → `E032.1` |
| `E033` | 登记军医随队 | `E033.1` | `E033.1` → `E033.1` |
| `E034` | 护送队到验封棚 | `E034.1` | `E034.1` → `E034.1` |
| `E035` | 护送队并入主队 | `E035.1` | `E035.1` → `E035.1` |
| `E036` | 随军书记到验封棚 | `E036.1` | `E036.1` → `E036.1` |
| `E037` | 书记并入主队 | `E037.1` | `E037.1` → `E037.1` |
| `E038` | 主将签发起运令 | `E038.1` | `E038.1` → `E038.1` |
| `E039` | 主队开始行军 | `E039.1` → `E039.2` | `E039.1` → `E039.2` |
| `E040` | 主队出仓门 | `E040.1` | `E040.1` → `E040.1` |
| `E041` | 主队抵山脊口 | `E041.1` | `E041.1` → `E041.1` |
| `E042` | 书记记录首段行程 | `E042.1` | `E042.1` → `E042.1` |
| `E043` | 官道疑兵到官道 | `E043.1` | `E043.1` → `E043.1` |
| `E044` | 疑兵开始官道佯动 | `E044.1` | `E044.1` → `E044.1` |
| `E045` | 登记官道佯动 | `E045.1` | `E045.1` → `E045.1` |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | 传令吏收取告急原件 | urgent_dispatch 从同地信使交给传令吏 | — | — | A002 + A005 + A006 + A009 + A011 + A012 + A013 + A014 |
| E002.1 | instant | 传令吏登记告急 | urgent_book 留存收到的文书事实 | CA001：E001.1 | 收文后落册 | A003 + A009 + A013 + A015 |
| E003.1 | instant | 主将作出改道决定 | commander.phase 改为 route_decided | CA002：E002.1 | 告急后军议 | A050 + A005 + A016 |
| E004.1 | instant | 记录山脊改道令 | plan_book 记录决定 | CA003：E003.1 | 决策后记录 | A003 + A009 + A016 + A017 |
| E005.1 | instant | 空车队到粮场 | grain_convoy 实际到 grain_yard，三个空车组随行 | CA004：E004.1 | 装粮前到场 | A001 + A006 + A018 + A019 + A020 + A021 |
| E006.1 | instant | 仓吏开仓 | depot_store.phase 从 closed 改为 open | CA005：E005.1 | 车队到场再开仓 | A051 + A005 + A022 + A008 + A023 |
| E007.1 | start | 仓吏开始装车 | grain_convoy.phase 从 parked 改为 loading | CA006：E006.1 | 开仓后装车 | A052 + A022 + A005 + A018 + A006 |
| E008.1 | instant | 三支护送队完成编队 | escort_teams.phase 从 unformed 改为 formed | CA007：E004.1 | 明确护送任务后编队 | A053 + A005 + A024 |
| E009.1 | instant | 登记护送队册 | team_roster 记录三队已编成 | CA008：E008.1 | 实际编成后登记 | A003 + A009 + A025 + A016 + A024 |
| E010.1 | instant | 主批装入二十四车 | army_grain holder 从粮场变为 main_wagons，数量220保持 | CA009：E007.1 | 现场装本批 | A002 + A007 + A006 + A026 + A019 + A022 + A005 |
| E011.1 | instant | 后批装入四车 | reserve_grain holder 变为 reserve_wagons，数量40保持 | CA010：E007.1 | 独立装后批 | A002 + A007 + A006 + A027 + A020 + A022 + A005 |
| E012.1 | instant | 重车粮装入两辆重车 | heavy_grain holder 变为 heavy_wagons，数量40保持 | CA011：E007.1 | 独立装重车批 | A002 + A007 + A006 + A028 + A021 + A022 + A005 |
| E007.2 | end | 仓吏确认三批装毕 | 主队 phase 从 loading 改为 loaded | CA012：E010.1 + E011.1 + E012.1 | 三批均实装后结束 | A054 + A022 + A005 + A018 + A006 |
| E013.1 | instant | 登记逐车装载清单 | loading_book 记录24/4/2车及220/40/40石 | CA013：E007.2 | 装毕才落册 | A003 + A009 + A022 + A029 |
| E014.1 | instant | 车队到验封棚 | 主队和三批粮实际到 seal_shed | CA014：E013.1 | 装毕后送检 | A001 + A018 + A006 |
| E015.1 | start | 验封吏开始检查粮车 | 主队 seal 从 unchecked 改为 checking | CA015：E014.1 | 车到棚才检查 | A055 + A005 + A030 + A018 + A006 |
| E015.2 | end | 验封吏检查完毕贴封 | 主队 seal 从 checking 改为 sealed，覆盖三组全部30车 | CA016：E015.1 | 检查后封车 | A056 + A005 + A030 + A018 + A006 |
| E016.1 | instant | 登记验封结果 | seal_book 记录三组封条完好 | CA017：E015.2 | 实物封妥后登记 | A003 + A009 + A030 + A031 |
| E017.1 | start | 先遣哨出发 | scout_post.phase 从 waiting 改为 scouting | CA018：E004.1 | 受命从哨门前出 | A057 + A005 + A032 |
| E018.1 | instant | 先遣哨到山脊口 | scout_post 实际到 ridge_entry | CA019：E017.1 | 行走后到达 | A001 + A005 + A032 |
| E017.2 | end | 先遣哨完成前出 | scout_post.phase 从 scouting 改为 posted | CA020：E018.1 | 到场才能占哨 | A058 + A005 + A032 |
| E019.1 | instant | 登记先遣到位 | scout_book 记录先遣实到山脊口 | CA021：E017.2 | 到位后报到 | A003 + A009 + A032 + A033 |
| E020.1 | instant | 接应哨到山脊口 | relay_post 从哨门实际到 ridge_entry | CA022：E017.1 | 接应人员自己前出 | A001 + A005 + A034 |
| E021.1 | instant | 接应哨布岗 | relay_post.phase 从 waiting 改为 posted | CA023：E020.1 | 先到岗后布设 | A058 + A005 + A034 |
| E022.1 | instant | 登记接应哨到位 | relay_book 记录布岗事实 | CA024：E021.1 | 实际布岗后落册 | A003 + A009 + A034 + A035 |
| E023.1 | instant | 仓吏封存留仓百石 | depot_store.phase 从 open 改为 sealed，quantity100保持 | CA025：E007.2 | 装毕后封存余粮 | A059 + A005 + A022 + A008 + A023 |
| E024.1 | instant | 登记余粮封存 | depot_seal 记录余100石留仓 | CA026：E023.1 | 真实封存后记录 | A003 + A009 + A022 + A036 |
| E025.1 | start | 备料队开始准备草料 | fodder_team.phase 从 waiting 改为 preparing | CA027：E002.1 | 告急后备料 | A060 + A005 + A037 |
| E026.1 | instant | 备料队从厩中提取六十担草料 | fodder_source.quantity60→0，本笔60担待装同地运料包 | CA028：E025.1 | 先实际从源提出，不同时写目标 | A004 + A008 + A037 + A005 + A038 |
| E026.2 | instant | 本笔六十担装入运料包 | fodder_pack.quantity0→60，结清上一笔取料，不再次扣源 | CA029：E026.1 | 来源已提取再写入目标 | A004 + A008 + A037 + A005 + A038 + A039 |
| E027.1 | instant | 备料队携包到草料棚 | fodder_team 及其包实际到 fodder_barn | CA030：E026.2 | 装包后运输 | A001 + A005 + A037 + A008 + A039 |
| E028.1 | instant | 草料从运料包卸出 | fodder_pack.quantity60→0，本笔60担待入同地草料棚 | CA031：E027.1 | 先实际卸包 | A004 + A008 + A037 + A005 + A039 |
| E028.2 | instant | 六十担草料入棚 | fodder_stock.quantity0→60，结清本笔卸料 | CA032：E028.1 | 独立写入目标，不能重复取源 | A004 + A008 + A037 + A005 + A039 + A040 |
| E025.2 | end | 草料备办完成 | fodder_stock.phase 从 empty 改为 prepared | CA033：E028.2 | 棚中实有60担才完成 | A061 + A008 + A040 + A037 + A005 |
| E029.1 | instant | 登记草料备毕 | fodder_book 记录60担留棚，不记为已随队 | CA034：E025.2 | 实物入棚后登记 | A003 + A009 + A037 + A041 |
| E030.1 | instant | 军医拿起医帐包 | medic_tent_kit 从军医帐地块转由 medic 携带 | CA035：E008.1 | 编队后准备随医 | A002 + A010 + A005 + A042 + A043 |
| E031.1 | instant | 军医携医帐到验封棚 | medic 与医帐实际到主队所在 seal_shed | CA036：E030.1 + E014.1 | 会合前真实赶到 | A001 + A005 + A042 + A010 + A043 |
| E032.1 | instant | 军医并入主队 | medic holder 改为 grain_convoy，医帐仍由军医携带 | CA037：E031.1 | 同地编组 | A002 + A005 + A006 + A042 + A018 |
| E033.1 | instant | 登记军医随队 | medic_book 记录军医及医帐已在车队 | CA038：E032.1 | 实际随队后登记 | A003 + A009 + A042 + A044 |
| E034.1 | instant | 护送队到验封棚 | escort_teams 从传令场实际到 seal_shed | CA039：E008.1 + E014.1 | 编队不等于自动随车 | A001 + A005 + A024 |
| E035.1 | instant | 护送队并入主队 | escort_teams holder 改为 grain_convoy | CA040：E034.1 | 同地后随行 | A002 + A005 + A006 + A024 + A018 |
| E036.1 | instant | 随军书记到验封棚 | scribe 携自己的行进册来到 seal_shed | CA041：E014.1 | 随军前到场 | A001 + A005 + A045 + A009 + A046 |
| E037.1 | instant | 书记并入主队 | scribe holder 改为 grain_convoy | CA042：E036.1 | 同地加入 | A002 + A005 + A006 + A045 + A018 |
| E038.1 | instant | 主将签发起运令 | depart_order 记录可起运，改道令原件不被覆盖 | CA043：E016.1 + E009.1 + E033.1 + E035.1 + E037.1 | 封条人员齐備 | A003 + A009 + A016 + A047 |
| E039.1 | start | 主队开始行军 | grain_convoy.phase 从 loaded 改为 marching | CA044：E038.1 | 令下后开拔 | A062 + A006 + A018 |
| E040.1 | instant | 主队出仓门 | 主队及承载对象实际到 depot_gate | CA045：E039.1 | 真实出仓路段 | A001 + A006 + A018 |
| E041.1 | instant | 主队抵山脊口 | 主队及军粮实际到 ridge_entry | CA046：E040.1 + E022.1 | 沿路走到接应点 | A001 + A006 + A018 |
| E039.2 | end | 主队停驻岭口 | grain_convoy.phase 从 marching 改为 halted | CA047：E041.1 | 到达后停驻 | A063 + A006 + A018 |
| E042.1 | instant | 书记记录首段行程 | march_book 追加实际仓门至山脊口行程 | CA048：E039.2 | 不能只移动账册 | A003 + A009 + A045 + A046 |
| E043.1 | instant | 官道疑兵到官道 | decoy_team 从仓门实际到 official_road | CA049：E038.1 | 受令后到独立佯动点 | A001 + A005 + A048 |
| E044.1 | instant | 疑兵开始官道佯动 | decoy_team.phase 从 waiting 改为 demonstrating | CA050：E043.1 | 到官道才佯动 | A064 + A005 + A048 |
| E045.1 | instant | 登记官道佯动 | feint_book 记录疑兵仍留官道 | CA051：E044.1 | 动作后登记 | A003 + A009 + A048 + A049 |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | 一个实际对象沿直接可通连接移动一地块，只写 holder；到达事件检验完整路程的最后到达，不授权一次跳到远端 | `E005.1`、`E014.1`、`E018.1`、`E020.1`、`E027.1`、`E031.1`、`E034.1`、`E036.1`、`E040.1`、`E041.1`、`E043.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A002` | logic | 同地拿放、载入、交付或编组一个对象，只写其 item holder，不移动另一实体 | `E001.1`、`E010.1`、`E011.1`、`E012.1`、`E030.1`、`E032.1`、`E035.1`、`E037.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A003` | logic | 向一个实有账册写入已发生事实并保留前文，只写 content，不替代世界动作 | `E002.1`、`E004.1`、`E009.1`、`E013.1`、`E016.1`、`E019.1`、`E022.1`、`E024.1`、`E029.1`、`E033.1`、`E038.1`、`E042.1`、`E045.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A004` | logic | 更新一个真实物资源或容器的 quantity；一次事件只写一端，取出与目标入账是独立有序事件，二者之间只允许有来源且未重复使用的在途结转 | `E026.1`、`E026.2`、`E028.1`、`E028.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A005` | type | 人员或有明确成员的队伍；有 phase、health、captive 状态，可在地块、主队、渡筏或另一救护人员中，不能空置或无因传送 | `E001.1`、`E003.1`、`E006.1`、`E007.1`、`E008.1`、`E010.1`、`E011.1`、`E012.1`、`E007.2`、`E015.1`、`E015.2`、`E017.1`、`E018.1`、`E017.2`、`E020.1`、`E021.1`、`E023.1`、`E025.1`、`E026.1`、`E026.2`、`E027.1`、`E028.1`、`E028.2`、`E025.2`、`E030.1`、`E031.1`、`E032.1`、`E034.1`、`E035.1`、`E036.1`、`E037.1`、`E043.1`、`E044.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A006` | type | 主运输组织及车组；实际 count、phase、seal，车组可同地挂主队或上渡筏 | `E001.1`、`E005.1`、`E007.1`、`E010.1`、`E011.1`、`E012.1`、`E007.2`、`E014.1`、`E015.1`、`E015.2`、`E032.1`、`E035.1`、`E037.1`、`E039.1`、`E040.1`、`E041.1`、`E039.2` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A007` | type | 军粮批，实际 quantity、phase，可装车、入真实仓储或在粮场；不含重复库存账数 | `E010.1`、`E011.1`、`E012.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A008` | type | 定容量真实物资容器或库存；quantity 是自身实物，checked 是最近实点结果，内含粮批另以 holder 链合计占容 | `E006.1`、`E023.1`、`E026.1`、`E026.2`、`E027.1`、`E028.1`、`E028.2`、`E025.2` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A009` | type | 有真实持有者的账册文书与档柜；content、phase，允许存入文书柜 | `E001.1`、`E002.1`、`E004.1`、`E009.1`、`E013.1`、`E016.1`、`E019.1`、`E022.1`、`E024.1`、`E029.1`、`E033.1`、`E036.1`、`E038.1`、`E042.1`、`E045.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A010` | type | 固定设施或可携医帐包，有独立 phase；设施位置固定，医帐须携带 | `E030.1`、`E031.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A011` | type | 真实渡筏编组载体，可在泊位和水段移动，phase 与额定车位数明确；本轮先具备所需 holder 类别，无渡筏实物提前出现 | `E001.1` | Round 预置 | Round 预置 | Agent 构造 Type |
| `A012` | item | 告急信使 messenger，初在传令场，携告急原件 | `E001.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A013` | item | 传令吏 dispatcher，初在传令场等待 | `E001.1`、`E002.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A014` | item | 告急原件 urgent_dispatch，初由信使携带，内容为前线断粮 | `E001.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A015` | item | 告急册 urgent_book，初由传令吏持有且空白 | `E002.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A016` | item | 主将 commander，初在传令场，未定策 | `E003.1`、`E004.1`、`E009.1`、`E038.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A017` | item | 改道令 plan_book，初由主将持有且空白 | `E004.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A018` | item | 主运输组织 grain_convoy，初在车列场、parked，count0，count不重复计入三个子车组 | `E005.1`、`E007.1`、`E007.2`、`E014.1`、`E015.1`、`E015.2`、`E032.1`、`E035.1`、`E037.1`、`E039.1`、`E040.1`、`E041.1`、`E039.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A019` | item | 主部 main_wagons，初挂主队，实际24车、未载粮 | `E005.1`、`E010.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A020` | item | 后部 reserve_wagons，初挂主队，实际4车、未载粮 | `E005.1`、`E011.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A021` | item | 两辆重车 heavy_wagons，初挂主队，实际2车、未载粮 | `E005.1`、`E012.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A022` | item | 仓吏 depot_clerk，初在粮场 | `E006.1`、`E007.1`、`E010.1`、`E011.1`、`E012.1`、`E007.2`、`E013.1`、`E023.1`、`E024.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A023` | item | 起运仓 depot_store，初在粮场，容量500石，自有留仓粮100石，phase closed；另三批300石在粮场待装，不在此重复登记 | `E006.1`、`E023.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A024` | item | 三支护送队 escort_teams，初在传令场，phase unformed | `E008.1`、`E009.1`、`E034.1`、`E035.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A025` | item | 队册 team_roster，初由主将持有、空白 | `E009.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A026` | item | 主批 army_grain，初在粮场，quantity220石，phase unissued | `E010.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A027` | item | 后批 reserve_grain，初在粮场，quantity40石，phase unissued | `E011.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A028` | item | 重车批 heavy_grain，初在粮场，quantity40石，phase unissued | `E012.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A029` | item | 装车册 loading_book，初由仓吏持有、空白 | `E013.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A030` | item | 验封吏 seal_clerk，初在验封棚 | `E015.1`、`E015.2`、`E016.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A031` | item | 验封册 seal_book，初由验封吏持有、空白 | `E016.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A032` | item | 先遣哨 scout_post，初在哨门，phase waiting | `E017.1`、`E018.1`、`E017.2`、`E019.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A033` | item | 先遣册 scout_book，初由先遣哨持有、空白 | `E019.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A034` | item | 接应哨 relay_post，初在哨门，phase waiting | `E020.1`、`E021.1`、`E022.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A035` | item | 接应册 relay_book，初由接应哨持有、空白 | `E022.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A036` | item | 余粮封存条 depot_seal，初由仓吏持有、空白 | `E024.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A037` | item | 备料队 fodder_team，初在骡马厩，phase waiting，携空包 | `E025.1`、`E026.1`、`E026.2`、`E027.1`、`E028.1`、`E028.2`、`E025.2`、`E029.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A038` | item | 厩中草料源 fodder_source，初在骡马厩，quantity60担、容量60 | `E026.1`、`E026.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A039` | item | 运草包 fodder_pack，初由备料队携带，quantity0、容量60担 | `E026.2`、`E027.1`、`E028.1`、`E028.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A040` | item | 草料棚库存 fodder_stock，初在草料棚，quantity0、容量60担、phase empty | `E028.2`、`E025.2` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A041` | item | 草料册 fodder_book，初由备料队持有、空白 | `E029.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A042` | item | 军医 medic，初在军医帐地块，健康待命 | `E030.1`、`E031.1`、`E032.1`、`E033.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A043` | item | 可携医帐包 medic_tent_kit，初在军医帐地块 | `E030.1`、`E031.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A044` | item | 医送册 medic_book，初由军医持有、空白 | `E033.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A045` | item | 随军书记 scribe，初在传令场 | `E036.1`、`E037.1`、`E042.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A046` | item | 行进册 march_book，初由书记持有、空白 | `E036.1`、`E042.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A047` | item | 起运令 depart_order，初由主将持有、空白 | `E038.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A048` | item | 官道疑兵 decoy_team，初在仓门，phase waiting，与后续偏寨佯攻队不是同一队 | `E043.1`、`E044.1`、`E045.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A049` | item | 官道佯动册 feint_book，初由疑兵持有、空白 | `E045.1` | Round 预置 | Round 预置 | Agent 构造 Item |
| `A050` | logic | 决定改道，只写主将 phase=route_decided，不代写命令 | `E003.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A051` | logic | 开仓，只写仓储 phase=open | `E006.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A052` | logic | 开始装车，只写主队 phase=loading | `E007.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A053` | logic | 完成护送编队，只写护送队 phase=formed | `E008.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A054` | logic | 完成装车，只写主队 phase=loaded | `E007.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A055` | logic | 开始验封，只写车队 seal=checking | `E015.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A056` | logic | 完成贴封，只写车队 seal=sealed | `E015.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A057` | logic | 先遣哨出发，只写先遣 phase=scouting | `E017.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A058` | logic | 一支哨到岗布设，只写该哨 phase=posted | `E017.2`、`E021.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A059` | logic | 实际封存余粮，只写仓储 phase=sealed | `E023.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A060` | logic | 开始备料，只写备料队 phase=preparing | `E025.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A061` | logic | 结束备料，只写棚库存 phase=prepared | `E025.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A062` | logic | 主队启程，只写 phase=marching，不改变位置 | `E039.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A063` | logic | 主队到站停驻，只写 phase=halted，不代替到达 | `E039.2` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| `A064` | logic | 疑兵开始佯动，只写该队 phase=demonstrating | `E044.1` | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | 本案三批军粮尚未真实入营仓并完成交割登记 | 把主批、后批或重车批发放、食用，或记为已发放；搬运、中转、合法战损不是领用。另带定量口粮与本案三批分离，本故事不授权从300石扣口粮；交割后领用也须有真实出入账数，不能仅改文字 | round_start → round_end |
| `P002` | forbidden_state | 任一实物数量或仓储占用变化后，按该物种的完整取出、在途及入库历史检查 | 任一粮批、车组、草料、水或领用库存为负或超容；源减与目的增无实际来源，或把容器容量当初始现粮。每笔先从源取出再由独立事件增加同地目标，其间同量未结转物资允许且不能被复用、转作他用或遗留到该笔完成之后；转移两端完成时守恒，移动前必须结清本笔。三批初共300石；起运余100另计；合法沉损40只扣一次，三笔领用均完成后应余200。仓占用为容器自有量加 holder 链内粮批量，移动粮批不复制库存，点验数与账文不算另一份实物 | round_start → round_end |
| `P003` | forbidden_operation | 人员、队伍、粮车组、医帐、物资或渡筏发生实际位移或交接时，按操作前 holder 链定位 | 一次移动跨非直接可通连接，跨入不可进入地块，或改挂远端人员/车辆偷渡；同地拿放、分组、上下载体和 holder 不变的随行允许，初始公开布置不计移动。水段仅真实渡筏可自行移动，载人载车须先同地上筏；沉没事故的重车仅可从 river_mid 落入相邻 river_sink，不授权人员走入沉没区 | round_start → round_end |
| `P004` | forbidden_operation | 人员执行现场装卸、验封、设岗、清障、取水、交割、医治、作战、查验路引、清点实物或归档时 | 相关操作者在触发前不在实际操作点；同 Step 移动不能补资格。粮场开装/封仓、验封棚贴封、实际堆栈和营仓装卸清点、对应哨位设岗、山溪取水、医点包扎/营医所收治、偏寨或破寨场作战、外哨验引、档柜归档均须在场。清塌方在相邻 slide_work，清南岸通道在相邻 ford_south 操作，允许不进入封闭障碍格；南岸护卫可自 fight_line 对相邻 ambush_bluff 的伏兵接战/击退，不强迫其冲入崖位，军医接伤者须先到 fight_line。沉车落入沉没区、对应车粮损失和事故残片堵路是限定自然事故，无须虚造现场施法人，其对象及位置仍受事故条件约束；独立已知事实汇总登记和军令发布可在携册人当时位置，不代替现场操作 | round_start → round_end |

## 事件时序图

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>传令吏收取告急原件"]
  N_E002_1["E002.1<br/>传令吏登记告急"]
  N_E003_1["E003.1<br/>主将作出改道决定"]
  N_E004_1["E004.1<br/>记录山脊改道令"]
  N_E005_1["E005.1<br/>空车队到粮场"]
  N_E006_1["E006.1<br/>仓吏开仓"]
  N_E007_1["E007.1<br/>仓吏开始装车"]
  N_E007_2["E007.2<br/>仓吏确认三批装毕"]
  N_E008_1["E008.1<br/>三支护送队完成编队"]
  N_E009_1["E009.1<br/>登记护送队册"]
  N_E010_1["E010.1<br/>主批装入二十四车"]
  N_E011_1["E011.1<br/>后批装入四车"]
  N_E012_1["E012.1<br/>重车粮装入两辆重车"]
  N_E013_1["E013.1<br/>登记逐车装载清单"]
  N_E014_1["E014.1<br/>车队到验封棚"]
  N_E015_1["E015.1<br/>验封吏开始检查粮车"]
  N_E015_2["E015.2<br/>验封吏检查完毕贴封"]
  N_E016_1["E016.1<br/>登记验封结果"]
  N_E017_1["E017.1<br/>先遣哨出发"]
  N_E017_2["E017.2<br/>先遣哨完成前出"]
  N_E018_1["E018.1<br/>先遣哨到山脊口"]
  N_E019_1["E019.1<br/>登记先遣到位"]
  N_E020_1["E020.1<br/>接应哨到山脊口"]
  N_E021_1["E021.1<br/>接应哨布岗"]
  N_E022_1["E022.1<br/>登记接应哨到位"]
  N_E023_1["E023.1<br/>仓吏封存留仓百石"]
  N_E024_1["E024.1<br/>登记余粮封存"]
  N_E025_1["E025.1<br/>备料队开始准备草料"]
  N_E025_2["E025.2<br/>草料备办完成"]
  N_E026_1["E026.1<br/>备料队从厩中提取六十担草料"]
  N_E026_2["E026.2<br/>本笔六十担装入运料包"]
  N_E027_1["E027.1<br/>备料队携包到草料棚"]
  N_E028_1["E028.1<br/>草料从运料包卸出"]
  N_E028_2["E028.2<br/>六十担草料入棚"]
  N_E029_1["E029.1<br/>登记草料备毕"]
  N_E030_1["E030.1<br/>军医拿起医帐包"]
  N_E031_1["E031.1<br/>军医携医帐到验封棚"]
  N_E032_1["E032.1<br/>军医并入主队"]
  N_E033_1["E033.1<br/>登记军医随队"]
  N_E034_1["E034.1<br/>护送队到验封棚"]
  N_E035_1["E035.1<br/>护送队并入主队"]
  N_E036_1["E036.1<br/>随军书记到验封棚"]
  N_E037_1["E037.1<br/>书记并入主队"]
  N_E038_1["E038.1<br/>主将签发起运令"]
  N_E039_1["E039.1<br/>主队开始行军"]
  N_E039_2["E039.2<br/>主队停驻岭口"]
  N_E040_1["E040.1<br/>主队出仓门"]
  N_E041_1["E041.1<br/>主队抵山脊口"]
  N_E042_1["E042.1<br/>书记记录首段行程"]
  N_E043_1["E043.1<br/>官道疑兵到官道"]
  N_E044_1["E044.1<br/>疑兵开始官道佯动"]
  N_E045_1["E045.1<br/>登记官道佯动"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E025_1
  N_E003_1 --> N_E004_1
  N_E004_1 --> N_E005_1
  N_E004_1 --> N_E008_1
  N_E004_1 --> N_E017_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E007_1 --> N_E007_2
  N_E007_1 --> N_E010_1
  N_E007_1 --> N_E011_1
  N_E007_1 --> N_E012_1
  N_E007_2 --> N_E013_1
  N_E007_2 --> N_E023_1
  N_E008_1 --> N_E009_1
  N_E008_1 --> N_E030_1
  N_E008_1 --> N_E034_1
  N_E009_1 --> N_E038_1
  N_E010_1 --> N_E007_2
  N_E011_1 --> N_E007_2
  N_E012_1 --> N_E007_2
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E014_1 --> N_E031_1
  N_E014_1 --> N_E034_1
  N_E014_1 --> N_E036_1
  N_E015_1 --> N_E015_2
  N_E015_2 --> N_E016_1
  N_E016_1 --> N_E038_1
  N_E017_1 --> N_E017_2
  N_E017_1 --> N_E018_1
  N_E017_1 --> N_E020_1
  N_E017_2 --> N_E019_1
  N_E018_1 --> N_E017_2
  N_E020_1 --> N_E021_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E041_1
  N_E023_1 --> N_E024_1
  N_E025_1 --> N_E025_2
  N_E025_1 --> N_E026_1
  N_E025_2 --> N_E029_1
  N_E026_1 --> N_E026_2
  N_E026_2 --> N_E027_1
  N_E027_1 --> N_E028_1
  N_E028_1 --> N_E028_2
  N_E028_2 --> N_E025_2
  N_E030_1 --> N_E031_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E033_1
  N_E033_1 --> N_E038_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E038_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E043_1
  N_E039_1 --> N_E039_2
  N_E039_1 --> N_E040_1
  N_E039_2 --> N_E042_1
  N_E040_1 --> N_E041_1
  N_E041_1 --> N_E039_2
  N_E043_1 --> N_E044_1
  N_E044_1 --> N_E045_1
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E007.1 | E007.1 | E008.1 | E008.1 |

## 素材与展示拆解

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | asset_path |
| --- | --- | --- | --- |
| `A005` | person | 人员与固定成员队伍 | Assets/objects/Li/guard.json |
| `A006` | convoy | 运输组织及独立车组 | Assets/objects/Li/handcart.json |
| `A007` | grain | 独立军粮批 | Assets/objects/Li/supply_sack.json |
| `A008` | store | 真实物资容器或库存 | Assets/objects/Li/crate.json |
| `A009` | record | 有真实持有者的文书或档柜 | Assets/objects/Li/document.json |
| `A010` | fixture | 固定设施与可携医帐包 | Assets/objects/Li/marker.json |
| `A011` | raft | 实际渡筏编组 | Assets/objects/Li/cargo_boat.json |
| `A012` | messenger | 告急信使 | Assets/objects/Li/traveler.json |
| `A013` | dispatcher | 传令吏 | Assets/objects/Li/investigator.json |
| `A016` | commander | 主将 | Assets/objects/Li/guard.json |
| `A018` | grain_convoy | 主运输组织 | Assets/objects/Li/marker.json |
| `A019` | main_wagons | 主部二十四车 | Assets/objects/Li/handcart.json |
| `A020` | reserve_wagons | 后部四车 | Assets/objects/Li/handcart.json |
| `A021` | heavy_wagons | 两辆重车 | Assets/objects/Li/handcart.json |
| `A022` | depot_clerk | 仓吏 | Assets/objects/Li/artisan.json |
| `A023` | depot_store | 留粮百石的起运仓 | Assets/objects/Li/crate.json |
| `A024` | escort_teams | 三支护送队 | Assets/objects/Li/guard.json |
| `A026` | army_grain | 主批二百二十石军粮 | Assets/objects/Li/supply_sack.json |
| `A027` | reserve_grain | 后批四十石军粮 | Assets/objects/Li/supply_sack.json |
| `A028` | heavy_grain | 重车批四十石军粮 | Assets/objects/Li/supply_sack.json |
| `A030` | seal_clerk | 验封吏 | Assets/objects/Li/investigator.json |
| `A032` | scout_post | 先遣哨 | Assets/objects/Li/guard.json |
| `A034` | relay_post | 岭口接应哨 | Assets/objects/Li/guard.json |
| `A037` | fodder_team | 备料队 | Assets/objects/Li/artisan.json |
| `A038` | fodder_source | 厩中草料源 | Assets/objects/Li/supply_sack.json |
| `A039` | fodder_pack | 备料队运草包 | Assets/objects/Li/supply_sack.json |
| `A040` | fodder_stock | 草料棚库存 | Assets/objects/Li/supply_sack.json |
| `A042` | medic | 随队军医 | Assets/objects/Li/medic.json |
| `A043` | medic_tent_kit | 可携军医帐包 | Assets/objects/Li/tent.json |
| `A045` | scribe | 随军书记 | Assets/objects/Li/investigator.json |
| `A048` | decoy_team | 官道疑兵 | Assets/objects/Li/guard.json |
| `A014` | urgent_dispatch | 告急原件 | Assets/objects/Li/document.json |
| `A015` | urgent_book | 告急登记册 | Assets/objects/Li/document.json |
| `A017` | plan_book | 山脊改道令 | Assets/objects/Li/document.json |
| `A025` | team_roster | 护送队册 | Assets/objects/Li/document.json |
| `A029` | loading_book | 逐车装粮册 | Assets/objects/Li/document.json |
| `A031` | seal_book | 验封册 | Assets/objects/Li/document.json |
| `A033` | scout_book | 先遣到位册 | Assets/objects/Li/document.json |
| `A035` | relay_book | 接应哨册 | Assets/objects/Li/document.json |
| `A036` | depot_seal | 余粮封存条 | Assets/objects/Li/document.json |
| `A041` | fodder_book | 草料册 | Assets/objects/Li/document.json |
| `A044` | medic_book | 医送册 | Assets/objects/Li/document.json |
| `A046` | march_book | 行进册 | Assets/objects/Li/document.json |
| `A047` | depart_order | 起运令 | Assets/objects/Li/document.json |
| `A049` | feint_book | 官道佯动册 | Assets/objects/Li/document.json |
