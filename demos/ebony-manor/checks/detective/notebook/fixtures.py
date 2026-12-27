"""Exercise the same public projection as the companion. Never read user saves."""
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "runtime"))
from manor.checks.campaign_routes import hear, play_to
from manor.checks.check_rules import scripted_reply
from manor.checks.long_qa import task_input
from manor.checks.routes import RELAY_CLEAR, play
from manor.commands import ManorApp
from manor.event_rules import RuleSource
from manor.game import Game
from manor.kernel import NAMES, ROOMS


class Peer(RuleSource):
    """A local reply that tests a genuine gate and simultaneous operations."""
    matched = True

    def _request(self, system, request, timeout):
        plan = scripted_reply(request, extras=True)
        plan["guard"] = {"when": {"lights": True, "witness": True, "verified": True},
                         "then": "compare_scope"}
        for step in plan["steps"]:
            if step["op"] == "compare_scope":
                offset = 3 if self.matched else 2
                step.update(at=offset, batch=f"g{offset}")
        # With both operations at minute 2, verification has not yet finished.
        return plan, {}


def make(data_dir):
    saved = {"names": NAMES, "rooms": ROOMS}
    app = ManorApp(data_dir, source_cls=Peer)
    app.handle("config", {"base_url": "http://127.0.0.1", "model": "test", "max_calls": 6})
    state = app.handle("new", {"campaign": True, "mode": "api"})
    saved["opening"] = state

    def act(frame, cmd, params=None):
        return app.handle("act", {"run_id": frame["run_id"], "revision": frame["revision"],
                         "request_id": "test-"+str(frame["revision"]), "action": cmd, "params": params or {}})

    for name in ("clock", "line"):
        state = act(state, "visit:"+name)
        saved[name] = state
        if state["chronicle"]["task"]:
            state = act(state, "solve", {"answer": task_input(state)})
    assert state["stats"]["generated"] == 2 and len(state["evidence"]) >= 2
    saved["files"] = state
    notes = [{"at": state["revision"], "from": "c1:clock", "to": "c1:line",
              "relation": "相互支持", "text": "两份记录对应同一时刻吗？"}]
    ticket = {"run_id": state["run_id"], "revision": state["revision"]}
    saved["noted"] = app.handle("notes", {**ticket, "request_id": "note-test", "notes": notes})
    early = {**ticket, "revision": 1}
    saved["review"] = app.handle("review", early)
    saved["fork"] = app.handle("fork", {**early, "request_id": "new-prefix"})
    saved["saves"] = app.handle("saves", {})["saves"]
    assert saved["fork"]["notes"] == saved["review"]["notes"] == []
    Peer.matched = False
    state = app.handle("new", {"campaign": True, "mode": "api"})
    saved["skipped"] = act(state, "visit:clock")
    quick = Game.new()
    saved["letter"] = {**quick.view(), "run_id": "quick"}
    play(quick, RELAY_CLEAR)
    saved["quick"] = {**quick.view(), "run_id": "quick"}
    long = play_to(Game.new(campaign=True), optional=True)
    saved["full"] = {**long.view(), "run_id": "full"}
    hear(long, "number")
    saved["closed"] = {**long.view(), "run_id": "full"}
    return saved


if __name__ == "__main__":
    output = Path(sys.argv[1])
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory() as folder:
        public = make(Path(folder))
    output.write_text(json.dumps(public, ensure_ascii=False, separators=(",",":")), encoding="utf-8")
    for key in ("clock", "line", "skipped", "files", "review", "fork", "quick", "full", "closed"):
        frame = public[key]
        print(key, "at step", frame["revision"], len(frame["evidence"]), "files", len(frame["links"]), "links")
