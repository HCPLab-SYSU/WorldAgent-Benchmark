"""Offline GLB contract checks. No project assets are modified or emitted."""

import struct
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PEOPLE = ROOT / "game/art/people"
sys.path.insert(0, str(ROOT / "tools"))

from face.bind import attach, combine, split  # noqa: E402

EYES = ["blink", "gazeX", "gazeY"]
LEADS = {"detective", "pianist", "butler"}
COMPANY = {"writer", "merchant", "doctor", "nurse", "cook", "hunter", "gardener", "maid"}
MOUTH_AND_BROW = ["arch", "concern", "warm", "press", "open", "wide", "round", "soft"]


def portrait(doc):
    return next(mesh for mesh in doc["meshes"] if mesh.get("extras", {}).get("targetNames"))


class FaceBankTests(unittest.TestCase):
    def test_fitted_models(self):
        for role in sorted(LEADS | COMPANY):
            with self.subTest(role=role):
                source = (PEOPLE / (role + ".glb")).read_bytes()
                original, old = split(source)
                built = attach(role, source)
                doc, blob = split(built)
                self.assertEqual(old, blob[: len(old)])
                for key in ("nodes", "materials", "images"):
                    self.assertEqual(original[key], doc[key])
                self.assertEqual(attach(role, built), built)
                rig = (PEOPLE / (role + "_rig.glb")).read_bytes()
                self.assertEqual(attach(role, rig), rig)
                expected = EYES + (MOUTH_AND_BROW if role in LEADS else [])
                for data in [doc, split(rig)[0]]:
                    shape = portrait(data)
                    self.assertEqual(shape["extras"]["targetNames"], expected)
                    self.assertEqual(shape["weights"], [0.0] * len(expected))
                for prim in portrait(doc)["primitives"]:
                    count = doc["accessors"][prim["attributes"]["POSITION"]]["count"]
                    self.assertEqual(len(prim["targets"]), len(expected))
                    for target in prim["targets"]:
                        for attr in ("POSITION", "NORMAL"):
                            accessor = doc["accessors"][target[attr]]
                            self.assertEqual(accessor["count"], count)
                            if "sparse" not in accessor:
                                continue  # unanimated hat or trim on the same mesh
                            sparse = accessor["sparse"]
                            indices = doc["bufferViews"][sparse["indices"]["bufferView"]]
                            values = doc["bufferViews"][sparse["values"]["bufferView"]]
                            total = sparse["count"]
                            self.assertEqual(indices["byteLength"], 2 * total)
                            self.assertEqual(values["byteLength"], 12 * total)
                            self.assertEqual(indices["byteOffset"] % 4, 0)
                            self.assertEqual(values["byteOffset"] % 4, 0)
                            self.assertLessEqual(values["byteOffset"] + values["byteLength"], len(blob))
                            ids = struct.unpack_from(f"<{total}H", blob, indices["byteOffset"])
                            self.assertLess(ids[-1], count)
                            self.assertTrue(all(a < b for a, b in zip(ids, ids[1:])))

    def test_unsupported_faces_are_unchanged(self):
        for role in ("old_lady", "host"):
            source = (PEOPLE / (role + ".glb")).read_bytes()
            self.assertEqual(attach(role, source), source)

    def test_changed_uv_is_rejected_even_when_names_match(self):
        doc, blob = split((PEOPLE / "detective_rig.glb").read_bytes())
        head = portrait(doc)["primitives"][0]
        uv = doc["accessors"][head["attributes"]["TEXCOORD_0"]]
        view = doc["bufferViews"][uv["bufferView"]]
        start = view.get("byteOffset", 0) + uv.get("byteOffset", 0)
        struct.pack_into("<ff", blob, start, -1.0, -1.0)
        with self.assertRaisesRegex(ValueError, "Topology mismatch"):
            attach("detective", combine(doc, blob))

    def test_incomplete_existing_targets_are_rejected(self):
        doc, blob = split((PEOPLE / "pianist_rig.glb").read_bytes())
        portrait(doc)["primitives"][0]["targets"].pop()
        with self.assertRaisesRegex(ValueError, "Incomplete morph targets"):
            attach("pianist", combine(doc, blob))


if __name__ == "__main__":
    unittest.main()
