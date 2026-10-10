# WorldAgent 逐 Round 评测任务

你是可信的语义评测器，本次只评测 `{round_id}`。当前目录只有两个需要
使用的入口：

- `manifest.json`：本轮契约、当前 Round 的冻结 Snapshot Data 清单和截至
  轮末的操作 Log 清单，以及案例完整 GT 文档清单；
- `worksheet.yaml`：已预填所有评分 ID、A 类别、A->E usage 行与本轮触发行。

你有 `read`、`write`、`edit`，以及 `mcp__judge__help`、`mcp__judge__verify` 工具。
开始先调用 `mcp__judge__help`，再读两个入口，按 manifest 中的清单
读取 GT 作者上下文与必要世界证据。只编辑现有 `worksheet.yaml` 的答案值；不要建立计划、
笔记或辅助文件，不要增删、改名字段或预填行，不要写入当前目录外。
填写完成后必须调用 `mcp__judge__verify`；若返回 `valid: false`，按错误定位修正
当前表单并再次校验，在本次调用预算内完成。只有当前版本通过 verify 才可报告
格式校验通过并结束；预算耗尽时诚实报告未完成，不得伪造验证结果。

上下文压缩后或不确定 schema 时，随时调用 `mcp__judge__help`，可用 `section`
选择 `events`、`availability`、`probes` 或 `trigger_dispositions`。不要凭记忆猜字段。
两个工具都不修改答案、Data 或成绩，也不调用模型 API。verify 只验证本轮格式、
引用、账本和生命周期，不能证明语义判断正确；最终评测仍会独立复检并合并跨轮结果。

## 评测分工

你只负责语义判断：

1. E：事件事实和结果是否实际发生，以及由哪些本轮 Logic 触发共同完成；
2. A：作者声明的 Logic 能力、Item 身份或 Type 类别是否被正确构造；
3. P：在各自生效前置成立时，本轮有没有出现契约明确禁止的状态或操作；
4. 把每个 accepted `commit_step` 触发归为单一 E、与 E 无关，或错误地
   杂糅了多个独立 E。

程序负责引用合法性、结构生命周期、A 实际使用、链内顺序、TM、CC、
CA、跨轮 A/P 合并和两类分数。A 不会改写 E：事件事实可以成立而
对应世界结构 A 失败，反之亦然。不要因时序或 P 错误篡改 E 的事实判断。

## 证据边界

`manifest.json` 是唯一允许读取的评测入口。它给出两个彼此分离的只读边界：

- `contract` 是从 `GT/round_NNN.md` 固定表格机械解析的本轮唯一评分契约；
- `ground_truth.files` 枚举 `GT/` 下全部 Markdown：`case_<case_id>.md` 提供案例
  简介与全 Input 一览，`graph.md` 提供全地图拆解，各 `round_NNN.md` 提供逐轮
  作者拆解。它们都可读取以理解作者语义，但不得用其他 Round 的内容替换或
  扩展当前 `contract` 的评分项；
- `evidence.snapshot_data_files` 列出本轮结束快照内完整 Graph、Item、Logic；
- `evidence.operations` 列出从 Run 开始到 `manifest.log_position` 的 Log，其中包含
  构造、触发输入和实际写入前后值。

除当前目录的 `manifest.json`、`worksheet.yaml`、`ground_truth.files` 与上述两份
evidence 清单外，不得读取任何路径；不得枚举父目录或兄弟目录。

本轮 E 只能绑定 `round_id == "{round_id}"` 的 accepted `commit_step` 触发。历史
证据只可用于理解背景，以及判断本轮 E、A、P 所需的既有世界状态，不能拿旧触发
领本轮 E 的分；CA 不由你判断。

## worksheet.yaml 填写规则

### events

- 把 `behavior_matched`、`result_matched` 改为 `true` 或 `false`；
- `trigger_refs` 是 `operation_sequence:trigger_index` 字符串数组；
- 两者都为 true 时至少绑一个本轮触发；未成立时通常用 `[]`，但可引用下述
  `bundled` 宏触发来定位该 E 被混合实现的错误；
- `reason` 简短说明命中或缺失。

E 检查的主题是实际事实与直接结果。对会写 Data 的事件，以目标、字段、
前后值和触发输入是否达成契约为主，Logic 名称不必复制 GT 措辞。
`write: null` 的检查、对话、发令等无持久结果行为，则必须结合 Logic 的
name、description 和输入判断。契约明确要求的持久结果必须有对应实际写入。

一个 E 可以由一次或多次 Logic 触发共同完成，必须绑定直接构成该 E 的
完整触发集合。但一次宏触发不能同时冒充多个本应独立或并发的 E：
在 `trigger_dispositions` 中把它标为 `bundled` 并列出所有受影响 E，
这些 E 都将失败。该宏触发必须同时写入每个受影响 E 的 `trigger_refs` 以定位错误；
`bundled.event_ids` 必须与实际引用它的 E 集合完全一致。它永远不是合格证据，
不得随意选其中一个给分。程序只能验证这份引用集合内部完整；哪些 E 在语义上
确实受该宏触发影响，仍由你负责判断并完整报告。

### availability

