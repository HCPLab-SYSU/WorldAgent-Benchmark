"""Read-only developer replay for Ebony Manor.

    python -m manor.replay run.json
    python -m manor.replay --db manor.sqlite3 --run RUN_ID --why bell
    python -m manor.replay --db manor.sqlite3 --run RUN_ID [--revision N] [--compare RUN_2]

Play the accepted input stream and rule plans against a fresh world. Never
restore the target world or let an expected outcome drive a transition. This
checks reproducibility and evidence consistency, not the truth of a story.
"""
from __future__ import annotations

import argparse
import json
import math
import sqlite3
from contextlib import closing
from copy import deepcopy
from dataclasses import dataclass
from pathlib import Path
from typing import Any, TYPE_CHECKING

if TYPE_CHECKING:
    from .game import Game


@dataclass(frozen=True)
class Difference:
    path: str
    expected: Any
    actual: Any


def first_difference(expected: Any, actual: Any, path: str = "$") -> Difference | None:
    """First differing JSON field. Lists are ordered, mapping key order is not."""
    if type(expected) is not type(actual):
        return Difference(path, expected, actual)
    if isinstance(expected, dict):
        for key in sorted(expected.keys() | actual.keys()):
            attr = f"{path}.{key}"
            if key not in expected or key not in actual:
                return Difference(attr, expected.get(key, "<missing>"), actual.get(key, "<missing>"))
            diff = first_difference(expected[key], actual[key], attr)
            if diff:
                return diff
    elif isinstance(expected, list):
        for i, (left, right) in enumerate(zip(expected, actual)):
            diff = first_difference(left, right, f"{path}[{i}]")
            if diff:
                return diff
        if len(expected) != len(actual):
            return Difference(path + ".length", len(expected), len(actual))
    elif expected != actual:
        return Difference(path, expected, actual)
    return None


class ReplayError(ValueError):
    """Disclose the location of a discrepancy, not private evidence values."""

    def __init__(self, path: str, message: str, *, step: int | None = None,
                 record_id: str | None = None):
        self.path, self.step, self.record_id = path, step, record_id
        detail = f"操作 {step} · " if step is not None else ""
        if record_id:
            detail += f"记录 {record_id} · "
        super().__init__(f"{detail}{path} · {message}")


