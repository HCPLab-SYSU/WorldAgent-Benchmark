"""核对正式剪辑的动作、素材长度与起音。按制作时的 24 kHz 样本检查亚帧间距。"""
from collections import Counter
import json
from pathlib import Path

import numpy as np
import soundfile as sf

CINEMA = Path(__file__).resolve().parents[3] / "game/cinema"


def check():
    film = json.loads((CINEMA / "cut.json").read_text(encoding="utf8"))
    cuts = film["cuts"]
    takes = json.loads((CINEMA / "music/foley.json").read_text(encoding="utf8"))
    expected = [
        ("wrong_keys", 0, 0), ("strike", 7, 75), ("strike", 40, 39),
        ("sleeve", 24, 0), ("brass", 24, 20), ("chair", 27, -17), ("roll", 36, 46),
        ("brass", 77, 72), ("sleeve", 81, 100), ("chimes", 157, -12), ("breath", 238, 4), ("turn_key", 417, 29),
    ]
    for kind, name, indices in (("knock", "heel", [10, 57, 383]),
                               ("glass", "chimes", [11, 175, 336, 384]),
                               ("dull", "contrast", [52, 333])):
        assert [i for i, cut in enumerate(cuts) if cut["foley"] == kind] == indices
        for i in indices:
            assert not cuts[i]["sfx"]
            expected.append((name, i, cuts[i]["offset"] + int(kind == "dull")))
    actual = Counter((take["name"], take["start"]) for take in takes if take["name"].startswith("motifs/"))
    assert actual == Counter((f"motifs/{name}", cuts[i]["start"] + offset) for name, i, offset in expected)
    assert cuts[0]["duration"] == 240 and film["fps"] == 30
    for take in takes:
        assert 0 < take["speech_gain"] <= take["gain"] <= 1.
        assert 0 <= take["start"] and take["start"] + take["frames"] <= film["frames"]
        name = take["name"]
        if not name.startswith("motifs/"):
            continue
        x, rate = sf.read(CINEMA / "sound" / (name + ".ogg"))
        assert rate == 24000 and x.ndim == 1 and np.max(np.abs(x)) < 1.
        assert 0 <= take["frames"] * 800 - len(x) < 800, name
        if name in ("motifs/chimes", "motifs/contrast"):
            assert np.argmax(abs(x[:96])) == np.argmax(abs(x[10560:10656]))
        if name == "motifs/heel":
            for at in [0, 6720, 22080]:
                assert np.sqrt(np.mean(x[at:at + 240] ** 2)) > .1
        if name == "motifs/wrong_keys":
            assert len(x) == 8 * rate
            for frame, hz in zip((30, 50, 71, 142, 162, 183), (440, 554, 659) * 2):
                y = x[frame * 800:frame * 800 + 6000]
                assert abs(np.argmax(abs(np.fft.rfft(y * np.hanning(len(y)), rate))) - hz) < 2
    print(f"EBONY_FOLEY {len(expected)} 个新动作，{len(takes)} 条拟音")


if __name__ == "__main__":
    check()
