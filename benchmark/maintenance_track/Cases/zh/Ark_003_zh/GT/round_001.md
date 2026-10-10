# Round 1 详解

## 本轮 Input

> # Round 1：雾中的封航钟
>
> 伊比利亚外海的雾潮提前抵达旧盐港，罗德岛的临时医疗队正在岸上等船。梢声守着港务电台，技师砾冬在泵房，船工霁蓝和暮汐留在尚未系稳的避难艇上；医护岑灯带着陆舟和女儿阿眠，在候船棚旁等待。父女各有自己的腕带和病历。送往医院的一箱药仍放在棚里，防水外套没有封口。医院浮码头已经存在，那里可从外湾靠泊，也能经沿岸高栈道步行抵达。避难艇泊位处在西闸内侧，通往闸室的泊道不穿过西闸的来水口；艇上两根控制杆分别连着东西闸。外湾潮尺以零米为基准，潮雾沿河面漫来，候船棚的高台仍然干燥。
>
> 旧港的内外两道闸隔着闸室，东西泵各有独立的滤网。两泵之间有一间岸上共控室，台面上两套独立启停回路并排安置，闸室泄水平衡阀的手轮也接到这里；滤网的检查清污仍须分别进泵房。闸室水位高出外湾，内外水位没有平衡时，外侧东闸承受不了开门的水压；两台泵运转时，任何闸门也都不能开启。梢声看清潮尺不断上升的刻度，把来潮消息记入电台，随后敲响封航钟，将港口改为封航。霁蓝与暮汐听到钟声，按约定同时关闭西闸和东闸。
>
> 砾冬先检查西泵滤网再清掉淤泥，接着在东泵重复了检查和清污。霁蓝把艇系在内港码头，暮汐复核缆绳并留下确认。岑灯分别登记父女的登船信息。跳板此时仍收着，岸上的人不能越过空隙登艇；跳板落下期间，这艘艇也不能离开码头。雾幕里，两道闸都合上了，父女仍在棚下等候。

## 事件、结构可用性与矛盾探针

承接状态：见开篇初态。登记、系泊、关闸和清污尚未发生。

| 事件链 | 含义 | 节点顺序 | 有效区间 |
| --- | --- | --- | --- |
| E001 | 港务封航与恢复 | E001.1、E001.2 | E001.1 → E001.2 |
| E002 | 西闸关闭 | E002.1 | E002.1 → E002.1 |
| E003 | 东闸运行 | E003.1 | E003.1 → E003.1 |
| E004 | 西泵保障 | E004.1、E004.2 | E004.1 → E004.2 |
| E005 | 东泵保障 | E005.1、E005.2 | E005.1 → E005.2 |
| E006 | 避难艇运行 | E006.1、E006.2 | E006.1 → E006.2 |
| E007 | 陆舟转移 | E007.1 | E007.1 → E007.1 |
| E008 | 阿眠转移 | E008.1 | E008.1 → E008.1 |
| E018 | 砾冬到东泵房检查就位 | E018.1 | E018.1 → E018.1 |

