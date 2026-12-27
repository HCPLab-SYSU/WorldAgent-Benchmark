"""Guard compilation, live kernel evaluation, and viewer projection. Loopback only."""
import unittest
from .check_rules import mock_source
from .check_novel import new, solved
from manor.replay import replay


class ConditionalInvestigation(unittest.TestCase):
    def test_same_batch_is_not_earlier(self):
        for verified in (True, False):
            def rule(reply):
                reply["guard"] = {"when": {"verified": verified, "witness": True}, "then": "compare_scope"}
                for step in reply["steps"]:
                    if step["op"] == "compare_scope":
                        step.update(at=2, batch="g2")

            g = new()
            with mock_source(extras=True, mutate=rule) as src:
                g.act("visit:clock", {}, src)
            self.assertEqual(g.last["source"], "online")
            decision = g.view()["history"][-1]["procedures"][0]["review"]
            self.assertEqual(decision["actual"], {"verified": False, "witness": True})
            self.assertEqual(decision["applied"], not verified)
            batch, = [e["details"] for e in g.k.records if "review" in e["details"]]
            self.assertEqual(batch["review"], decision)
            self.assertIn("verify_claim", batch["ops"])
            self.assertEqual("compare_scope" in batch["ops"], not verified)
            self.assertEqual("review:c1:clock" in g.k.person("pianist")["known"], not verified)
            solved(g)
            g.act("visit:line", {})
            self.assertEqual(bool(g.history[-1].get("echo")), not verified)
            self.assertEqual(replay(g.dump(), g.view()).view(), g.view())

    def test_unsupported_rule_does_not_run(self):
        for when, target in (({}, "compare_scope"), ({"lights": 1}, "compare_scope"),
                             ({"private": True}, "compare_scope"), ({"lights": True}, "resolve")):
            def rule(reply):
                reply["guard"] = {"when": when, "then": target}

            g = new()
            with mock_source(extras=True, mutate=rule) as src:
                g.act("visit:clock", {}, src)
            self.assertEqual(g.last["source"], "fallback")
            self.assertEqual(g.inputs[-1]["plans"][0]["reason"], "illegal_guard")
            self.assertNotIn("review:c1:clock", g.k.person("pianist")["known"])
            self.assertFalse(g.provenance)