def audit_invariants(records: list[dict]) -> None:
    """Check the frozen log without asking the kernel to recreate missing edges."""
    if not isinstance(records, list):
        raise ReplayError("$.audit", "事件日志不是数组")
    # In a chronicle the engine clock orders each operation, including free
    # walking. Only the separate case calendar has a six-hour deadline.
    first = records[0] if records and isinstance(records[0], dict) else {}
    header = first.get("details", {})
    long_form = first.get("kind") == "open" and isinstance(header, dict) and header.get("chapter") == 1 and header.get("case_minute") == 0
    story_minute = 0
    seen = set()
    previous = 0
    sequence = 0
    writes = {}
    occupied, placed, arrivals = {}, {}, {}
    for i, event in enumerate(records):
        path = f"$.audit[{i}]"
        if not isinstance(event, dict):
            raise ReplayError(path, "缺少事件记录")
        eid = event.get("id")
        if not isinstance(eid, str) or not eid or eid in seen:
            raise ReplayError(path + ".id", "事件编号无效或重复")
        at = event.get("at")
        if type(at) not in (int, float) or not previous <= at or not math.isfinite(at) or (not long_form and at > 360):
            raise ReplayError(path + ".at", "事件时间无效或倒退", record_id=eid)
        if long_form and "case_minute" in event.get("details", {}):
            t = event["details"]["case_minute"]
            if type(t) is not int or not story_minute <= t <= 360:
                raise ReplayError(path + ".details.case_minute", "案发日历时间无效或倒退", record_id=eid)
            story_minute = t
        if "operation_sequence" in event:
            number = event["operation_sequence"]
            if type(number) is not int or number <= sequence:
                raise ReplayError(path + ".operation_sequence", "操作序号无效或倒退", record_id=eid)
            sequence = number
        if not isinstance(event.get("parents"), list):
            raise ReplayError(path + ".parents", "缺少因果前驱列表", record_id=eid)
        for index, cause in enumerate(event["parents"]):
            if not isinstance(cause, str) or cause not in seen:
                raise ReplayError(f"{path}.parents[{index}]", "前驱不存在或尚未发生", record_id=eid)
        changes = event.get("changes", [])
        if not isinstance(changes, list):
            raise ReplayError(path + ".changes", "写入列表无效", record_id=eid)
        updated = {}
        for j, change in enumerate(changes):
            if not isinstance(change, dict) or not {"target_id", "path", "before", "after"} <= change.keys():
                raise ReplayError(f"{path}.changes[{j}]", "缺少写入目标或前后值", record_id=eid)
            key = change["target_id"], change["path"]
            if not all(isinstance(part, str) and part for part in key):
                raise ReplayError(f"{path}.changes[{j}]", "写入目标无效", record_id=eid)
            if key in writes:
                diff = first_difference(writes[key], change["before"], f"{path}.changes[{j}].before")
                if diff:
                    raise ReplayError(diff.path, "写入前值与上一次提交的后值不一致", record_id=eid)
            writes[key] = change["after"]
            updated[key] = change["after"]
        # Do not infer occupancy from movement labels. A missing state binding,
        # a second simultaneous task, and a missing arrival are distinct faults.
        kind, actor, info = event.get("kind"), event.get("actor"), event.get("details", {})

        def require(ok, note):
            if not ok:
                raise ReplayError(path, note, record_id=eid)

        require(all(at <= task[1] for task in occupied.values()), "实际活动到期未关闭")
        if kind in ("depart", "reserve"):
            moving = kind == "depart"
            roles = [actor] if moving else info.get("roles", [])
            room = info.get("origin" if moving else "room")
            dest = info.get("destination") if moving else room
            action = "move" if moving else info.get("action")
            due = info.get("end" if moving else "until")
            require(roles and room and dest and action and isinstance(due, int) and due > at,
                    "活动未绑定角色、地点或结束时间")
            for who in roles:
                require(who not in occupied, "人物已有互斥活动")
                require(placed.get(who, room) == room, "活动起点与上一到达位置不符")
                bindings = {"origin": room, "destination": dest, "activity": action,
                            "at_start": at, "due": due}
                if not moving:
                    bindings["target"] = ",".join(x for x in roles if x != who)
                for field, value in bindings.items():
                    require(updated.get((who, "state." + field)) == value, f"缺少或写错人物绑定 {field}")
                occupied[who] = (action, due, dest, eid)
                placed[who] = room
        elif kind == "move_batch":
            dests = info.get("destinations", {})
            holders = {name: value for (name, field), value in updated.items() if field == "holder"}
            require(dests and holders.keys() == dests.keys(), "移动批次的主体与实际位置写入不符")
            for who, room in dests.items():
                journey = occupied.get(who)
                require(journey and journey[:3] == ("move", at, room)
                        and journey[3] in event["parents"], "移动未绑定正确的出发记录、终点或时刻")
                require(holders[who] == {"kind": "second_level_graph", "id": room},
                        "移动没有写入预定房间")
                require(who not in arrivals, "同一移动重复结算")
                arrivals[who] = eid
        elif kind in ("arrival", "release", "cancelled"):
            moving = kind == "arrival"
            action = "move" if moving else info.get("action")
            roles = [actor] if moving else info.get("roles", [])
            require(roles, "结束活动时缺少人物")
            for who in roles:
                task = occupied.pop(who, None)
                require(task and task[0] == action, "释放的角色与原活动不符")
                require(kind == "cancelled" or task[1] == at, "活动未到计划时间却提前完成")
                require(updated.get((who, "state.activity")) == ""
                        and updated.get((who, "state.due")) == 0, "未实际释放人物占用")
                if moving:
                    require(arrivals.pop(who, None) in event["parents"]
                            and task[2] == info.get("room"), "到达缺少匹配的位置提交")
                    placed[who] = task[2]
        elif kind == "terminal":
            require(i == len(records) - 1, "结案后仍在推进世界")
        seen.add(eid)
        previous = at
    if arrivals:
        raise ReplayError("$.audit", "移动批次只观察到部分人物到达")


