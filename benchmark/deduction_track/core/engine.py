"""Deduction-track v3 engine kernel: case-independent mechanics.

The kernel owns: the unit clock and decision-point settlement loop
(DESIGN §3.6), journeys (BFS over the case's terrain), timed activities,
followers, interruptions, logging, cloning, and the agent submit /
submit_capped interface. Everything that makes a world this particular
world — NPC selectors, processes, derived rules, milestones' effects,
verb legality, action effects, outcomes, exit routes — lives in the
case module (e.g. maplebrook.py) behind hooks:

- case.build() -> grid/actor/param data
- case.init_state(eng)
- case.select(eng, name)            NPC selection
- case.processes(eng, t)            per-unit world processes
- case.derived(eng)                 cascades (incl. attacks)
- case.milestone(eng, event)        milestone effects
- case.legal(eng, action)           case-verb legality
- case.start_action(eng, action)    begin a case action (activity or
                                    instant terminal)
- case.complete_npc(eng, name, act) / case.complete_agent(eng, meta)
- case.on_interrupt(eng, actor, act)
- case.outcome(eng) -> outcome id | None

A second case is a second module; the kernel is not edited.
"""
from collections import deque


class Engine:
    def __init__(self, case=None):
        if case is None:
            from cases.modules import maplebrook as case
        self.case = case
        data = case.build()
        self.p = data["params"]
        self.horizon = data["horizon"]
        self.agent = data["agent"]
        self.actor_order = data["actor_order"]
        self.clock = 0
        self.outcome = None
        self.log = []
        cells = {}
        for x in range(data["grid_w"]):
            for y in range(data["grid_h"]):
                pos = (x, y)
                terrain = "water" if pos in data["water"] else \
                          "rubble" if pos in data["rubble"] else "road"
                cells[pos] = {"terrain": terrain,
                              "name": data["facilities"].get(pos),
                              "fire": None, "contaminated": False,
                              "barricade": False, "ash": False}
        self.cells = cells
        self.road_cost = data["road_cost"]
        self.rubble_cost = data["rubble_cost"]
        self.actors = {}
        for i, (name, spec) in enumerate(data["actors"].items()):
            self.actors[name] = {
                "id": i, "kind": spec["kind"], "pos": spec["pos"],
                "infection": None, "incubation_end": None,
                "status": spec.get("status", "active"),
                "exposure": 0, "witnessed": False, "follower_of": None,
                "followers": [],
            }
            for k, v in spec.items():
                if k not in ("kind", "pos"):
                    self.actors[name][k] = v
        self.activities = {}
        self.journeys = {}
        self.milestone_fired = set()
        self.milestones = data["milestones"]
        self.agent_interrupted = False
        self._shared = set()
        case.init_state(self)

    # -- logging / cloning ------------------------------------------------
    def emit(self, event, detail=None):
        self.log.append((self.clock, event, detail))

    def clone(self):
        import copy as _copy
        eng = Engine.__new__(Engine)
        for key, value in self.__dict__.items():
            if key in ("case",) or key in self._shared:
                setattr(eng, key, value)
            elif key in ("activities", "journeys"):
                setattr(eng, key, _copy.deepcopy(value))
            elif key == "actors":
                eng.actors = {n: dict(a) for n, a in value.items()}
                for a in eng.actors.values():
                    a["followers"] = list(a.get("followers", []))
            elif isinstance(value, dict):
                setattr(eng, key, {k: _copy.copy(v) for k, v in
                                   value.items()})
            elif isinstance(value, (list, set)):
                setattr(eng, key, type(value)(value))
            else:
                setattr(eng, key, value)
        eng.log = list(self.log)
        eng._shared = set(self._shared)
        return eng

    # -- helpers -----------------------------------------------------------
    def bfs_path(self, start, goal, avoid_barricade=False):
        if start == goal:
            return []
        prev = {start: None}
        q = deque([start])
        while q:
            cur = q.popleft()
            for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                nxt = (cur[0] + dx, cur[1] + dy)
                if nxt in prev or nxt not in self.cells:
                    continue
                cell = self.cells[nxt]
                if cell["terrain"] == "water":
                    continue
                if avoid_barricade and cell["barricade"]:
                    continue
                prev[nxt] = cur
                if nxt == goal:
                    path = []
                    node = goal
                    while node != start:
                        path.append(node)
                        node = prev[node]
                    return path[::-1]
                q.append(nxt)
        return None

    def cell_cost(self, pos, speed):
        if speed:
            return speed
        cell = self.cells[pos]
        return self.rubble_cost if cell["terrain"] == "rubble" or cell["ash"] \
            else self.road_cost

    def start_journey(self, actor, goal, mode="direct", speed=None,
                      avoid_barricade=False):
        path = self.bfs_path(self.actors[actor]["pos"], goal, avoid_barricade)
        if path is None:
            return False
        if not path:
            return True
        self.journeys[actor] = {"path": path,
                                "cost_left": self.cell_cost(path[0], speed),
                                "mode": mode, "speed": speed}
        return True

    def interrupt_activity(self, actor):
        act = self.activities.pop(actor, None)
        self.journeys.pop(actor, None)
        self.case.on_interrupt(self, actor, act)
        if actor == self.agent:
            self.agent_interrupted = True

    # -- per-unit settlement ----------------------------------------------
    def advance_unit(self):
        self.clock += 1
        t = self.clock
        self._advance_actor(self.agent)
        for name in self.actor_order:
            if name == self.agent or self.actors[name]["status"] == "out":
                continue
            if name not in self.activities and name not in self.journeys:
                self.case.select(self, name)
        for name in self.actor_order:
            if name != self.agent:
                self._advance_actor(name)
        for at, event in self.milestones:
            if t == at and event not in self.milestone_fired:
                self.milestone_fired.add(event)
                self.emit(event)
                self.case.milestone(self, event)
        self.case.processes(self, t)
        self.case.derived(self)
        self._check_outcome()

    def _advance_actor(self, name):
        if name in self.journeys:
            j = self.journeys[name]
            j["cost_left"] -= 1
            if j["cost_left"] <= 0:
                cell = j["path"].pop(0)
                a = self.actors[name]
                a["pos"] = cell
                for f in a["followers"]:
                    self.actors[f]["pos"] = cell
                self.emit("arrive", {"who": name, "cell": cell})
                if not j["path"]:
                    del self.journeys[name]
                else:
                    j["cost_left"] = self.cell_cost(j["path"][0], j["speed"])
        elif name in self.activities:
            act = self.activities[name]
            act["left"] -= 1
            if act["left"] <= 0:
                del self.activities[name]
                if act["action"] == "agent":
                    self.case.complete_agent(self, act["meta"])
                else:
                    self.case.complete_npc(self, name, act)

    def _check_outcome(self):
        if self.outcome:
            return
        self.outcome = self.case.outcome(self)
        if self.outcome:
            self.emit("outcome", {"outcome": self.outcome})

    # -- agent interface ----------------------------------------------------
    def legal_check(self, action):
        """Kernel verbs (move/wait) are checked here; everything else is
        delegated to the case. Returns None or (code, detail)."""
        a = self.actors[self.agent]
        pos = a["pos"]
        verb = action.get("action")
        if verb == "move":
            goal = tuple(action["to"])
            if goal == pos:
                return ("already_there", "already at the target cell")
            if goal not in self.cells:
                return ("no_such_target", "target cell does not exist")
            if self.cells[goal]["terrain"] == "water":
                return ("impassable_target", "target cell is water")
            if self.bfs_path(pos, goal) is None:
                return ("no_path", "no path to target")
            return None
        if verb == "wait":
            return None
        return self.case.legal(self, action)

    def submit(self, action):
        """Submit an agent action; advance to the next decision point.
        Returns the interval summary since the previous decision point."""
        self.agent_interrupted = False
        start_clock = self.clock
        check = self.legal_check(action)
        if check is not None:
            code, reason = check
            self.emit("rejected", {"action": action, "code": code,
                                   "reason": reason})
            self._run_until(start_clock + self.p["wait_default"])
            return self._interval(start_clock, {"accepted": False,
                                                "code": code,
                                                "reason": reason})
        verb = action["action"]
        if verb == "move":
            self.start_journey(self.agent, tuple(action["to"]),
                               mode=action.get("mode", "direct"))
            self._run_journey_decision(start_clock)
        elif verb == "wait":
            self._run_until(start_clock +
                            action.get("units", self.p["wait_default"]))
        else:
            self.case.start_action(self, action)
            self._run_until_decision()
        return self._interval(start_clock, {"accepted": True})

    def _run_until(self, t_end):
        while self.clock < t_end and self.outcome is None:
            self.advance_unit()

    def _run_until_decision(self):
        while self.outcome is None and not self.agent_interrupted and \
                self.agent in self.activities:
            self.advance_unit()

    def _run_journey_decision(self, start_clock):
        agent = self.agent
        while self.outcome is None and not self.agent_interrupted:
            if agent not in self.journeys:
                break
            j = self.journeys[agent]
            self.advance_unit()
            if agent in self.journeys and j["mode"] == "step" and \
                    j["cost_left"] == self.cell_cost(j["path"][0],
                                                     j["speed"]):
                break

    def submit_capped(self, action, t_cap):
        """Evaluation-only: like submit, but the world never advances past
        t_cap. A pending activity/journey may be left mid-interval; the
        returned state is the exact state at t_cap."""
        check = self.legal_check(action)
        if check is not None:
            self._run_until(min(self.clock + self.p["wait_default"], t_cap))
            return
        verb = action["action"]
        if verb == "move":
            self.start_journey(self.agent, tuple(action["to"]),
                               mode=action.get("mode", "direct"))
        elif verb == "wait":
            self._run_until(min(self.clock +
                                action.get("units", self.p["wait_default"]),
                                t_cap))
            return
        else:
            self.case.start_action(self, action)
        while self.outcome is None and not self.agent_interrupted and \
                (self.agent in self.activities or self.agent in self.journeys):
            if self.clock >= t_cap:
                return
            self.advance_unit()

    def _interval(self, start_clock, result):
        events = [e for e in self.log if e[0] > start_clock]
        return {"clock": self.clock, "events": events,
                "interrupted": self.agent_interrupted,
                "outcome": self.outcome, **result}


def run_wait_canon(case=None):
    """Zero-intervention trajectory: the agent waits forever. This is the
    reference flow (control) and the A-as-degenerate-B acceptance target."""
    eng = Engine(case)
    while eng.outcome is None and eng.clock < eng.horizon:
        eng.advance_unit()
    return eng