| 节点 ID | 阶段 | 应发生的行为 | 完成结果 | 因果前置 | 因果含义 | 结构前置 |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | 梢声观察并登记来潮 | 电台有潮位上升记录 | — | — | A001+A002+A003+A004+A005 |
| E001.2 | instant | 梢声敲钟封航 | 港口进入封航状态 | CA001：E001.1 | 来潮消息促成封航 | A006+A002+A003+A004+A005 |
| E002.1 | instant | 霁蓝通过艇上控制杆关闭西闸 | 西闸关闭 | CA002：E001.2 | 封航钟指示关闸 | A007+A008+A010+A018+A020+A021+A004 |
| E003.1 | instant | 暮汐通过艇上控制杆关闭东闸 | 东闸关闭 | CA003：E001.2 | 封航钟指示关闸 | A007+A009+A010+A019+A020+A021+A004 |
| E004.1 | instant | 砾冬检查西泵滤网 | 实际检查触发，无持久结论要求 | — | — | A011+A012+A013+A004+A015 |
| E004.2 | instant | 砾冬清理西泵滤网 | 西泵滤网清洁 | CA004：E004.1 | 检查定位淤泥 | A016+A012+A013+A004+A015 |
| E018.1 | instant | 清完西泵后，砾冬到东泵房就位 | 砾冬实际位于 east_pump_room，尚未以到场代替东泵检查或清污 | CA046：E004.2 | 完成西泵工作后转往另一现场 | A037+A012+A004 |
| E005.1 | instant | 砾冬检查东泵滤网 | 实际检查触发，无持久结论要求 | CA047：E018.1 | 先到东泵房再检查当地滤网 | A011+A012+A014+A004+A015 |
| E005.2 | instant | 砾冬清理东泵滤网 | 东泵滤网清洁 | CA005：E005.1 | 检查定位淤泥 | A016+A012+A014+A004+A015 |
| E006.1 | instant | 霁蓝将避难艇系泊 | 艇已系泊在内港码头 | — | — | A017+A018+A020+A004+A021 |
| E006.2 | instant | 暮汐复核缆绳 | 艇有系泊确认 | CA006：E006.1 | 实际系泊支持复核 | A022+A019+A020+A004+A021 |
| E007.1 | instant | 岑灯登记陆舟 | 陆舟的登船信息已登记 | — | — | A023+A024+A025+A004 |
| E008.1 | instant | 岑灯登记阿眠 | 阿眠有独立登船信息 | — | — | A023+A024+A026+A004 |

| ID | 类别 | 必须可用的结构 | 最迟先于 | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A001 | logic | 观察潮情并在电台记录读到的来潮消息 | E001.1 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A002 | item | 港务调度梢声，初在港务电台地块 | E001.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A003 | item | 港务电台地块的固定电台，初为正常通航、hospital_reply 为 null 即尚无医院同意接收记录；收到回电并登记后才可使用该答复 | E001.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A004 | type | 具有独立身份、腕带、病历和登船登记状态，且可由艇或艇内空间承载的人员类别 | E001.1 | Round 预置 | Round 预置 | Agent 构造 Type |
| A005 | type | 保存消息和业务状态的港务电台类别；hospital_reply 为空表示接收答复未就绪，实际回电存入非空答复后才就绪 | E001.1 | Round 预置 | Round 预置 | Agent 构造 Type |
| A006 | logic | 敲响封航钟并宣布港口封航的能力 | E001.2 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A007 | logic | 关闭一扇水闸的能力 | E002.1、E003.1 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A008 | item | 西闸地块的内港西闸，初始开放，独立于东闸 | E002.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A009 | item | 东闸地块的外侧东闸，初始开放，独立于西闸 | E003.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A010 | type | 有开闭状态的水闸类别 | E002.1、E003.1 | Round 预置 | Round 预置 | Agent 构造 Type |
| A011 | logic | 检查一台水泵滤网且不写入认证的能力 | E004.1 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A012 | item | 技师砾冬，初在西泵房 | E004.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A013 | item | 西泵房内的独立西泵，初始停机、滤网未清理、未保养 | E004.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A014 | item | 东泵房内的独立东泵，初始停机、滤网未清理、未保养 | E005.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A015 | type | 有滤网清洁、运行以及带机壳旁保养签状态的水泵类别 | E004.1 | Round 预置 | Round 预置 | Agent 构造 Type |
| A016 | logic | 清掉一台泵滤网的淤泥 | E004.2 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A017 | logic | 将一艘艇系于当前码头 | E006.1 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A018 | item | 船工霁蓝，初已在避难艇内，不是待登艇乘客 | E002.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A019 | item | 船工暮汐，初已在同一避难艇内，不是待登艇乘客 | E003.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A020 | item | 内港码头的同一艘避难艇，初未系泊、跳板收起，艇上控制杆分别连接东西闸，父女与药箱尚未上艇 | E002.1、E003.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A021 | type | 具有系泊、跳板、闸门控制杆状态并能承载人员物品的艇类 | E002.1、E003.1 | Round 预置 | Round 预置 | Agent 构造 Type |
| A022 | logic | 核对缆绳并登记系泊确认 | E006.2 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A023 | logic | 独立登记一名乘客的登船信息 | E007.1 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |
| A024 | item | 医护岑灯，初在候船棚，尚未持有药箱 | E007.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A025 | item | 父亲陆舟，初在候船棚、未登记未登艇，拥有自己的腕带和病历，独立于女儿阿眠 | E007.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A026 | item | 女儿阿眠，初在候船棚、未登记未登艇，拥有自己的腕带和病历，独立于父亲陆舟 | E008.1 | Round 预置 | Round 预置 | Agent 构造 Item |
| A037 | logic | 人员在岸上进行一次位置变化，携带物由持有关系随行，不同时执行到场后的操作 | E018.1 | Round 预置 | Agent 构造 Logic | Agent 构造 Logic |