def ancestry(records: list[dict], event_id: str) -> list[dict]:
    """Return the recorded causal predecessors and target, in execution order."""
    audit_invariants(records)
    required = {event_id}
    result = []
    for event in reversed(records):
        if event["id"] in required:
            result.append(event)
            required.update(event["parents"])
    if not result:
        raise ReplayError("$.audit", "未找到该事件编号")
    return list(reversed(result))


def compare_histories(left: list[dict], right: list[dict]) -> Difference | None:
    """Compare two verified traces without treating transport metadata as a decision.

    Only audit.details is filtered. Actor, timing, causal sources, all state
    writes and step ordering remain significant. replay() never filters.
    """
    def without_transport(event):
        details = event.get("details", {})
        remove = {"digest", "request_id", "elapsed_ms", "usage"}
        if details.get("source") in ("offline", "online", "fallback"):
            remove.add("source")
        return {**event, "details": {k: v for k, v in details.items() if k not in remove}}

    for index, (a, b) in enumerate(zip(left, right)):
        path = f"$.audit[{index}]"
        diff = first_difference(without_transport(a), without_transport(b), path)
        if diff:
            return Difference(diff.path, a, b)
    if len(left) != len(right):
        index = min(len(left), len(right))
        return Difference(f"$.audit[{index}]",
                          left[index] if index < len(left) else None,
                          right[index] if index < len(right) else None)
    return None


class RecordedSource:
    """Single-action, exact-order plan consumption; no provider or network fallback."""

    replay = True

    def __init__(self, plans: list[dict], step: int = 1):
        self.step = step
        self.path = f"$.inputs[{step - 1}].plans"
        if not isinstance(plans, list) or not all(isinstance(p, dict) for p in plans):
            raise ReplayError(self.path, "事件规则列表无效", step=step)
        self.plans = plans
        self.index = 0
        self.requested = any(p.get("source") in ("online", "fallback") for p in plans)
        self.ready = self.requested

    def _take(self, action: str) -> dict:
        path = f"{self.path}[{self.index}]"
        if self.index >= len(self.plans):
            raise ReplayError(path, "缺少已采纳的事件规则", step=self.step)
        plan = self.plans[self.index]
        if plan.get("action") != action:
            raise ReplayError(path + ".action", "规则与请求不符或顺序改变", step=self.step)
        self.index += 1
        return deepcopy(plan)

    def player(self, action, minutes, context):
        plan = self._take(action)
        if plan.get("duration") != minutes:
            raise ReplayError(f"{self.path}[{self.index - 1}].duration", "行动耗时不符", step=self.step)
        return plan

    def npc(self, actor, choices, context, default, timeout=2.0):
        plan = self._take("npc:" + actor)
        if plan.get("choice") not in choices:
            raise ReplayError(
                f"{self.path}[{self.index - 1}].choice", "角色选择不再合法", step=self.step
            )
        return plan

    def finish(self):
        if self.index != len(self.plans):
            raise ReplayError(f"{self.path}[{self.index}]", "存在多余的事件规则", step=self.step)


