"""Silent decoded-file guard. Use the same offline dependencies as the render."""
from pathlib import Path
import numpy as np
import soundfile as sf

audio = Path(__file__).resolve().parents[2] / "game" / "audio"
clips = sorted(audio.glob("*.ogg"))
assert len(clips) == 26
for path in clips:
    x, rate = sf.read(path, dtype="float32", always_2d=True)
    assert rate == 32000 and np.isfinite(x).all(), path
    assert x.shape[1] == (2 if path.stem in ("wind", "nocturne") else 1), path
    peak = float(np.max(np.abs(x)))
    rms = float(np.sqrt(np.mean(x*x)))
    assert peak < .95 and rms > .008, path
    # Compare the boundary to ordinary changes in the surrounding second.
    delta = max(abs(x[0]-x[-1]))
    ends = np.concatenate([np.diff(x[:rate],axis=0), np.diff(x[-rate:],axis=0)])
    step = np.sqrt(np.mean(ends*ends))
    assert delta < max(.001, 4*step), path
    print(f"{path.stem:12} {len(x)/rate:6.2f} s  peak {peak:.4f}  rms {rms:.4f}  seam {delta:.5f}")
