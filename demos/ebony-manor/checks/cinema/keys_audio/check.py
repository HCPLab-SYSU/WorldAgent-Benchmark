"""解码三音，校验落键、制音、悬空的第四音及配乐留白。可传入最终立体声母带。"""
import json
from pathlib import Path
import sys

import numpy as np
from scipy import signal

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/cinema/offline"))
from mix import FRAME, GAME, PER_FRAME, RATE, decode, score_envelope


def rms(x):
    return np.sqrt(np.mean(x ** 2))


def check(master=None):
    cinema = GAME / "cinema"
    film = json.loads((cinema / "cut.json").read_text(encoding="utf8"))
    music = json.loads((cinema / "mixing/arrangement.json").read_text(encoding="utf8"))
    level = score_envelope(music, film["frames"] * PER_FRAME + 1)
    for rest in music["rests"]:
        a, b, c, d = rest["frames"]
        assert -1 <= a < b < c < d <= film["frames"]
        # 同一段留白跨过切曲点时，放映机需能按两侧曲名取到同一条曲线。
        expected = {row["score"] for row in film["cuts"]
                    if row["start"] <= d and row["start"] + row["duration"] > a}
        assert expected == {r["score"] for r in music["rests"] if r["frames"] == rest["frames"]}, rest
        assert a < 0 or level[a * PER_FRAME] == 1.
        assert level[d * PER_FRAME] == 1.
        assert not level[b * PER_FRAME:c * PER_FRAME + 1].any()
    for index in (0, 7, 10, 11, 12, 21, 36, 40, 52, 57, 151, 173, 175, 176, 193, 205,
                  238, 319, 320, 333, 336, 337, 362, 363, 383, 384, 385, 404, 417, 418):
        cut = film["cuts"][index]
        assert not level[cut["start"] * PER_FRAME:(cut["start"] + cut["duration"]) * PER_FRAME].any(), index
    assert music["wind_stop"] == [film["cuts"][i]["start"] for i in (404, 405)]
    take = music["keys"]
    piano = decode(cinema / "music/keys.ogg", stereo=True)
    assert len(piano) == take["frames"] * FRAME
    x = piano.mean(axis=1)
    assert len(take["notes"]) == 3
    for (note, frame, hold, _), expected in zip(take["notes"], (440., 587.33, 659.26)):
        at = (frame - take["start"]) * FRAME
        end = at + hold * FRAME
        assert rms(x[at:at + 480]) > 3 * rms(x[at - 480:at])
        assert rms(x[end:end + 2400]) > 2 * rms(x[end + 9600:end + 12000]) > .0001
        y = x[at:end]
        spectrum = np.abs(np.fft.rfft(y * np.hanning(len(y)), n=RATE))
        assert abs(spectrum.argmax() - expected) < 2, note
        assert spectrum[523] < .02 * spectrum.max(), "出现第四个音"
        print(note, frame, "Hz", spectrum.argmax())
    assert rms(x[end + RATE // 2:]) < .006
    if master:
        # 中置对白左右等量。比较侧声道，测量三音在母带中的实际位置。
        import soundfile as sf
        pad = FRAME
        start = take["start"] * FRAME
        actual, rate = sf.read(master, start=start - pad, frames=len(piano) + 2 * pad)
        assert rate == RATE
        side = actual[:, 1] - actual[:, 0]
        ref = piano[:, 1] - piano[:, 0]
        corr = signal.correlate(side, ref, mode="valid", method="fft")
        lag = int(np.argmax(corr)) - pad
        match = np.corrcoef(side[pad:pad + len(ref)], ref)[0, 1]
        print("母带琴音偏移", lag, "采样，相关度", round(match, 4))
        assert abs(lag) <= 2 and match > .75


if __name__ == "__main__":
    check(*sys.argv[1:])