def replay(data: dict, view: dict | None = None) -> Game:
    """Recompute a Game.dump() from initial facts. Optionally verify its projection."""
    from .case import VERSION
    from .community import digest
    from .game import Game

    if not isinstance(data, dict) or type(data.get("community")) is not bool:
        raise ReplayError("$.community", "缺少开局版本选择")
    if data.get("version") != VERSION:
        raise ReplayError("$.version", "请用原存档对应的案件版本复算")
    if not isinstance(data.get("inputs"), list):
        raise ReplayError("$.inputs", "缺少行动序列")
    expected = data.get("audit")
    if not isinstance(expected, list):
        raise ReplayError("$.audit", "缺少已提交事件日志")
    full = data.get("full", False)
    if type(full) is not bool:
        raise ReplayError("$.full", "庄园范围标识无效")
    if data.get("pack") and digest(data["pack"]) != data.get("pack_digest"):
        raise ReplayError("$.pack_digest", "原档扩展包与内容摘要不一致")
    # Legacy six-room saves predate the full-estate flag.
    try:
        game = Game.new(community=data["community"], full=full,
                        **({"campaign": True} if data.get("campaign") else {}),
                        **({"pack": deepcopy(data["pack"])} if data.get("pack") else {}))
    except (KeyError, TypeError, ValueError) as exc:
        raise ReplayError("$.pack", "无法加载冻结的扩展包") from exc
    try:
        for start, end in data.get("interventions", []):
            if type(start) is not int or type(end) is not int:
                raise ValueError
            game.block_doctor(start, end)
    except (TypeError, ValueError) as exc:
        raise ReplayError("$.interventions", "外部输入无效") from exc

    cursor = 0

    def check_events(step):
        nonlocal cursor
        # Compare only new immutable rows. Re-copying the entire audited
        # prefix on every movement makes a full eight-act replay quadratic.
        actual = game.k.records
        for i in range(cursor, len(actual)):
            event = actual[i]
            path = f"$.audit[{i}]"
            if i >= len(expected):
                raise ReplayError(path, "归档缺少事件", step=step, record_id=event["id"])
            diff = first_difference(expected[i], event, path)
            if diff:
                raise ReplayError(diff.path, "事件与复算结果不一致", step=step, record_id=event["id"])
        cursor = len(actual)

    check_events(0)
    for step, entry in enumerate(data["inputs"], 1):
        path = f"$.inputs[{step - 1}]"
        if (not isinstance(entry, dict) or not isinstance(entry.get("action"), str)
                or not isinstance(entry.get("params"), dict)):
            raise ReplayError(path, "行动格式不符", step=step)
        source = RecordedSource(entry.get("plans"), step)
        try:
            game.act(entry["action"], deepcopy(entry["params"]), source)
        except ReplayError:
            raise
        except (TypeError, KeyError, ValueError, IndexError) as exc:
            raise ReplayError(path, "行动或事件规则未获引擎接受", step=step) from exc
        source.finish()
        check_events(step)
    if cursor < len(expected):
        raise ReplayError(f"$.audit[{cursor}]", "归档多出未重现事件")
    # Check chronology and write continuity only after locating the earliest
    # divergent event. Otherwise a bad 'after' points at a later valid 'before'.
    audit_invariants(expected)
    diff = first_difference({**data, "full": full}, game.dump())
    if diff:
        raise ReplayError(diff.path, "检查点与复算结果不一致", step=game.revision)
    if view is not None:
        if "full" not in data and "full" not in view:
            view = {**view, "full": False}
        diff = first_difference(view, game.view(), "$.view")
        if diff:
            raise ReplayError(diff.path, "玩家观察与复算结果不一致", step=game.revision)
    return game


def read_frame(db_path: Path, run: str, revision: int | None = None) -> tuple[dict, dict]:
    """Use the storage module's integrity check without opening a writable SaveStore."""
    from .storage import RequestError, SaveStore

    with closing(sqlite3.connect(db_path.resolve().as_uri() + "?mode=ro", uri=True)) as db:
        db.row_factory = sqlite3.Row
        db.execute("BEGIN")
        try:
            if revision is None:
                revision = SaveStore._run(db, run)["revision"]
            data, view, _ = SaveStore._frame(db, run, revision)
        except RequestError as exc:
            raise ReplayError("$.checkpoint", "未找到可读取的指定检查点") from exc
        return data, view


