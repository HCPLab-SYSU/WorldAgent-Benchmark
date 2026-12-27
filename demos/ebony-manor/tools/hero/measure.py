"""Optional quantitative art reference for loaded walking. No network access.

Utah MeLLO, © 2025 Nathaniel G. Luttmer, Nathan I. Baum,
Josue Flores-Gonzalez, John M. Hollerbach and Mark A. Minor.
CC BY 4.0 https://creativecommons.org/licenses/by/4.0/
https://github.com/nluttmer1/MeLLO-Data-Library/tree/ea82019e6093b85311b2c5e4865760a5d0945ce6
This program computes aggregate excursions and peak phases; no marker
trajectories are copied into the game. See README.md for sample selection.
"""

import argparse
import csv
from pathlib import Path
import numpy as np


def read(path):
    with path.open(encoding="utf-8-sig") as f:
        rows = list(csv.reader(f))
    labels = [s.split(":")[-1] for s in rows[2][2::3]]
    xyz = np.array([[float(s) if s else np.nan for s in row[2:]] for row in rows[5:] if row]) * 0.001
    for a in xyz.T:
        ok = np.flatnonzero(np.isfinite(a))
        if len(ok) > 0.9 * len(a):
            a[:] = np.interp(np.arange(len(a)), ok, a[ok])
    return {name: xyz[:, 3 * i : 3 * i + 3] for i, name in enumerate(labels) if name}, float(rows[1][0])


def cycles(path):
    m, hz = read(path)

    def avg(*args):
        return np.mean([m[k] for k in args], axis=0)

    hip = avg("LASI", "RASI", "LPSI", "RPSI")
    direction = np.polyfit(np.arange(len(hip)), hip[:, :2], 1)[0]
    direction /= np.linalg.norm(direction)
    forward = lambda p: p[:, :2] @ direction
    side = lambda p: p[:, :2] @ np.array([direction[1], -direction[0]])
    # Maximum pelvis-relative heel reach is a reproducible alignment proxy,
    # not a contact sensor. Retain only near-floor peaks separated by a stride.
    heel = forward(m["RHEE"] - hip)
    high = [
        i
        for i in range(2, len(heel) - 2)
        if heel[i] > 0.09
        and heel[i] == max(heel[i - 2 : i + 3])
        and m["RHEE"][i, 2] < np.nanmin(m["RHEE"][:, 2]) + 0.067
    ]
    head = avg("LFHD", "RFHD", "LBHD", "RBHD")
    wrist_r = avg("RWRA", "RWRB")
    wrist_l = avg("LWRA", "LWRB")
    fc = m["BCFT"] - m["BCBTT"]
    toe = m["RTOE"] - m["RHEE"]
    shoulder = m["RSHO"] - m["LSHO"]
    elbow_r = m["RELB"]
    elbow_l = m["LELB"]

    def pitch(p):
        return np.degrees(np.arctan2(-p[:, 2], forward(p)))

    def swing(p):
        return np.degrees(np.arctan2(forward(p), -p[:, 2]))

    series = {
        "Pelvis lift (m)": hip[:, 2],
        "Head lift (m)": head[:, 2],
        "Head lateral (m)": side(head),
        "Pelvis lateral (m)": side(hip),
        "L wrist (m)": forward(wrist_l - hip),
        "R wrist (m)": forward(wrist_r - hip),
        "Case centre (m)": forward(avg("BCFT", "BCBTT", "BCBF", "BCBB") - hip),
        "R ankle lift (m)": m["RANK"][:, 2],
        "R ankle reach (m)": forward(m["RANK"] - hip),
        "R heel lift (m)": m["RHEE"][:, 2],
        "R toe lift (m)": m["RTOE"][:, 2],
        "R shoe pitch": pitch(toe),
        "Case pitch": pitch(fc),
        "Shoulder yaw": np.degrees(np.arctan2(forward(shoulder), side(shoulder))),
        "R forearm": swing(wrist_r - elbow_r),
        "L forearm": swing(wrist_l - elbow_l),
        "R upper arm": swing(elbow_r - m["RSHO"]),
        "L upper arm": swing(elbow_l - m["LSHO"]),
    }
    for i, j in zip(high, high[1:]):
        sec = (j - i) / hz
        size = forward(hip)[j] - forward(hip)[i]
        if not (0.72 < sec < 1.62 and 0.85 < size < 2.12):
            continue
        points = np.linspace(0, j - i, 100, endpoint=False)
        window = {}
        for name, val in series.items():
            q = val[i : j + 1].copy()
            if not np.all(np.isfinite(q)):
                continue
            if "lateral" in name:
                q -= np.linspace(q[0], q[-1], len(q))
            signal = np.interp(points, np.arange(len(q)), q)
            window[name] = signal - np.mean(signal)
        yield [sec, size, size / sec], window


def summary(source):
    stats = []
    signals = {}
    for f in sorted(source.glob("Subject * Briefcase *.csv")):
        for t, w in cycles(f):
            stats.append(t)
            for name, value in w.items():
                signals.setdefault(name, []).append(value)
    if not stats:
        raise ValueError("No qualifying strides in the supplied folder")
    print(len(stats), "cycles. Median period, stride length and speed", np.median(stats, axis=0))
    for key, a in signals.items():
        scene = np.median(a, axis=0)
        print(
            f"{key:21s} n={len(a):2d} excursion={np.median(np.ptp(a,axis=1)):7.4f}",
            f"phase min/max={scene.argmin():2d}/{scene.argmax():2d}",
            np.round(scene[::10], 3),
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=Path)
    summary(parser.parse_args().source)
