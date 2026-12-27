"""第七章琴前的三次落键。使用与《窗上的霜》相同的钢琴、房间和立体声声像。"""
import json

import numpy as np
import soundfile as sf
from scipy import signal

from render import DEST, RATE, hz, piano, place, rms, room


def main():
    cinema = DEST.parent
    keys = json.loads((cinema / "mixing/arrangement.json").read_text(encoding="utf8"))["keys"]
    plan = json.loads((cinema / "cut.json").read_text(encoding="utf8"))
    fps = plan["fps"]
    first = next(row["start"] for row in plan["cuts"] if row["id"] == "07_013")
    assert [(note, frame - first, hold) for note, frame, hold, _ in keys["notes"]] == [
        ("A4", 76, 10), ("D5", 95, 10), ("E5", 115, 12)]
    rng = np.random.default_rng(7013)
    tape = np.zeros((round(keys["frames"] * RATE / fps), 2))
    for note, frame, hold, level in keys["notes"]:
        # 原琴弦模型在松键时带有制音毡回落的细响，余音送入同一个厅堂。
        sound = piano(rng, note, level, hold / fps)
        place(tape, (frame - keys["start"]) / fps, sound, -.13 + .25 * np.log2(hz(note) / 220))
    for side in range(2):
        tape[:, side] = room(tape[:, side], rng, decay=1.75, wet=.34)
    band = signal.butter(2, [46, 12200], "band", fs=RATE, output="sos")
    tape = signal.sosfilt(band, tape, axis=0)
    tape *= min(.085 / rms(tape), .70 / np.abs(tape).max())
    n = round(.28 * RATE)
    tape[-n:] *= np.cos(np.linspace(0, np.pi / 2, n))[:, None] ** 2
    with sf.SoundFile(DEST / "keys.ogg", "w", RATE, 2, subtype="VORBIS", compression_level=.56) as out:
        for i in range(0, len(tape), 4096):
            out.write(tape[i:i + 4096])
    print(f"keys.ogg {len(tape) / RATE:.2f} s  峰值 {np.abs(tape).max():.4f}  RMS {rms(tape):.4f}")


if __name__ == "__main__":
    main()