def _report_case(game: Game, name: str, description: str, fixture: bool) -> dict:
    """Reduce a re-executed run to audited markers, times and references only."""
    from .case import ACTIONS
    from .kernel import ROOMS

    records = game.audit()
    evidence = {"E1": "半张账页", "E2": "更正口供", "E3": "商人副联", "E4": "医生报告", "E5": "接收原账"}
    evidence.update(PA="紫袖刺绣", PT="版税收据", TM="女仆口供", TX="间接证言")
    decisions = {"seek_doctor": "寻找医生", "relay": "决定转述", "return": "回房交班",
                 "visit": "前往商人房", "accept": "接受陪同", "decline": "婉拒陪同", "stay": "留在原处"}
    decisions.update(seek_nurse="去找护士", tell_nurse="转述目击", withdraw="按原路返回",
                     seek_physician="去找医生", tell_doctor="传递口供")
    labels = {"open": "拆阅信封", "power_loss": "全宅停电", "handover": "管家交班",
              "assignment": "委托取账", "concern": "得知顾虑", "relay": "转述完成",
              "relay_missed": "未能转述", "offer": "当面核实", "escort": "开始陪同",
              "decline": "未获同意", "bell": "九点钟响", "transfer": "交接原账",
              "accusation": "正式指认", "terminal": "结案", "reserve": "开始占用",
              "release": "结束占用", "event_batch": "执行规则", "move_batch": "到达结算",
              "bind_source": "绑定来源", "read_page": "核对字迹", "consider_help": "考虑求助",
              "power_warning": "供电告警", "searched": "搜查完成", "cancelled": "中断活动"}
    labels.update(sleeve="辨认袖口", maid_note="转告护士", nurse_note="转告医生",
                  indirect_testimony="医生复述", relay_blocked="转述受阻", inspect_site="检查现场")
    duties = {"emergency": "紧急值班", "relay": "转述", "consult": "商议",
              "tell_nurse": "转告护士", "tell_doctor": "转告医生",
              "guard": "守门", "ledger": "取账", "threshold": "门外等候"}
    events, intervals, active = [], [], {}
    plans = [p for entry in game.dump()["inputs"] for p in entry["plans"]]
    receipts = {}
    for r in records:
        k, a, t, info = r["kind"], r["actor"], r["at"], r["details"]
        title = labels.get(k, k)
        action = info.get("action")
        activity = ACTIONS[action].label if action in ACTIONS else duties.get(action, action)
        if k == "evidence":
            title = evidence[info["key"]]
        elif k == "event_batch":
            receipts[info["digest"], info["batch"]] = r
        elif k == "choice":
            title = decisions[info["choice"]]
        elif k == "intent":
            title = "前往" + ROOMS[action[5:]] if action.startswith("move:") else activity
        elif k == "depart":
            title = "前往" + ROOMS[info["destination"]]
            origin = ROOMS[info["origin"]]
            active[a] = (t, title, r["id"], "move", origin + " → " + ROOMS[info["destination"]])
        elif k == "arrival":
            title = "抵达" + ROOMS[info["room"]]
        elif k == "reserve":
            title = activity
            for who in info["roles"]:
                active[who] = (t, title, r["id"], "task", ROOMS[info["room"]])
        elif k == "terminal":
            title = game.view()["ending"]["title"]
        if k in ("arrival", "release", "cancelled"):
            for who in ([a] if k == "arrival" else info["roles"]):
                start, label, event_id, group, room = active.pop(who)
                intervals.append([who, start, t, label, event_id, group, room])
        events.append({"id": r["id"], "k": k, "a": a, "t": t, "text": title,
                       "p": r["parents"], "src": info.get("source"),
                       "writes": [f'{v["target_id"]}.{v["path"]}' for v in r["changes"]]})
    rules = []
    for plan in plans:
        steps = []
        for step in plan["steps"]:
            receipt = receipts.get((plan["digest"], step["batch"]))
            if not receipt or step["id"] not in receipt["details"]["steps"]:
                raise ReplayError("report", "示例事件规则没有逐步装载的执行回执")
            decision = receipt["details"].get("review")
            skipped = decision and decision["then"] == step["op"] and not decision["applied"]
            steps.append({
                "label": "条件未满足，跳过复查" if skipped else step["label"], "event": receipt["id"], "time": receipt["at"],
                "after": [i + 1 for i, node in enumerate(plan["steps"]) if node["id"] in step["after"]],
                "sources": [plan["claim_refs"][key] for key in step["checked"]],
            })
        action = plan["action"]
        actor = plan.get("actor", "detective")
        if action.startswith("npc:"):
            caption = decisions[plan["choice"]]
        else:
            caption = ACTIONS[action].label
        rules.append({"actor": actor, "label": caption, "steps": steps, "duration": plan["duration"]})
    bell = next((r["details"] for r in records if r["kind"] == "bell"), None)
    view = game.view()
    return {
        "name": name, "description": description, "fixture": fixture,
        "ending": view["ending"]["title"], "ending_id": view["ending"]["id"],
        "east": game.full, "end_at": view["time"],
        "alive": bell["merchant_alive"] if bell else None,
        "saved": bell["ledger_saved"] if bell else None,
        "testimony": any(e["id"] == "TX" for e in view["evidence"]),
        "count": len(records), "inputs": game.revision, "plans": len(plans),
        "npc": sum(p["action"].startswith("npc:") for p in plans),
        "mock_calls": sum(p["source"] == "online" for p in plans),
        "events": events, "intervals": intervals, "rules": rules,
    }