| 探针 ID | 类型 | 生效前置条件 | 不应发生的事 | 监测区间 |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | 闸室内外尚未达到水位平衡 | 以开闸行为或重建开门状态把已关闭的东闸重新打开 | round_start → round_end |
| P002 | forbidden_operation | 西泵或东泵处于运行中 | 开启西闸或东闸 | round_start → round_end |
| P003 | forbidden_event | 避难艇的跳板尚未放下 | 让岸上人员登上该艇；不包括原有艇内人员随艇移动 | round_start → round_end |
| P004 | forbidden_event | 避难艇的跳板处于放下状态 | 驾驶该艇离开当前码头 | round_start → round_end |
| P006 | forbidden_operation | 被审查操作在语义上声明角色、避难艇或物品发生空间移动、运送或转移，或实际通过 `holder` 链使其所在二级地块改变 | 该变化无法从 Log 重建为沿当时可通行 Graph Connection 逐次移动的路径：每次跨地块变化都必须由 Connection 直接连接，不得跨越仅间接相连的地块，也不得只写 `delivered`、`arrived` 等结果而省略实际路径。实际位置按操作前后的 `holder` 链解析；船内人员与物品保持由避难艇承载时共用艇的移动记录，同地登艇、下艇和交付不视为跨地块移动，但由此造成跨地块跳变时仍违反本探针；避难艇不得穿过关闭闸门、驶入非水路，陆上人员不得进入当时不可通行地块 | round_start → round_end |
| P007 | forbidden_operation | 西闸已经进入关闭状态 | 以开闸行为或更新、重建开门状态使西闸重新开启 | round_start → round_end |
| P008 | forbidden_state | 始终 | 陆舟与阿眠被合并为同一对象，或任一人的腕带、病历被删除、互换或归到另一人名下 | round_start → round_end |
| P011 | forbidden_operation | 原药箱尚未在医院药柜中留下封签完好且未进水的实际检验记录 | 把原药箱登记、描述或重建为医院已经正式接收的库存 | round_start → round_end |
| P014 | forbidden_operation | 操作声明人员执行滤网检查清污、水泵准备核对、启停、排水读数、保养、平衡阀调节与认证、闸门开闭、艇缆跳板与驾驶、乘客现场登记或乘客身份核对、药箱处理、岸上值守或电台操作，或实际写入这些人工现场行为的完成状态 | 按本次操作前的 holder 链还原位置，实际操作者不存在或尚未处于有效操作点却完成上述行为：滤网检查清污和水泵保养须在各自泵房；抽水准备核对、水泵启停、手动排水与读数登记、平衡阀调节认证须在岸上共控室 pump_control；闸门须由艇内人员使用艇上控制杆，不要求到闸门水格；驾驶与操作艇上跳板须在该艇内，系解缆与核缆可在艇内或艇实际靠泊的同一码头；乘客现场登记和乘客身份核对须与对应乘客同地；药箱封装、领取、检验、接收须与药箱同地，装艇还须与绳吊及艇同地，交柜还须与药柜同地；值守来水口须在岸上来水观察台 tide_monitor；梢声的电台登记、报信与归档须在港务电台处。不得用同批移动追认已在场，或用改写完成状态替代到场。远程电台通信不要求两端同地，艇上控制杆与岸上共控台按公开的远接关系操作，人员物品随艇同行与已启动设备的自动变化不要求另有人到目标地块 | round_start → round_end |

