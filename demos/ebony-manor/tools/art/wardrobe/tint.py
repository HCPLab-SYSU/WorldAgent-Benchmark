"""Make the period garments distinguishable without changing their authored UVs.

The hue of the original woven fabric separates it from contiguous white aprons,
linen, skin and leather. Multipliers stay on the mesh in vertex colour, so the
source image maps and their microsurface information remain intact.
"""

import numpy as np


def smooth(a, b, x):
    y = np.clip((x - a) / (b - a), 0, 1)
    return y * y * (3 - 2 * y)


def sample(mesh):
    albedo = next(
        n.image
        for n in mesh.materials[0].node_tree.nodes
        if n.type == "TEX_IMAGE" and n.image.colorspace_settings.name == "sRGB"
    )
    w, h = albedo.size
    buf = np.empty(w * h * 4, dtype="f")
    albedo.pixels.foreach_get(buf)
    uv = np.empty(len(mesh.loops) * 2, dtype="f")
    mesh.uv_layers.active.data.foreach_get("uv", uv)
    i, j = (uv.reshape((-1, 2)) * [w, h]).astype(int).T
    paint = buf.reshape((h, w, 4))[j % h, i % w, :3]
    p = np.empty(len(mesh.vertices) * 3, dtype="f")
    mesh.vertices.foreach_get("co", p)
    idx = np.empty(len(mesh.loops), dtype="i")
    mesh.loops.foreach_get("vertex_index", idx)
    return p.reshape((-1, 3))[idx], paint


def dye(body, role):
    """Bind-space vertex colours. Only dye garment colours, leaving props intact."""
    geom = body.data
    xyz, albedo = sample(geom)
    _, _, z = xyz.T
    r, g, b = albedo.T
    shade = np.ones((len(r), 4), dtype="f")

    def layer(mask, tint):
        a = mask[:, None].astype("f")
        shade[:, :3] *= (1 - a) + a * np.asarray(tint)

    cold = smooth(0.06, 0.16, b - r)
    brown = smooth(0.015, 0.09, r - g)
    pale = smooth(0.7, 0.90, np.minimum(np.minimum(r, g), b))
    if role == "doctor":
        # Original lapels remain white. Cool cobalt cloth underneath takes walnut dye.
        layer(cold, (0.21, 0.15, 0.108))
        layer(brown * smooth(0.008, 0.10, g - b) * (r > 0.46), (0.41, 0.279, 0.212))
        layer(pale, (1.0, 0.946, 0.832))
    elif role == "maid":
        fabric = (1 - pale) * (1 - brown) * smooth(0.0, 0.03, b - r) * smooth(0.30, 0.44, r)
        layer(fabric, (0.16, 0.21, 0.31))
        layer((1 - brown) * (1 - pale) * (z > 0.485) * smooth(0.02, 0.145, 0.75 - r), (0.65, 0.78, 1.0))
        layer(pale, (1.0, 0.955, 0.87))
    elif role == "nurse":
        uniform = smooth(0.39, 0.47, z) * (1.0 - brown)
        layer(uniform, (0.167, 0.424, 0.51))
        layer((1 - uniform) * pale, (0.88, 0.93, 0.94))
    elif role == "cook":
        layer(pale * (z > 1.03), (1.0, 0.897, 0.776))
        layer(pale * (z < 1.03), (0.941, 0.872, 0.778))
        layer((z < 0.50) * (1 - brown), (0.39, 0.38, 0.34))
    elif role == "old_lady":
        layer((1 - pale), (0.463, 0.52, 0.97))
    elif role == "host":
        neutral = 1 - smooth(0.04, 0.12, np.maximum.reduce([r, g, b]) - np.minimum.reduce([r, g, b]))
        suit = (1 - smooth(0.669, 0.797, r)) * neutral
        layer(suit, (0.255, 0.056, 0.090))
        layer(pale, (1.0, 0.910, 0.836))
    elif role == "gardener":
        layer((r > 0.57) * (b > 0.38) * (z > 0.65), (0.34, 0.48, 0.403))
    elif role == "hunter":
        layer(smooth(0.27, 0.38, r) * (1.0 - pale), (0.68, 0.65, 0.45))
        layer(pale, (1.0, 0.83, 0.619))
    elif role == "writer":
        purecoat = (r > 0.225) * (r < 0.66) * brown * (z > 0.85)
        layer(purecoat, (0.987, 0.50, 0.594))
        layer((z < 0.833) * (r < 0.49), (0.549, 0.568, 0.58))
    elif role == "merchant":
        # Cool the navy jacket slightly without tinting the exposed cuff.
        layer(cold, (0.96, 0.91, 0.88))
    for f in geom.polygons:
        if f.material_index != 0:
            shade[f.loop_start : f.loop_start + f.loop_total] = 1.0
    col = geom.color_attributes.new(name="Livery", type="BYTE_COLOR", domain="CORNER")
    col.data.foreach_set("color", shade.ravel())
    geom.color_attributes.active_color = col
    geom.update()