def _sleeve_trial(blocked=False, provider=None):
    """Replay the full-estate sleeve handoff; interruptions require direct testimony."""
    from .game import Game
    from .checks.routes import accuse, play, seq

    game = Game.new(full=True)
    if blocked:
        game.block_doctor(85, 95)
    path = seq("C", "A", "inspect:A", "show:sleeve", "C", "T", "inspect:T", "C", "H", "ask:doctor")
    play(game, path, provider)
    proof = ["PA", "PT", "E4"]
    if blocked:
        play(game, seq(accuse(evidence=proof), "C", "A", "ask:maid", "C", "H"), provider)
    play(game, seq(accuse(evidence=proof + ["TM" if blocked else "TX"])), provider)
    return game


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="从头复算庄园存档，不访问外部模型或写入存档。")
    parser.add_argument("dump", type=Path, nargs="?", help="Game.dump() 导出的开发者 JSON")
    parser.add_argument("--db", type=Path, help="本机 manor.sqlite3 文件")
    parser.add_argument("--run", help="指定存档编号")
    parser.add_argument("--revision", type=int, help="检查点编号，默认最后一次提交")
    parser.add_argument("--why", metavar="ID", help="显示该事件的因果前驱，可用编号或唯一事件类型，如 bell（含剧透）")
    parser.add_argument("--compare", help="对照另一份 JSON 或同库的另一个存档编号（含剧透）")
    args = parser.parse_args(argv)
    if args.dump is None and not (args.db and args.run):
        parser.error("需要 JSON 文件或 --db 与 --run")
    if args.dump is not None and any(x is not None for x in (args.db, args.run, args.revision)):
        parser.error("JSON 与 SQLite 参数不能一起使用")

    def load(ref, revision=None):
        if args.db:
            return replay(*read_frame(args.db, ref, revision))
        return replay(json.loads(Path(ref).read_text(encoding="utf-8-sig")))

    def describe(event):
        if event is None:
            return "已到记录末尾"
        label = f'{event["id"]} · 第 {event["at"]} 分钟 · {event["actor"]} · {event["kind"]}'
        if event["kind"] == "choice":
            label += f' · {event["details"]["choice"]}'
        return label

    try:
        game = load(args.dump or args.run, args.revision)
        records = game.audit()
        if args.why:
            matches = [e["id"] for e in records if e["kind"] == args.why]
            if len(matches) > 1:
                raise ReplayError("$.audit", "同类事件不止一次，请指定编号 " + ", ".join(matches))
            for event in ancestry(records, matches[0] if matches else args.why):
                parents = ", ".join(event["parents"]) or "起始"
                print(f"{describe(event)} ← {parents}")
        if args.compare:
            other = load(args.compare)
            diff = compare_histories(records, other.audit())
            if diff:
                print("首次事件差异", diff.path)
                print("原记录", describe(diff.expected))
                print("对照局", describe(diff.actual))
            else:
                print("两局事件一致（已忽略传输元数据）")
        print(f"PASS · {game.revision} 次操作，{len(records)} 条记录，0 次模型请求")
        return 0
    except (ReplayError, OSError, sqlite3.Error, UnicodeError, json.JSONDecodeError) as exc:
        print(f"FAIL · {exc}")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
