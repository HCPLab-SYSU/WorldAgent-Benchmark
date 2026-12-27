"""Foundry mesh tools. Design in Y-up metres. Bake paint in a dry, local frame."""

from array import array
from functools import lru_cache
from math import sin, cos, tau
from random import Random

import bpy
from mathutils import Vector as V
from mathutils.bvhtree import BVHTree

X, Y, Z = V((1, 0, 0)), V((0, 1, 0)), V((0, 0, 1))


def circle(steps, start=0):
    for i in range(steps):
        a = start + tau * i / steps
        yield cos(a), sin(a)


def blender(v):
    return v[0], -v[2], v[1]


def assembly(label):
    node = bpy.data.objects.new(label, None)
    bpy.context.scene.collection.objects.link(node)
    return node


@lru_cache(maxsize=512)
def pigment(hexcode):
    def linear(c):
        s = (c & 255) / 255.0
        return s / 12.92 if s < .04045 else ((s + .055) / 1.055) ** 2.4
    return V((linear(hexcode >> 16), linear(hexcode >> 8), linear(hexcode)))


@lru_cache(maxsize=None)
def surface(lens):
    mat = bpy.data.materials.new("HarborIron" if lens is None else f"Glass{lens:06x}")
    mat.use_nodes = True
    shader = mat.node_tree.nodes.get("Principled BSDF")
    shader.inputs["Roughness"].default_value = .76 if lens is None else .33
    shader.inputs["Metallic"].default_value = .10 if lens is None else .02
    if lens is None:
        swatch = mat.node_tree.nodes.new("ShaderNodeVertexColor")
        swatch.layer_name = "Enamel"
        mat.node_tree.links.new(swatch.outputs[0], shader.inputs["Base Color"])
    else:
        swatch = (*pigment(lens), 1)
        shader.inputs["Base Color"].default_value = swatch
        shader.inputs["Emission Color"].default_value = swatch
        shader.inputs["Emission Strength"].default_value = 1.0
    return mat


def cast_paint(mesh, swatches, tree, tide):
    """Short-range occlusion, skylight and a broken brackish high-water mark.

    Accumulate on face corners. The lit side of a thin steel plate must not
    share its colour with the reverse face, even where they meet at a weld.
    """
    rgba = array("f")
    for face, shade in zip(mesh.polygons, swatches, strict=True):
        n, centre = face.normal, face.center
        side = n.orthogonal().normalized()
        tangent = n.cross(side)
        samples = [n, *(n * .54 + d * .84 for d in (side, -side, tangent, -tangent))]
        # A small cool cast on upward ledges, leaving scene lighting free to
        # set the direction of the actual sun. Blender's Z corresponds to Y.
        up = max(0, n.z)
        down = min(0, n.z)
        for vertex in face.vertices:
            p = mesh.vertices[vertex].co
            offset = p.lerp(centre, .055) + n * .0012
            hits = (tree.ray_cast(offset, ray, .42)[3] for ray in samples)
            closed = sum(1 - h / .42 for h in hits if h is not None) / len(samples)
            ambient = (1 - .73 * closed) * (1 + .3 * down)
            moisture = 0
            if tide:
                edge = .04 * sin(p.y * 7 + p.x * 2) + .03 * sin(p.x * 3 + p.y * 13)
                moisture = min(1, max(0, 1.18 - (p.z - edge) * .52))
            rgba.extend((shade.x * ambient * (1 + .10 * up) * (1 - .53 * moisture),
                         shade.y * ambient * (1 + .18 * up) * (1 - .36 * moisture),
                         shade.z * ambient * (1 + .31 * up) * (1 - .29 * moisture), 1.0))
    attr = mesh.color_attributes.new(name="Enamel", type="BYTE_COLOR", domain="CORNER")
    attr.data.foreach_set("color", rgba)


