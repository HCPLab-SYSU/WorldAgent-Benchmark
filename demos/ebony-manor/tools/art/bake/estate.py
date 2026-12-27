"""Bake all authored floor charts of the independent estate, no grounds or cast."""

import argparse
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
from hashlib import sha256
import json
from pathlib import Path
import time

import numpy as np
from PIL import Image

from bake import EmbreeScene, TriangleMesh, chart

PROJECT = Path(__file__).resolve().parents[3]

EXTENT = (-26, -16, 30, 37)
PPM = 64
GEOMETRY = {"wall", "floor", "objects", "glass"}
STRIDE = 24


def rooms(src: Path):
    parts = json.loads((src / "parts.json").read_text(encoding="utf-8-sig"))["parts"]
    binary = src / "blocks.bin"
    records = defaultdict(list)
    offset = 0
    for part in parts:
        n, i = part["vertices"], part["indexCount"]
        if n < 1 or i % 3:
            raise ValueError("Invalid triangle batch")
        if part["kind"] in GEOMETRY:
            records[part["room"]].append((part["kind"], n, i, offset))
        offset += n * STRIDE + i * 4
    if offset != binary.stat().st_size:
        raise ValueError("Mismatch between parts.json and blocks.bin")
    return records


def read_primitives(blob, layout):
    kind, n, i, offset = layout
    pos = np.ndarray(
        (n, 3), "<f4", buffer=blob, offset=offset, strides=(STRIDE, 4)
    ).copy()
    index = np.ndarray(
        (i // 3, 3), "<i4", buffer=blob, offset=offset + n * STRIDE
    ).copy()
    if not np.isfinite(pos).all() or index.min() < 0 or index.max() >= n:
        raise ValueError("Invalid vertex or triangle in room batch")
    return kind, pos, index


def bake_room(job):
    path, name, layout, samples, cache_dir, version = job
    blob = np.memmap(path, mode="r", dtype=np.uint8)
    low, high = EmbreeScene(), EmbreeScene()
    meshes = []
    digest = sha256()
    extent = None
    counts = defaultdict(int)
    for part in layout:
        kind, v, index = read_primitives(blob, part)
        digest.update(f"{kind},{v.shape[0]},{index.shape[0]}".encode())
        digest.update(v.tobytes())
        digest.update(index.tobytes())
        counts[kind] += len(index)
        if kind == "floor":
            if extent is not None:
                raise ValueError("Duplicate floor for " + name)
            extent = (*v[:, [0, 2]].min(0), *v[:, [0, 2]].max(0))
            extent = tuple(round(float(a) * PPM) / PPM for a in extent)
        # Include the raised 39 mm brass lily in the winter garden and the
        # woven rugs and their fringe. Wall mass and table legs occlude.
        mask = v[index, 1].max(1) < 0.041
        if kind in ("floor", "objects") and np.any(mask):
            meshes.append(TriangleMesh(low, v, index[mask]))
        meshes.append(TriangleMesh(high, v, index))
    if extent is None:
        raise ValueError("Missing receiver plane for " + name)
    entry = dict(bounds=extent, counts=dict(counts), geometry=digest.hexdigest())
    cache = (
        cache_dir / (digest.hexdigest() + f"-{samples}-{version}.png")
        if cache_dir
        else None
    )
    if cache and cache.is_file():
        print(f"{name:12} reused chart", flush=True)
        with Image.open(cache) as stored:
            return name, entry, np.asarray(stored)
    t = time.monotonic()
    image = chart((low, high, meshes), PPM, samples, 8432, extent, False, probe=0.044)
    buf = np.rint(image * 255).astype(np.uint8)
    print(
        f"{name:12} {buf.shape[1]} x {buf.shape[0]}, AO mean {image.mean():.3f}, {counts['objects']} object tris, {time.monotonic() - t:.1f}s",
        flush=True,
    )
    if cache:
        Image.fromarray(buf).save(cache)
    return name, entry, buf


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=PROJECT / "tools" / "art" / "estate" / "scratch")
    parser.add_argument("--samples", type=int, default=128)
    parser.add_argument("--jobs", type=int, default=3)
    parser.add_argument("--out", type=Path, default=PROJECT / "game" / "art" / "finish" / "estate-ao.png")
    parser.add_argument("--skip", nargs="*", default=[])
    parser.add_argument("--manifest", type=Path)
    parser.add_argument(
        "--charts",
        type=Path,
        help="Reuse identical room charts after small changes to the architecture.",
    )
    args = parser.parse_args()
    if args.samples < 4 or args.samples & (args.samples - 1):
        parser.error("Choose a power of two, minimum 4")
    t = time.monotonic()
    src = args.source
    records = rooms(src)
    names = sorted(set(records) - set(args.skip) - {"salon"})  # The upper floor is a separate GLB.
    if not names:
        raise ValueError("No interior floor geometry found")
    if args.charts:
        args.charts.mkdir(parents=True, exist_ok=True)
    source = Path(__file__)
    version = sha256(
        source.read_bytes() + source.with_name("bake.py").read_bytes()
    ).hexdigest()[:12]
    jobs = [
        (src / "blocks.bin", name, records[name], args.samples, args.charts, version)
        for name in names
    ]
    x0, z0, x1, z1 = EXTENT
    out = np.full(((z1 - z0) * PPM, (x1 - x0) * PPM), 255, np.uint8)
    placed = np.zeros_like(out, bool)
    manifest = dict(extent=EXTENT, ppm=PPM, spp=args.samples, rooms={})
    with ProcessPoolExecutor(max_workers=args.jobs) as pool:
        for name, entry, img in pool.map(bake_room, jobs):
            manifest["rooms"][name] = entry
            xmin, zmin, xmax, zmax = entry["bounds"]
            x = round((xmin - x0) * PPM)
            y = round((zmin - z0) * PPM)
            w = round((xmax - xmin) * PPM)
            h = round((zmax - zmin) * PPM)
            sub = np.s_[y : y + h, x : x + w]
            if out[sub].shape != img.shape or placed[sub].any() or x < 0 or y < 0:
                raise ValueError(f"Out of bounds or overlap in {name}")
            placed[sub] = True
            out[sub] = img
    args.out.parent.mkdir(exist_ok=True, parents=True)
    Image.fromarray(out).save(args.out, compress_level=8)
    if args.manifest:
        manifest["source"] = version
        manifest["sha256"] = sha256(args.out.read_bytes()).hexdigest()
        args.manifest.write_text(json.dumps(manifest, indent=2), encoding="utf8")
    print(
        f"Wrote {len(jobs)} rooms, {placed.sum()} floor samples at {args.samples} spp in {time.monotonic() - t:.1f}s."
    )


if __name__ == "__main__":
    main()
