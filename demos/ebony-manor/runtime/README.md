# 乌木庄园 · 原生案件内核

本次随 [Windows v3.1.1](../docs/PLAYABLE.md) 分发。内核和游戏使用相同的产品版本，调查协议与存档格式保持不变。

[Godot 通道](../game/detective/bridge.gd)启动 [companion.py](companion.py) 或随游戏分发的 ManorKernel.exe。它是一个通过标准输入输出工作的子进程。运行时不监听端口，不打开网页，也不搜索系统密钥。玩家界面、现场演出和输入均由 Godot 处理。第一阶段沿用原有剧情和观察档，调查进度写入 Godot 指定的独立目录。

## 从源码运行与打包

源码版使用 Python 3.11+ 标准库。启动 Godot 前，可通过环境变量 `EBONY_PYTHON` 指定解释器路径。开发者可在游戏项目目录单独检查协议。

```powershell
python -B -X utf8 runtime/companion.py --data-dir ./scratch/probe
```

程序等待输入。以下每一行是独立的 UTF-8 消息。

```jsonl
{"id":1,"cmd":"state","body":{}}
{"id":2,"cmd":"new","body":{"campaign":true,"mode":"offline","timing":false}}
{"id":3,"cmd":"saves","body":{}}
{"id":4,"cmd":"quit"}
```

Windows x64 独立内核在 CPython 3.12.10、PyInstaller 6.17.0 和 Pillow 10.4.0 下验证。Pillow 仅供转换图标使用。请传入一个尚不存在或为空的目标目录。打包过程中会在临时案卷中检查 Unicode 路径、新局、社区故事、首个谜题、重复请求、进程重启和快案。

```powershell
python -X utf8 runtime/build_kernel.py --destination ./scratch/native/runtime
```

发行时将完整的 `runtime/` 放在游戏主程序旁。目录内包含 ManorKernel.exe、`_internal`、`licenses` 和 `packs`。不得单独复制 exe。源代码检查脚本、解题样例和开发复算工具不进入游戏包。

## 消息与存档

- 每次请求发送一行 UTF-8 JSON，末尾加换行。只保留一个正在等待答复的请求。通道编号 `id` 使用 0 到 2 的 53 次方减一之间的整数。成功返回 `{"id":1,"ok":true,"data":{...}}`，失败返回 `{"id":1,"ok":false,"error":"可展示的提示"}`。收到 quit 或输入结束后退出。单条请求上限 1 MiB。回执包含当前可见的历史，可能远大于系统管道缓冲区，需要分段读完。
- `request_id` 是写入去重标识，与管道编号分开。使用 1 至 128 个字母、数字、下划线、点、冒号或短横线。只有重发同一操作才复用。切换存档和提交行动以 `run_id` 与 `revision` 指定案卷及进度。发生断开时先查看 state，不要盲目重复付款请求。
- [命令层](manor/commands.py)对参数做白名单检查。[存档层](manor/storage.py)使用 SQLite 事务提交。Godot 只接收已公开的游戏投影。历史回看无行动按钮，分支从选定进度共享此前的不可变记录。个人手记单独存放，不能作为证据。分支继承阅读位置，不继承原局计时同意与计时统计。

| 命令 | 请求内容与效果 |
| --- | --- |
| state、saves | 无参数。分别返回活动案卷和 `{saves:[...]}`。无活动案卷时 run_id 为 null。 |
| new | 长篇设 campaign=true，快案可用 full、community。mode 取 offline 或 api。pack 可传入 24 KiB 内的社区故事对象。新长篇可选择 timing=true。 |
| act | run_id、revision、request_id、action、params。只接受本局 actions 提供的动作。移动、调查、提交答案和终审共用此入口。 |
| review、fork、load | review 与 fork 需要 run_id、revision。load 需要 run_id。回看不会切换活动存档，重查与载入会切换。 |
| notes | run_id、revision、request_id、notes。单次向列表头添加一条或从原列表删除一条。最多 128 条，每条关联两份本局已归档的不同材料。 |
| mode | run_id 与 mode。切换后只对未来的交互生效，不重新生成既有规则。 |
| config | 仅在本机内存设置 base_url、model、key、max_calls 和 timeout。空对象清除配置。保存配置不访问服务。 |
| timing | run_id、revision 以及 reading_index 或完整计时片段 client、seq、durations。游标从章卡 -1 到已读完的对白条数。同一案卷同一进度只向前更新。 |
| summary、forget | 只需活动 run_id。读取或清除该案卷计时统计。清除后仍保留阅读位置。 |

## 条件规则与联网状态

[规则生成](manor/event_rules.py)只接收当前可见信息与可执行操作。服务按 Chat Completions 格式返回有依赖和时间的声明式规则。长篇复查可依据照明、同场证人、已绑定依据和此前已完成的核验。由[内核](manor/kernel.py)读取动作批次开始时的实值，[执行器](manor/activity.py)仅提交获准的效果。NPC 按角色各自所知进行决策。模型没有运行宿主代码、任意写档或直接指定结局的权限。

默认离线。联网时使用 HTTPS 服务地址，本机回环测试也可使用 HTTP。侦探与 NPC 共用会话请求额度，默认 30 次。超时默认 20 秒，一次玩家行动内的 NPC 决策另共用一份时间且最多 4 次。已送达服务的请求即使超时也可能计费。次数限制不等于费用限制。

配置有效且发生过规则请求时，当前会话可携带 `api_last`，只含采用或回退标记 source、本地整理的中文 reason、耗时 elapsed_ms 和服务返回的本次总 tokens，未知时 tokens 为 null。此状态不写入存档，不显示在历史回看中。替换、清除配置或重启后清空。已经实际发生的动作以及规则执行记录仍随案卷保存，重放不重新调用模型。

## 离线复验

以下命令在 `runtime` 目录执行。它们只使用临时存档和本机协议替身，不发送付费请求。仅执行源码检查时省略最后一行的 `--exe` 参数及路径。

```powershell
python -B -X utf8 -m unittest discover -s manor/checks -t . -p 'check_*.py'
python -B -X utf8 -m manor.checks.long_qa --routes
python -B -X utf8 -m manor.checks.campaign_routes --only all
python -B -X utf8 -m manor.checks.campaign_matrix
python -B -X utf8 -m manor.checks.native_pipe --exe ../scratch/native/runtime/ManorKernel.exe --full
```

[管道检查](manor/checks/native_pipe.py)验证真实进程的分帧、错误恢复、重启读档、额度回退和复查记忆。完整路线还会逐个请求走完八章并从 SQLite 重新推演。它不涉及 Godot 的画面、音频、人工阅读速度或外部模型服务。
