"""Floor-visibility chart shared by the native room baker."""
from __future__ import annotations

import math
import numpy as np
from scipy.ndimage import gaussian_filter
from scipy.stats import qmc
from embreex.mesh_construction import TriangleMesh
from embreex.rtcore_scene import EmbreeScene


def chart(acceleration, ppm, samples, seed, extent, verbose=True, probe=0.032):
    floor, scene, _ = acceleration
    xmin, zmin, xmax, zmax = extent
    nz, nx = round((zmax - zmin) * ppm), round((xmax - xmin) * ppm)
    positions = np.empty((nz, nx, 3), np.float32)
    positions[:, :, 0] = (np.arange(nx) + 0.5) / ppm + xmin
    positions[:, :, 2] = (np.arange(nz)[:, None] + 0.5) / ppm + zmin
    if verbose:
        print(f"Floor {nx} × {nz}, {samples} spp", flush=True)
    # Use one ray packet from each subpixel. This avoids sampling the carpet
    # fringe and metal inlay at a single phase of their fine repeating geometry.
    sub = 4 if samples >= 64 else 2 if samples >= 4 else 1
    chunk = samples // (sub * sub)
    # Interleaved 4x4 tiles give adjacent samples different low-discrepancy
    # subsequences without sending unrelated ray directions through the BVH.
    step = 4
    area = np.zeros((nz, nx), np.float32)
    contact = np.zeros_like(area)
    for index in range(step * step):
        j, i = divmod(index, step)
        origins = np.ascontiguousarray(positions[j::step, i::step].reshape(-1, 3))
        # Cosine-weighted hemisphere about the +Y axis.
        uv = qmc.Sobol(2, scramble=True, seed=seed + index).random_base2(
            int(math.log2(samples))
        )
        radius = np.sqrt(uv[:, 0])
        phi = uv[:, 1] * math.tau
        directions = np.column_stack(
            (radius * np.cos(phi), np.sqrt(1 - uv[:, 0]), radius * np.sin(phi))
        ).astype(np.float32)
        broad = np.zeros(len(origins), np.float32)
        near = np.zeros_like(broad)
        # Compact radial support for local darkening only. Nearby blockers
        # contribute at both scales; far objects never force dark floors.
        for slot in range(sub * sub):
            u, v = divmod(slot, sub)
            pts = origins.copy()
            pts[:, 0] += ((u + 0.5) / sub - 0.5) / ppm
            pts[:, 2] += ((v + 0.5) / sub - 0.5) / ppm
            pts[:, 1] = probe
            depth = floor.run(pts, np.array([[0, -1, 0]], np.float32), query="DISTANCE")
            pts[:, 1] = np.maximum(probe - depth, -0.001) + 0.00055
            for vector in directions[slot * chunk : (slot + 1) * chunk]:
                d = scene.run(pts, vector[None], query="DISTANCE", dists=3.0)
                t = np.minimum(d, 3.0)
                broad += (1 - t / 3.0) ** 2
                near += np.maximum(1 - t / 0.42, 0.0) ** 2
        shape = area[j::step, i::step].shape
        area[j::step, i::step] = broad.reshape(shape) / samples
        contact[j::step, i::step] = near.reshape(shape) / samples
        if verbose and index % 4 == 3:
            print(f"{index + 1}/16 tile sets", flush=True)

    broad = gaussian_filter(area, max(1.15, ppm * 0.012))
    close = gaussian_filter(contact, max(0.62, ppm * 0.0045))
    shadow = np.minimum(1, 0.79 * broad + 0.21 * close)
    return np.clip(1 - shadow, 0, 1)