class Foundry:
    """One rigid assembly or moving element becomes a single glTF primitive."""

    def __init__(self, parent, name, origin=(0, 0, 0), *, lens=None, tide=False):
        self.parent, self.name = parent, name
        self.origin = V(origin)
        self.lens, self.tide = lens, tide
        self.rng = Random(name)
        self.vertices, self.polygons, self.swatches = [], [], []

    def __enter__(self):
        return self

    def __exit__(self, error, _value, _trace):
        if error is not None:
            return
        data = bpy.data.meshes.new(self.name)
        data.from_pydata(self.vertices, [], self.polygons)
        data.update()
        if self.lens is None:
            cast_paint(data, self.swatches, BVHTree.FromPolygons(self.vertices, self.polygons), self.tide)
        data.materials.append(surface(self.lens))
        obj = bpy.data.objects.new(self.name, data)
        obj.parent, obj.location = self.parent, blender(self.origin)
        bpy.context.scene.collection.objects.link(obj)

    def geometry(self, verts, polys, tint):
        start = len(self.vertices)
        self.vertices.extend(blender(V(p) - self.origin) for p in verts)
        tint = pigment(tint) * self.rng.uniform(.88, 1.13)
        for face in polys:
            self.polygons.append(tuple(start + n for n in face))
            self.swatches.append(tint * self.rng.uniform(.953, 1.048))

    def stamp(self, outline, vector, colour):
        """Extrude a convex outline. The forming direction sets the winding."""
        d = V(vector)
        rim = [V(p) for p in outline]
        if (rim[1] - rim[0]).cross(rim[2] - rim[1]).dot(d) < 0:
            rim.reverse()
        self.shell([rim, [p + d for p in rim]], colour)

    def shell(self, profiles, colour, *, loop=False):
        sides, rows = len(profiles[0]), len(profiles)
        faces = []
        for r in range(rows if loop else rows - 1):
            a = r * sides
            b = ((r + 1) % rows) * sides
            for i in range(sides):
                j = (i + 1) % sides
                faces.append((a + i, a + j, b + j, b + i))
        if not loop:
            faces.extend((range(sides - 1, -1, -1), range((rows - 1) * sides, rows * sides)))
        self.geometry([p for row in profiles for p in row], faces, colour)

    def plate(self, centre, size, colour):
        p = V(centre)
        a, b, c = (s * .5 for s in size)
        self.stamp([p + V((x, y, -c)) for x, y in ((-a,-b), (a,-b), (a,b), (-a,b))], 2*c*Z, colour)

    def girder(self, start, end, width, depth, colour, face=Z, taper=1.0):
        a, b = V(start), V(end)
        t = (b - a).normalized()
        side = t.cross(face).normalized()
        if side.length < .01:
            raise ValueError(f"Missing girder face direction for {start} to {end}")
        w, h = side * (.5 * width), side.cross(t) * (.5 * depth)
        corners = (-w-h, -w+h, w+h, w-h)
        self.shell([[a + e for e in corners], [b + e * taper for e in corners]], colour)

    def turn(self, centre, axis, section, colour, sides=16, *, loop=False):
        """Sweep the axial/radial section of a turning around a bearing."""
        centre = V(centre)
        n = axis.normalized()
        s = n.orthogonal().normalized()
        spoke = [s * c + n.cross(s) * d for c, d in circle(sides)]
        self.shell([[centre + n * x + v * r for v in spoke] for x, r in section], colour, loop=loop)

    def disc(self, centre, axis, radius, width, colour, sides=12):
        self.turn(centre, axis, [(-width / 2, radius), (width / 2, radius)], colour, sides)

    def bar(self, start, end, radius, colour, sides=7):
        a, b = V(start), V(end)
        self.disc((a + b) / 2, b - a, radius, (b - a).length, colour, sides)

    def line(self, points, radius, colour, sides=7):
        """Continuous elbow sections with a transported circular bore."""
        path = [V(p) for p in points]
        directions = [(b - a).normalized() for a, b in zip(path, path[1:])]
        tangent = directions[0]
        u = tangent.orthogonal().normalized()
        profiles = []
        for p, incoming, outgoing in zip(path, [directions[0], *directions], [*directions, directions[-1]]):
            cut = (incoming + outgoing).normalized()
            u = tangent.rotation_difference(cut) @ u
            tangent = cut
            v = cut.cross(u)
            drift = outgoing - incoming
            across = drift.normalized()
            stretch = 1 / cut.dot(incoming) - 1
            ring = []
            for c, s in circle(sides):
                d = u * c + v * s
                ring.append(p + (d + across * (d.dot(across) * stretch)) * radius)
            profiles.append(ring)
        self.shell(profiles, colour)

    def flecks(self, centre, along, across, amount, length, spread, palette):
        """Isolated, tapered strokes along a rubbed edge or a water stain."""
        for _ in range(amount):
            a = self.rng.uniform(-.45, .38)
            b = a + self.rng.uniform(.04, .191)
            thickness = self.rng.uniform(.11, .52) * spread
            p = V(centre) + across * self.rng.uniform(-spread, spread)
            self.geometry([p + along * (length * a),
                           p + along * (length * (a + .04)) - across * thickness,
                           p + along * (length * b),
                           p + along * (length * (.7 * a + .3 * b)) + across * (thickness * .3)],
                          [(0,1,2,3)], self.rng.choice(palette))
