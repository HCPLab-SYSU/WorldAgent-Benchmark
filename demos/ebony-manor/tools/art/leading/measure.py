"""Measure cross sections and the front of the original torso and head in bind space."""

from kit import Source


def measurements(name):
    doc = Source(name)
    for i in range(2):
        pts = doc.positions(i)
        print(name, i, len(pts))
        for h in (
            [
                0.86,
                0.94,
                1.0,
                1.043,
                1.07,
                1.1,
                1.12,
                1.15,
                1.18,
                1.22,
                1.27,
                1.32,
                1.38,
                1.42,
                1.47,
                1.5,
                1.55,
                1.59,
                1.61,
            ]
            if i == 0
            else [1.57, 1.58, 1.6, 1.61, 1.62, 1.63, 1.64, 1.65, 1.66, 1.68, 1.7]
        ):
            a = pts[abs(pts[:, 1] - h) < 0.008]
            if not len(a):
                continue
            print(
                "%.3f  " % h,
                "  ".join("%.3f" % k for k in [*a.min(0)[[0, 2]], *a.max(0)[[0, 2]]]),
                "front",
                [
                    (float(x), round(float(b.max()), 3))
                    for x in [-0.12, -0.08, -0.04, 0, 0.04, 0.08, 0.12]
                    if len(b := a[abs(a[:, 0] - (x + (0.13 if name == "butler" else 0.0))) < 0.014, 2])
                ],
            )


if __name__ == "__main__":
    import sys

    for actor in sys.argv[1:]:
        measurements(actor)