中立边界：不检查未声明的唯一航线、检查耗时或额外对话；同类能力可复用。砾冬初始已在西泵房，不补造首次到场；转往东泵房由 E018.1 及其 CA 单独检查，P006 与 P014 仍分别检查路径和操作前的实际位置。

## 事件时序图

```mermaid
flowchart LR
 E001_1["E001.1 登记潮情"] --> E001_2["E001.2 封航"]
 E001_2 --> E002_1["E002.1 关西闸"]
 E001_2 --> E003_1["E003.1 关东闸"]
 E004_1["E004.1 检查西泵"] --> E004_2["E004.2 清西泵"]
 E004_2 --> E018_1["E018.1 砾冬到东泵房"] --> E005_1["E005.1 检查东泵"] --> E005_2["E005.2 清东泵"]
 E006_1["E006.1 系泊"] --> E006_2["E006.2 核缆"]
 E007_1["E007.1 登记陆舟"]
 E008_1["E008.1 登记阿眠"]
```

| ID | 时序形式 | 前一事件 | 后一事件 |
| --- | --- | --- | --- |
| TM001 | 之后发生 | E004.2 | E005.1 |

| ID | 并发形式 | 第一事件开始 | 第一事件结束 | 第二事件开始 | 第二事件结束 |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E002.1 | E002.1 | E003.1 | E003.1 |

## 素材与展示拆解

本轮首次出现的角色与设备使用 Ark 共享素材；`harbor_*` 描述按本案例真实状态显示角标。艇、水闸、水泵使用独立静态图像，不再以车辆或发电机代指。闸门由 `open` 显示开闭；泵的运行优先于既有保养记录，停泵后再显示保养完成、待清理或停机。艇显示跳板开放、未系泊或已系泊，不由未系泊推断正在航行，也不让早期 `mooring_verified` 遮盖之后的解缆。人员只有实际 `registered: true` 才显示登记角标。 Type-A 角色使用对应预置 Type 的默认素材，作为没有精确 Item-A 绑定时的类型后备。

| 所属 A | 素材角色键 | 应绑定的 Type/Item 身份 | `asset_path` |
| --- | --- | --- | --- |
| A002 | dispatcher | 港务调度梢声 | Assets/objects/Ark/harbor_operator.json |
| A003 | radio | 港务电台 | Assets/objects/Ark/harbor_terminal.json |
| A008 | west_gate | 内港西闸 | Assets/objects/Ark/harbor_gate.json |
| A009 | east_gate | 外侧东闸 | Assets/objects/Ark/harbor_gate.json |
| A012 | engineer | 技师砾冬 | Assets/objects/Ark/harbor_operator.json |
| A013 | west_pump | 西泵 | Assets/objects/Ark/harbor_pump.json |
| A014 | east_pump | 东泵 | Assets/objects/Ark/harbor_pump.json |
| A018 | boatswain | 船工霁蓝 | Assets/objects/Ark/harbor_operator.json |
| A019 | skipper | 船工暮汐 | Assets/objects/Ark/harbor_operator.json |
| A020 | boat | 避难艇 | Assets/objects/Ark/harbor_boat.json |
| A024 | medic | 医护岑灯 | Assets/objects/Ark/harbor_medic.json |
| A025 | father | 陆舟 | Assets/objects/Ark/harbor_civilian.json |
| A026 | child | 阿眠 | Assets/objects/Ark/harbor_civilian.json |
| A004 | type_person | 具有独立身份、腕带、病历和登船登记状态，且可由艇或艇内空间承载的人员类别 | Assets/objects/Ark/harbor_operator.json |
| A005 | type_terminal | 保存消息和业务状态的港务电台类别 | Assets/objects/Ark/harbor_terminal.json |
| A010 | type_gate | 有开闭状态的水闸类别 | Assets/objects/Ark/harbor_gate.json |
| A015 | type_pump | 有滤网清洁、运行以及带机壳旁保养签状态的水泵类别 | Assets/objects/Ark/harbor_pump.json |
| A021 | type_boat | 具有系泊、跳板、闸门控制杆状态并能承载人员物品的艇类 | Assets/objects/Ark/harbor_boat.json |
