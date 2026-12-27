"""不需要整片 WAV 的脚步语言与限幅差分回归。"""
import hashlib
import json
from pathlib import Path
import tempfile
import unittest

import numpy as np

from check import RATE, center_difference, read_steps


class StepAudioTest(unittest.TestCase):
    def test_voice_must_match(self):
        with tempfile.TemporaryDirectory() as folder:
            cut = Path(folder) / "cut.json"
            plan = {"frames": 120, "cast": {"writer": {}}}
            cut.write_text(json.dumps(plan), encoding="utf8")
            steps = Path(folder) / "steps.json"
            event = dict(frame=90, actor="writer", surface="oak", variant=2, pitch=1., gain=.08)
            data = dict(fps=30, frames=120, events=[event],
                        cut_sha256=hashlib.sha256(cut.read_bytes()).hexdigest())
            for tag, language in ((None, "zh"), ("zh", "zh"), ("en", "en")):
                if tag is not None:
                    data["voice"] = tag
                steps.write_text(json.dumps(data), encoding="utf8")
                with self.subTest(tag=tag):
                    self.assertEqual(read_steps(steps, cut, plan, language), [event])
                    wrong = "zh" if language == "en" else "en"
                    with self.assertRaisesRegex(ValueError, f"--voice={wrong}"):
                        read_steps(steps, cut, plan, wrong)

    def test_limiter_under_dialogue(self):
        # 模拟 05_022 里的强对白。两条母带因脚步引入的峰值而出现不同的限幅包络。
        t = np.arange(RATE // 5) / RATE
        speech = .6 * np.sin(2 * np.pi * 180 * t)
        side = .02 * np.sin(2 * np.pi * 340 * t)
        base = np.column_stack((speech + side, speech - side))
        gain = 1. - .04 * np.exp(-((t - .04) / .021) ** 2)
        step = .015 * np.sin(2 * np.pi * 520 * t) * np.exp(-12 * t)
        master = (base + step[:, None]) * gain[:, None]
        difference = center_difference(base, master, 1.)
        self.assertGreater(np.corrcoef(difference, step * gain)[0, 1], .999)
        self.assertLess(np.max(np.abs(difference - step * gain)), .0002)
        # 没有脚步时，不能把限幅造成的底声波动判为一次落脚。
        silent = center_difference(base, base * gain[:, None], 1.)
        self.assertLess(np.max(np.abs(silent)), .0002)

    def test_mono_fallback_preserves_timing(self):
        base = np.full((320, 2), .1)
        master = base * 1.02
        master[151] += .02
        difference = center_difference(base, master, 1.02)
        self.assertEqual(difference.argmax(), 151)
        self.assertAlmostEqual(difference[151], .02)


if __name__ == "__main__":
    unittest.main()