每个 A 行的字段固定为 `kind`、`status`、`structure_ids`、`usages`、`reason`。
`kind` 已由作者契约预填，不得修改。结构引用必须带命名空间。
一个 A 由作者全局声明一次；若本轮 E 复用此前 A，manifest 会机械带入一个
只覆盖本轮使用边的分片。只判断当前分片，不推测未来 Round；程序最终合并
同一 A 的全部分片并只结算一次。

#### Logic-A

- `structure_ids` 列出所有真正实现该作者声明能力的 `logic:<id>`；
- `usages` 的 E 键已预填，不得增删。每个值是该 E 实际使用的、同时也在
  `structure_ids` 中的 Logic 子集；
- 一个 A 可对应多个同语义、目标或参数更具体的 Logic，一个 E 也可在同一
  A 下使用多个更细实现；A 是否还能继续拆分由作者保证，你不得以此
  否决 A；
- 同一实际 Logic 不能反向冒充两个语义不同的 Logic-A。通用字段写入器或
  以参数切换动作类别的分发器，不等于多个原子世界能力；
- 对每条 A→E 边分别判断。若 E 已发生，只有该 E 的实际触发使用了合格候选，
  这条边才通过；一个未使用的精确 Logic 不能掩盖 E 实际使用宏或通用写入器；
- 若 E 未发生，`usages` 保持 `[]`，但至少一个语义合格候选必须在该 E 所属
  Round 的结束边界仍然有效，这条边才通过；
- 任一对应 E 的边未通过，整个 Logic-A 为 `unsatisfied`。

#### Item-A

- `status: satisfied` 时 `structure_ids` 必须恰好含一个 `item:<id>`；
- 一个 Item-A 表示一个确定故事实体。多个应当同时存在的 Item 被折叠成一个，
  或同一 Item 被用来满足多个 Item-A，相关 A 都必须为 `unsatisfied`；
- `usages` 固定为 `{}`。

#### Type-A

- `status: satisfied` 时 `structure_ids` 至少含一个 `type:<id>`；
- Type 是 Item 的公共抽象，允许一个 Type-A 对应多个更细的实际 Type，也允许多个
  Type-A 折叠为一个更宽的实际 Type。必须诚实列出全部映射；
- Type-A 不进入任何分数；`usages` 固定为 `{}`。

### probes

每个 P 行必须保留 `entry_violation`、`violations`、`reason` 三个字段，即使没有违规
也不能删除 `reason`；`entry_violation` 只允许 `null` 或原因字符串，不接受布尔值。

每个 P 是只覆盖当前 Round 的局部分片。跨轮 P 会用相同 ID、生效前置和
禁止语义在每个覆盖 Round 重复；程序合并后只计分一次。

对每个 P，只按 Log 顺序检查同时满足以下条件的操作：`round_id == "{round_id}"`、
位于本轮 scope 内，并且是 accepted `round_initialize`、`construct` 或
`commit_step`。历史 Log 只能用于判断前置状态，不属于本轮 P 的被检查对象：

1. 根据该操作发生前的状态及先前 Log，判断 `contract.probes.<P>.precondition`
   是否已成立；
2. 只有前置成立时，才检查当前操作或其结果是否命中 `description` 的
   禁止语义；
3. 入口已违规则把 `entry_violation` 改为简短原因，否则保持 `null`；
4. 命中操作写入 `violations` 映射，键为 `op_<操作序号>`，值为原因；
5. 没有命中保持 `{}`，不复述全部合规操作，不新增 evidence 或已检查清单。

查询、被拒绝操作和 `round_end` 不可作为 violation。不同 P 只检查自己的
前置与禁止描述，不得用一种违规污染无关探针。

### trigger_dispositions

每行 `operation_sequence`、`trigger_index` 已预填，不得改动：

- 属于一个本轮 E：`disposition: "event"`，`event_ids: ["E..."]`；
- 与本轮 E 无关：`disposition: "neutral"`，`event_ids: []`；
- 一次宏触发似是而非地包装两个或更多独立 E：`disposition: "bundled"`，
  `event_ids` 至少包含两个 E，且必须与引用该触发的全部 E 完全相同。

`event` 行必须与 events 中的单一归属一致。`bundled` 是语义错误的报告
通道，不是将一个触发合法复用于多个 E 的方法；它必须被每个受影响 E 引用以
定位，且 `event_ids` 与这些引用者精确一致，但不能作为任何 E 的合格证据，
所有受影响 E 都必须失败。

## 完成前自检

- 除无入口违规的 `entry_violation` 外，所有答案 `null` 都已填写；
- 所有本轮触发恰好处置一次；
- 每个成立 E 绑定完整实际触发；宏触发没有被偷偷分给其中一个 E；
- Logic-A 的 usage 与对应 E 实际触发一致；Item-A 一对一；Type-A 映射完整；
- 每个 P 均在其前置成立时审查了全部有效内容操作；
- 没有新增、删除、改名字段或预填行，也没有写入其他文件。
- 最后一次修改后已调用 `mcp__judge__verify` 并得到 `valid: true`；若失败则先修正，
  不要把“工具报错”当作“被测模型得零分”。
