"""Cut the crew's skin, clothing and equipment directly into skinned facets.

Coordinates in this module are millimetres. X points towards the bow, Y to
the wearer's left and Z upwards. All paint is local to the surface. Light,
cast shadows, exposure and fog belong to the scene in the viewer.
"""

from collections import defaultdict
from dataclasses import dataclass
from functools import lru_cache
from math import cos, sin, sqrt, tau

import bpy
from mathutils import Vector
from mathutils.bvhtree import BVHTree


@dataclass(frozen=True)
class Person:
    coat: str
    inset: str
    pants: str
    scarf: str
    skin: str
    hair: str
    breadth: float
    depth: float
    jaw: float
    crown: float
    hem: int
    boot: int


# Silhouette, jaw, volume of clothing and cut of the jacket vary separately.
PEOPLE = {
    "medic":       Person("b9b19a", "555e54", "3c464a", "794436", "bc8568", "352e2a", .91, .92, .90, .99, 795, 207),
    "engineer":    Person("9c713c", "463e33", "3b3c36", "3a4443", "9d6647", "3b312a", 1.08, 1.12, 1.05, .99, 897, 303),
    "father":      Person("485261", "282e37", "483f39", "864538", "b07e63", "51463b", 1.03, 1.07, 1.02, 1.04, 819, 179),
    "child":       Person("945039", "533b38", "464552", "ac8958", "c28d72", "433028", .86, .90, .91, 1.20, 786, 244),
    "skipper":     Person("2e4149", "212c34", "3a3d43", "797f75", "b08168", "342c28", .95, .98, .93, 1.01, 848, 252),
    "boatswain":   Person("40525a", "293639", "323e45", "685447", "905a42", "302927", 1.05, 1.06, 1.00, 1.02, 889, 340),
    "dispatcher":  Person("506057", "29373b", "3b3835", "926e43", "b58367", "604234", .94, .92, .94, .98, 815, 190),
    "inlet_guard": Person("535447", "323735", "34383a", "605849", "a66a51", "73665c", .98, 1.01, 1.03, 1.06, 770, 355),
}

INK = "24272a"
BOOT = "353332"
HEMP = "8f7a56"
LEATHER = "5b4030"
PATINA = "4a605d"
IVORY = "c6bca3"
IRON = "4c5353"
RUST = "a65b36"
RIM = "937651"


@lru_cache(maxsize=None)
def dye(hex_colour):
    def luma(v):
        x = v / 255
        return ((x + .055) / 1.055) ** 2.4 if x > .04045 else x / 12.92
    return tuple(luma(v) for v in bytes.fromhex(hex_colour))


def mix(a, b, f):
    return tuple(x * (1 - f) + y * f for x, y in zip(a, b))


def fade(low, high, t):
    f = min(1, max(0, (t - low) / (high - low)))
    return f * f * (3 - 2 * f)


def share(first, second, f):
    return {first: 1 - f, second: f}


def coat_weights(p):
    _, y, z = p
    if z < 982:
        spread = fade(-48, 48, y)
        follow = .80 * fade(982, 848, z)
        return {"Pelvis": 1 - follow, "ThighL": follow * spread, "ThighR": follow * (1 - spread)}
    if z < 1100:
        return share("Pelvis", "Waist", fade(982, 1100, z))
    return share("Waist", "Chest", fade(1110, 1285, z))


class Cloth:
    """Topology and weights are assigned together at each pattern vertex."""

    def __init__(self, role):
        self.role = role
        self.person = PEOPLE[role]
        self.xyz = []
        self.colours = []
        self.polys = []
        self.weights = defaultdict(list)

    def vertex(self, p, bone, colour, value):
        n = len(self.xyz)
        binding = {bone: 1} if isinstance(bone, str) else bone(p)
        for joint, w in binding.items():
            if w > .0001:
                self.weights[joint, round(w, 4)].append(n)
        self.xyz.append(tuple(v * .001 for v in p))
        base = dye(colour) if isinstance(colour, str) else colour
        self.colours.append((*[min(1, x * value) for x in base], 1))
        return n

    def face(self, points, reverse=False):
        self.polys.append(tuple(reversed(points)) if reverse else tuple(points))

    def swatch(self, bone, colour, points, shades=None, rev=False):
        self.face([self.vertex(p, bone, colour, shades[i] if shades else 1)
                   for i, p in enumerate(points)], rev)

    def stitch(self, bone, colour, rows, *, closed=True, caps=True, rev=False):
        """Each row is a contour of (point, dye multiplier) pairs."""
        previous = None
        for row in rows:
            current = [self.vertex(p, bone, colour, shade) for p, shade in row]
            count = len(current)
            if previous is not None:
                for i in range(count if closed else count - 1):
                    j = (i + 1) % count
                    self.face([previous[i], previous[j], current[j], current[i]], rev)
            elif caps and closed:
                self.face(current, not rev)
            previous = current
        if caps and closed:
            self.face(previous, rev)

    def cut(self, bone, colour, patterns, *, flank=1, contour=None, wear=0):
        """Contours follow the grain of fabric. Two tilts pull a fold across it.

        Each pattern row gives height, centre X/Y, radii X/Y, local tone,
        and optionally the height delta across X and across Y.
        """
        contours = []
        for j, row in enumerate(patterns):
            z, x, y, rx, ry, value = row[:6]
            slope, roll = (*row[6:], 0, 0)[:2]
            section = []
            for i, (a, b) in enumerate(contour or SLEEVE):
                skew = wear * sin(i * 7.34 + 4.77 * j + flank)
                position = (x + a * (rx + skew), flank * (y + b * (ry + skew)),
                            z + a * slope + b * roll + .7 * skew)
                section.append((position, value * (1 + .018 * skew)))
            contours.append(section)
        self.stitch(bone, colour, contours, rev=flank < 0)
        return contours

    def fold(self, bone, colour, path, normal, widths, depth=4):
        """A tapered crease from the actual panel edges, with one lit lip."""
        rows = []
        points = [Vector(p) for p in path]
        outward = Vector(normal).normalized()
        for i, p in enumerate(points):
            run = points[min(len(points)-1, i+1)] - points[max(0, i-1)]
            side = run.cross(outward).normalized()
            w = widths[i]
            ridge = p + min(depth, w*.6)*outward
            rows.append([(p - w*side, .48), (ridge, 1.34), (p + .55*w*side, .91)])
        self.stitch(bone, colour, rows, closed=False)

    def line(self, bone, colour, path, radius, n=5):
        sections = []
        points = list(map(Vector, path))
        normal = (points[1] - points[0]).orthogonal()
        for i, p in enumerate(points):
            along = (points[min(i + 1, len(path) - 1)] - points[max(0, i - 1)]).normalized()
            normal = (normal - normal.dot(along) * along).normalized()
            side = along.cross(normal)
            r = radius[i] if isinstance(radius, (list, tuple)) else radius
            sections.append([(p + r * (cos(tau * k / n) * normal + sin(tau * k / n) * side),
                              .95 + .12 * cos(tau * k / n)) for k in range(n)])
        self.stitch(bone, colour, sections)

    def band(self, bone, colour, path, width, across=(0, 1, 0), thick=3):
        """Leather straps, hair wisps and piping, with their own narrow edge."""
        sections = []
        points = list(map(Vector, path))
        for i, p in enumerate(points):
            w = width[i] if isinstance(width, (list, tuple)) else width
            run = (points[min(i + 1, len(path) - 1)] - points[max(i - 1, 0)]).normalized()
            out = Vector(across).cross(run).normalized()
            edge = run.cross(out) * (w / 2)
            sections.append([(p + edge + thick * out, 1.12), (p - edge + thick * out, .92),
                             (p - edge - thick * out, .69), (p + edge - thick * out, .74)])
        self.stitch(bone, colour, sections, rev=True)

    def bake(self, data):
        """Soft, short-range occlusion under seams and folded cloth."""
        tree = BVHTree.FromPolygons(self.xyz, self.polys)
        samples = []
        for i in range(16):
            f = (i+.5) / 16
            angle = i * 2.39996323
            samples.append((cos(angle)*sqrt(f), sin(angle)*sqrt(f), sqrt(1-f)))
        paint = data.color_attributes.new(name="Oil", type="BYTE_COLOR", domain="POINT")
        for vertex, rgba, original in zip(data.vertices, paint.data, self.colours):
            n = vertex.normal
            u = n.orthogonal().normalized()
            v = n.cross(u)
            start = vertex.co + n * .0009
            occluded = 0
            for x, y, z in samples:
                distance = tree.ray_cast(start, x*u + y*v + z*n, .088)[3]
                if distance is not None:
                    occluded += 1 - distance/.088
            shadow = occluded / len(samples)
            rgba.color = (original[0]*(1-.55*shadow), original[1]*(1-.47*shadow),
                          original[2]*(1-.36*shadow), 1)

    def finish(self, rig, material):
        name = "Role_" + self.role
        data = bpy.data.meshes.new(name)
        data.from_pydata(self.xyz, [], self.polys)
        data.update()
        self.bake(data)
        obj = bpy.data.objects.new(name, data)
        bpy.context.collection.objects.link(obj)
        obj.parent = rig
        data.materials.append(material)
        for (bone, weight), indices in self.weights.items():
            group = obj.vertex_groups.get(bone) or obj.vertex_groups.new(name=bone)
            group.add(indices, weight, "REPLACE")
        obj.modifiers.new("Rig", "ARMATURE").object = rig


# Deliberately non-circular sections. The sleeve crease rolls around the ulna.
SLEEVE = ((.92, -.45), (1, .17), (.69, .76), (.12, 1), (-.57, .86),
          (-.96, .39), (-.9, -.39), (-.50, -.83), (.14, -.99), (.64, -.79))
FRONT = ((1, -.055), (1, .15), (.89, .53), (.65, .82), (.20, 1), (-.39, .96),
         (-.83, .75), (-.96, .36), (-1, .04), (-.98, -.37), (-.77, -.78),
         (-.27, -.99), (.26, -.98), (.69, -.81), (.92, -.50), (.975, -.18))
SHOE = ((1, -.20), (.99, .32), (.80, .88), (.28, 1), (-.14, .77),
        (-.77, .86), (-.98, .59), (-1, -.56), (-.78, -.82),
        (-.18, -.77), (.41, -.99), (.77, -.84))
STRAP = ((1, -.76), (1, .78), (.63, 1), (-.8, 1),
         (-1, .65), (-1, -.78), (-.65, -.99), (.68, -.99))


# One side of a head, from the centre line of the face over the zygoma,
# ear and occiput to the nape. Rows follow features, not latitude circles.
# The first triple is the chin. Values at the eyes describe the recessed
# orbit. The lids bridge that hollow separately.
SKULL = (
    ((92,0,0),(90,11,0),(85,19,1),(74,32,4),(51,47,10),(28,55,17),(4,56,24),(-18,49,31),(-32,41,36),(-44,27,37),(-47,0,39)),
    ((96,0,12),(94,12,13),(88,22,16),(79,33,20),(62,48,26),(36,59,32),(10,62,37),(-12,55,39),(-38,51,45),(-51,32,48),(-57,0,46)),
    ((89,0,27),(89,12,27),(87,21,29),(83,34,34),(66,50,42),(38,61,46),(10,65,52),(-16,62,54),(-43,57,56),(-65,41,58),(-72,0,56)),
    ((98,0,43),(96,12,42),(92,22,42),(83,35,45),(66,51,54),(46,62,61),(13,66,65),(-16,67,69),(-50,62,66),(-76,43,73),(-87,0,71)),
    ((96,0,62),(95,12,60),(92,21,59),(85,34,64),(75,52,70),(55,65,74),(23,72,80),(-14,69,82),(-58,66,84),(-85,45,88),(-100,0,86)),
    ((120,0,70),(108,10,69),(97,18,69),(90,31,76),(78,49,84),(60,65,90),(28,73,94),(-8,72,95),(-56,71,105),(-92,46,109),(-104,0,105)),
    ((126,0,79),(109,10,80),(94,17,82),(92,31,86),(83,49,92),(60,65,99),(28,73,102),(-8,72,104),(-56,72,121),(-94,46,126),(-106,0,122)),
    ((117,0,89),(100,9,90),(89,18,95),(87,32,100),(79,49,104),(59,64,107),(29,71,112),(-6,73,118),(-56,73,138),(-92,48,142),(-105,0,140)),
    ((103,0,107),(92,10,106),(83,18,108),(79,32,110),(73,48,111),(56,62,114),(28,70,121),(-4,74,131),(-52,73,155),(-89,49,159),(-103,0,158)),
    ((99,0,119),(93,10,117),(87,18,118),(84,33,120),(76,48,121),(59,63,121),(30,71,129),(-5,75,143),(-49,71,172),(-81,50,180),(-95,0,177)),
    ((101,0,129),(99,12,131),(97,19,132),(95,33,134),(88,49,132),(68,64,130),(34,72,139),(-3,75,154),(-43,71,188),(-71,47,195),(-84,0,195)),
    ((96,0,150),(96,12,151),(94,20,152),(92,33,152),(84,49,153),(66,63,154),(34,74,163),(-4,75,175),(-36,64,200),(-58,44,211),(-68,0,210)),
    ((89,0,177),(88,12,179),(86,21,180),(82,33,181),(75,48,181),(60,62,180),(31,71,186),(-5,69,193),(-28,55,214),(-43,36,221),(-48,0,222)),
    ((74,0,199),(73,11,199),(72,18,200),(68,29,201),(62,42,201),(49,54,202),(26,59,205),(-2,56,211),(-23,43,223),(-31,27,229),(-32,0,229)),
    ((49,0,218),(47,9,219),(45,15,220),(40,24,221),(35,31,222),(23,38,224),(13,39,226),(-1,35,229),(-12,25,231),(-16,14,232),(-15,0,232)),
)


def head(m):
    u, role = m.person, m.role
    youthful = role in ("child", "medic", "skipper", "dispatcher")
    child = role == "child"
    width = (1.24 if child else .985) * (.965 if youthful else 1.04)
    scale = u.crown
    chin = 1544 if youthful else 1538
    nose = {"child": .52, "medic": .72, "engineer": .80, "skipper": .76,
            "boatswain": .89, "dispatcher": .92}.get(role, 1.0)
    brow = (.85 if youthful else 1.14)

    def fit(p, s=1):
        x, y, z = p
        # Transform centred on the jaw joint so the neck stays attached.
        cheek = u.jaw + (1 - u.jaw) * fade(35, 100, z)
        x -= max(0, x-93) * (1-nose) * fade(55, 73, z) * fade(119, 90, z)
        # A child has a shorter lower face and a fuller arc under the eyes.
        if youthful:
            x += (6 if child else 3) * fade(20, 80, z) * fade(117, 75, z) * fade(12, 39, y)
            x -= (11 if child else 5) * fade(35, 90, x) * fade(65, 2, z)
            z *= 1 - (.245 if child else .05) * min(1, 111 / max(1, z))
            if child:
                y *= 1 + .075 * fade(20, 55, z) * fade(103, 75, z)
        if role == "dispatcher":
            y *= 1.035
            x -= 3 * fade(50, 90, x) * fade(110, 60, z)
        if role == "engineer":
            y *= 1 + .075 * fade(90, 45, z)
        return (13 + x * scale, s * y * width * cheek, chin + z * scale)

    darkness = (.60, .80, .84, .96, .85, .79, .97, 1.01, .68, .57, .98, 1.05, .95, .8, .76)
    m.cut("Neck", u.skin, [
        (1424, -15, 0, 86, 71, .45, 15), (1478, -5, 0, 66, 56, .65, 9),
        (1532, 14, 0, 53, 52, .62, 5), (1584, 11, 0, 62, 52, .45, -4),
        (1620, 8, 0, 64, 55, .31),
    ])
    for side in (-1, 1):
        def patch(colour, pts, shades=None):
            m.swatch("Head", colour, [fit(p, side) for p in pts], shades, rev=side < 0)

        def stroke(colour, pts, radius):
            m.line("Head", colour, [fit(p, side) for p in pts], radius, n=4)

        face = []
        for j, row in enumerate(SKULL):
            region = []
            for i, p in enumerate(row):
                tone = darkness[j] if i <= 4 else .88 if i == 5 else .73
                if i == 0 and j in (7, 8, 9):
                    tone = 1.08
                if i in (3, 4, 5) and j in (5, 6):
                    tone = 1.04
                region.append((fit(p, side), tone))
            face.append(region)
        m.stitch("Head", u.skin, face, closed=False, rev=side < 0)
        for i, p in enumerate(SKULL[0][1:]):
            patch(u.skin, ((23, 0, 10), p, SKULL[0][i]), [.34, .47, .58])
        # Sternocleidomastoid disappearing beneath the angle of the jaw.
        m.band("Neck", u.skin, [(6, 48 * side, 1604), (32, 50 * side, 1532),
                               (51, 25 * side, 1472)], [6, 16, 8], thick=2.5)
        ear = [(14,66,66), (8,77,63), (-5,82,70), (-14,86,105),
               (-7,84,121), (7,76,119), (12,70,104)]
        cap = (-2, 80, 92)
        for i, p in enumerate(ear):
            patch(u.skin, (cap, p, ear[(i + 1) % len(ear)]), [.64, 1.05, .89])
        stroke(u.skin, (ear[2], ear[3], ear[4], ear[5]), [2, 4, 3, 1])
        # Upper and lower lids enclose a thin, shadowed sclera. The top lid
        # clips the iris. The shape stays readable without a painted outline.
        h = 1.8 if child else .7 if youthful else -.22
        a, b, c = (89,16,108), (91,29,114+h), (80,48,111)
        patch("bfa890", (a, (90,28,104-h), (87,38,105-h), c,
                         (86,40,114+h), b), [.64, .81, .76, .72, .46, .53])
        patch("372e29", ((93,26,112), (92,27,105-h), (90,35,105-h),
                         (89,37,113+h), (94,30,115+h)))
        patch("96846d", ((94,29,111), (94,31,111), (95,29,113)))
        stroke("3d302a", (a, b, (86,40,114+h), c), [.75, 1.2, 1.3, .6])
        stroke("8c614b", ((89,19,105), (91,29,103-h), (86,40,104-h), c), [.3, .8, .9, .3])
        stroke(u.hair, ((98,14,127), (97,29,130), (91,44,131), (75,57,127)),
               [2 * brow, 4.4 * brow, 3.2 * brow, .9])
        patch("6a4436", ((108,5,67), (102,16,68), (114,9,70)))
        patch("8d5747", ((99,0,42), (99,13,41), (93,24,42), (98,12,47), (100,4,46), (100,0,45)))
        patch("a36956", ((96,0,34), (95,14,36), (93,24,42), (99,13,41), (99,0,42)))
        stroke("503930", ((101,0,42), (100,11,41), (93,24,42)), [1.1, 1.1, .4])
        if role in ("father", "inlet_guard", "boatswain"):
            jaw = [[(90,0,-11),(87,15,-9),(78,30,-6),(54,49,4),(22,59,12),(2,60,24)],
                   [(103,0,16),(100,16,14),(95,27,15),(79,44,21),(56,60,28),(15,67,42)],
                   [(98,0,31),(97,16,34),(92,26,36),(82,41,40),(58,57,51),(14,68,89)]]
            beard = [[(fit(p, side), .53 + .23*j + .14 * sin(8*i + side))
                      for i, p in enumerate(row)] for j, row in enumerate(jaw)]
            m.stitch("Head", u.hair, beard, closed=False, rev=side < 0)
            for i in range(5):
                patch(u.hair, ((24,0,9), jaw[0][i+1], jaw[0][i]), [.45,.52,.62])
            stroke(u.hair, ((100,1,55), (100,14,53), (93,27,46), (87,32,33)), [2, 6, 5, 1])
            if role != "boatswain":
                stroke("938476", ((56,55,43), (59,55,31), (65,43,15)), [1, 2, .5])
        if not youthful:
            stroke("795343", ((79,48,105), (69,56,102), (60,62,103)), [.3, 1, .3])
            stroke("805846", ((94,21,65), (89,29,55), (84,33,37)), [.4, 1.1, .4])

    hair(m, fit)


def hair(m, fit):
    role, colour = m.role, m.person.hair
    long = role in ("skipper", "medic", "dispatcher", "child")
    crew = role in ("skipper", "inlet_guard", "boatswain", "engineer")
    # Nape and hairline terminate at different heights around the ear.
    for side in (-1, 1):
        fringe = 193 if role == "father" else 161
        rim = [(92,0,fringe), (86,31,fringe + side*6), (62,57,159), (43,71,126),
               (26,73,100), (9,74,124), (-14,76,129), (-25,75,74),
               (-64,63,62), (-92,42,58), (-98,0,57)]
        bulge = 3 if crew else 10
        waves = [rim,
                 [(91,0,188),(85,31,185),(73,54,189),(61,68,177),(43,76,151),
                  (16,79,151),(-13,80,158),(-34,78,147),(-63,69,117),
                  (-94,48,103),(-110,0,96)],
                 [(65,0,218),(63,25,216),(57,46,209),(43,59,210),(24,69,205),
                  (1,73,199),(-21,74,192),(-44,67,188),(-70,59,179),
                  (-97,41,163),(-105,0,157)],
                 [(38,0,232),(36,21,230),(24,37,232),(14,43,229),(3,48,228),
                  (-14,51,224),(-30,50,222),(-48,43,219),(-61,35,214),
                  (-73,19,207),(-78,0,202)]]
        paint = []
        for j, row in enumerate(waves):
            line = []
            for i, (x, y, z) in enumerate(row):
                crown = j / 3
                p = x + .08*x, y*1.04, z + crown*bulge
                x,y,z = fit(p, side)
                if role == "child":
                    x,y,z = max(x,x*.94), y*.99, z-.02*max(0,z-1660)
                line.append(((x,y,z), .68 + crown*.49 + .13 * sin(i + side)))
            paint.append(line)
        m.stitch("Head", colour, paint, closed=False, rev=side < 0)
        apex = fit((-17, 0, 246 if not crew else 238))
        if role == "child":
            apex = (-10,0,1806)
        for (a, _), (b, _) in zip(paint[-1], paint[-1][1:]):
            m.swatch("Head", colour, (a, b, apex), [1.2, .99, 1.15], rev=side < 0)
        for k in range(3):
            lock = [(67-k*14, 51+k*10, 190-k*13), (51-k*11, 66+k*5, 158-k*11),
                    (38-k*9, 69+k*4, (111 if long else 128)-k*13 - side*4)]
            m.band("Head", colour, [fit(p, side) for p in lock], [8, 19, .8], (1, 0, .1), 2.7)
        for k in range(3):
            lock = [(-27-k*21, 83-k*7, 164-k*11),(-60-k*15, 75-k*12, 111),
                    (-71-k*19, 66-k*18, 65-k*6-side*7)]
            m.band("Head", colour, [fit(p, side) for p in lock], [8, 28, 1], (1, .3, 0), 4)
    if not crew and role != "father":
        for k in range(4):
            direction = 1 if role == "medic" else -1
            lock = [(54-k*12, 42+k*8, 224-k*5), (89-k*5, 29+k*9, 193-k*4),
                    (106-k*4, -3+k*12, 174-k*6), (87-k*6, -54+k*7, 151-k*4)]
            m.band("Head", colour, [fit(p, direction) for p in lock], [3, 20, 16, 1], (0, -.2, 1), 4)
    if role == "father":
        for s in (-1, 1):
            for i in range(3):
                x = 23-i*18
                m.band("Head", "7e6c57",
                       [fit((x, 73, 185),s), fit((x+11, 80, 155),s), fit((x-9,79,126),s)],
                       [1, 5, 1], (1, 0, 0), 1)
        for i in range(4):
            m.band("Head", mix(dye(colour), dye(HEMP), i*.064),
                   [fit(p) for p in ((-20,12,245),(45,30+i*6,225),
                                     (81,36+i*4,197),(79-i*9,53+i*5,170-i*7))],
                   [2,14,20,1], (0,1,0),3.5)
    for s in (() if role == "child" else (-1,1)):
        for i in range(3):
            x = -29-18*i
            m.band("Head", mix(dye(colour), dye(HEMP), .026*(i+1)),
                   [fit(p,s) for p in ((x,78-i*7,170),(x-9,84-i*8,134),(x-15,74-i*7,99),
                                      (x-6,69-i*6,60-i*7))],
                   [2,18,14,1], (1,0,0), 2.8)
    if long and role != "child":
        end = -29 if role == "dispatcher" else 17
        m.line("Head", colour, [fit((-78, 0, 99)), fit((-126, 0, 113)),
                                fit((-152, end, 89)), fit((-158, end, 72))],
               [32, 48, 43, 21], n=8)
        if role == "medic":
            m.line("Head", colour, [fit((-136, end, 83)), fit((-149, 24, 48)),
                                    fit((-157, 8, 14)), fit((-167, 5, -10))],
                   [23, 29, 22, 6], n=7)


def headwear(m):
    role = m.role
    b = "Head"
    if role == "engineer":
        # Waxed cloth cap with worn goggles stowed above the narrow peak.
        m.cut(b, "514337", [
            (1685, 5, 0, 133, 92, .48, -3, 2), (1709, 1, -4, 126, 99, .97, -4),
            (1748, 14, -8, 121, 96, .92, -4, 5), (1778, 29, -11, 92, 79, 1.1, -15),
            (1788, 9, -10, 53, 47, 1.16, -4),
        ], contour=FRONT)
        m.cut(b, "463833", [(1678, 88, -4, 96, 82, .66, -14),
                           (1686, 88, -4, 96, 82, .92, -14)], contour=FRONT)
        for s in (1, -1):
            m.line(b, LEATHER, [(124, s*37, 1718), (153, s*41, 1722)], 34, n=8)
            m.line(b, "394648", [(151, s*41, 1722), (156, s*42, 1723)], 26, n=8)
            m.band(b, LEATHER, [(-102, 3, 1721), (-77, s*77, 1721), (19, s*101, 1715),
                               (91, s*79, 1719), (131, s*54, 1720)], 24, (0, 0, 1))
    elif role == "skipper":
        m.cut(b, "20282c", [
            (1686, 8, 0, 127, 95, .57, -3), (1718, 7, 0, 126, 94, .84, 1)
        ], contour=FRONT)
        m.cut(b, m.person.coat, [
            (1712, 5, 0, 131, 98, .69), (1750, 8, -6, 137, 110, 1, 10, 3),
            (1796, 11, -9, 95, 86, 1.17, 14, -5), (1800, 16, -6, 69, 52, 1.04, 10)
        ], contour=FRONT)
        m.cut(b, INK, [(1680, 84, -2, 96, 77, .58, -11),
                       (1696, 82, -2, 96, 81, 1.06, -9)], contour=FRONT)
        m.line(b, RIM, [(131, 0, 1714), (141, 0, 1715)], 13, n=6)
        for s in (-1,1):
            m.line(b, "605646", [(170,0,1669),(164,s*31,1672),(146,s*54,1677),
                              (115,s*71,1680),(75,s*78,1681)], 2.8)
            m.band(b, "514436", [(133,0,1692),(126,s*34,1696),(95,s*74,1699),(59,s*93,1701)],
                   [7,9,10,12], (0,0,1), 2)
            m.line(b, RIM, [(59,s*91,1701),(59,s*99,1701)], 6, n=8)
    elif role == "boatswain":
        m.cut(b, "733e30", [
            (1670, 8, 0, 126, 95, .66, 9, -6), (1694, 8, 0, 128, 97, .99, 7, -4),
            (1745, -2, 0, 124, 101, .82, 8, -3), (1781, -13, 5, 92, 83, .93, 10),
            (1800, -56, 8, 43, 48, 1.08, 8)
        ], contour=FRONT, wear=2)
        m.cut(b, "804938", [(1667, 8, 0, 130, 99, .59, 9, -6),
                            (1673, 8, 0, 133, 102, .94, 8, -6),
                            (1694, 8, 0, 133, 102, .83, 7, -4),
                            (1699, 8, 0, 131, 100, 1.22, 7, -4)], contour=FRONT, wear=1)
        m.line(b, "62392e", [(-80,0,1784),(-52,29,1793),(-22,75,1770),
                              (-7,98,1750),(-3,102,1702)], 3)
    elif role == "inlet_guard":
        m.cut(b, "494b3c", [
            (1629, -71, 0, 266, 170, .72, 72, 10), (1643, -70, 0, 264, 168, .88, 72),
            (1699, -24, 0, 164, 121, 1, 29), (1731, -12, 0, 150, 110, .75, 7),
            (1777, -19, 0, 132, 99, 1.18, 5, 7), (1810, -3, 5, 64, 67, 1.04)
        ], contour=FRONT, wear=3)
    elif role == "dispatcher":
        strap = [(-5, -90, 1650), (-7, -90, 1732), (-12, -59, 1776),
                 (-15, -15, 1790), (-12, 34, 1783), (-4, 90, 1742), (2, 91, 1644)]
        m.band(b, INK, strap, 21, (1, 0, 0), 6)
        for s in (-1, 1):
            m.line(b, INK, [(13, 68*s, 1637), (13, 102*s, 1637), (14, 112*s, 1636)],
                   [39, 36, 26], n=8)
        m.line(b, IRON, [(14,-106,1637), (64,-100,1588), (141,-41,1587)], 3)
        m.line(b, INK, [(134,-51,1588), (149,-30,1586)], 8)
    elif role == "child":
        # A forward-opening cloth hood with an angular, shadowed lining.
        for s in (-1, 1):
            profile = [
                [(78,80,1472),(4,118,1455),(-102,118,1437),(-163,69,1425),(-184,0,1413)],
                [(85,91,1575),(-7,115,1556),(-115,120,1559),(-158,71,1542),(-172,0,1525)],
                [(99,92,1680),(2,121,1698),(-95,128,1712),(-155,76,1690),(-171,0,1657)],
                [(134,77,1755),(35,114,1791),(-83,115,1782),(-146,78,1753),(-166,0,1750)],
                [(151,48,1785),(41,72,1829),(-71,65,1814),(-137,41,1781),(-149,0,1772)],
                [(151,0,1797),(43,0,1840),(-69,0,1835),(-130,0,1816),(-141,0,1789)],
            ]
            layers = [[((x, y*s, z), .83 + .075*j) for x,y,z in row] for j,row in enumerate(profile)]
            m.stitch(b, m.person.coat, layers, closed=False, rev=s < 0)
            m.stitch(b, m.person.inset, [[((max(x,x*.91), y*.92*s, 1580+(z-1580)*.935), .54)
                                         for x,y,z in row] for row in profile], closed=False, rev=s > 0)
            m.line(b, "774336", [row[0][0] for row in layers], 8)


def lower_body(m):
    u = m.person
    h = u.boot
    width = min(1.06, .57 + .42*u.breadth)
    waist = min(1.03, u.breadth)
    m.cut("Pelvis", u.pants, [
        (842,-18,0,76,134*waist,.62), (876,-15,0,109,162*waist,.71),
        (958,-6,0,121,163*waist,.65), (1017,-3,0,101,141*waist,.42),
    ], contour=FRONT)
    for k, s in (("L", 1), ("R", -1)):
        def leg(p):
            z = p[2]
            if z > 862:
                return share("Pelvis", "Thigh"+k, fade(965, 862, z))
            return share("Shin"+k, "Thigh"+k, fade(454, 575, z))

        def boot(p):
            if p[2] > 100:
                return share("Foot"+k, "Shin"+k, fade(100, 167, p[2]))
            return share("Foot"+k, "Toe"+k, fade(116, 151, p[0]))

        # The front crease breaks above the knee. A small sag at the back
        # catches rainwater over the folded opening of the boot.
        legcloth = m.cut(leg, u.pants, [
            (h-31, -7, 89, 44, 41*width, .51),
            (h+6, -4, 90, 51, 48*width, .60, 5, 3),
            (h+18, -8, 93, 63, 59*width, 1.03, -5, 7),
            (h+34, -5, 93, 57, 51*width, .69, -9, -5),
            (h*.66+445*.34, -14, 93, 60, 57*width, .84, -8, 3),
            (h*.34+445*.66, -18, 90, 67, 64*width, 1.04, 9, -6),
            (440, -6, 90, 64, 59*width, .86, 5, 8),
            (467, -2, 88, 62, 59*width, .67, -8, 5),
            (491, 8, 89, 71, 63*width, .95, 12, -12),
            (528, 12, 89, 68, 63*width, 1.04, 8, -6),
            (556, 8, 91, 61, 61*width, .84, 4, 5),
            (581, 13, 94, 73, 70*width, 1.04, 8, 15),
            (617, 6, 91, 72, 70*width, .82, -7, 2),
            (708, 9, 88, 89, 78*width, .97, -22, -18),
            (788, 5, 87, 98, 87*width, .92, 14, -21),
            (860, -7, 88, 109, 92*width, .79, -12, 7),
            (932, -16, 85, 102, 90*width, .49),
            (980, -7, 83, 83, 80*width, .40),
        ], flank=s, wear=4)
        m.fold(leg, u.pants, [legcloth[j][3][0] for j in (14,13,12,11,10)],
               (0,s,0), [2,9,6,6,1], 3)
        m.fold(leg, u.pants, [legcloth[j][i][0] for j,i in ((10,1),(9,2),(8,3),(8,4))],
               (.45,s,0), [2,17,14,1], 7)
        m.cut(boot, INK, [
            (0,59,89,134,56,.41), (10,61,89,139,58,.77),
            (17,62,89,138,57,.56), (23,63,89,139,59,1.13,2),
            (28,63,89,139,58,.89,3),
        ], flank=s, contour=SHOE)
        leather = m.cut(boot, BOOT, [
            (23,62,89,136,56,.68,4),
            (47,60,89,135,57,.82,9),
            (65,56,89,131,55,1.18,1,3),
            (79,43,89,112,53,1.03,-7,3),
            (98,14,89,83,51,.92,-12),
            (116,-2,89,63,48,.83,-9,3),
            (133,-3,89,57,46,.70,-7,3),
            (148,-3,89,62,50,1.10,3),
            (160,-8,89,56,47,.82,5),
            (h-10,-7,89,64,56,1.10,-9,4),
            (h,-7,89,68,60,1.03,-8,5),
        ], flank=s, contour=SHOE, wear=1)
        m.fold(boot, BOOT, [leather[j][5][0] for j in (0,3,5,7,8,9)],
               (-.4,s,0), [1,16,12,8,8,2], 3.8)
        m.line(boot, "50483b", [(159,141*s,41),(157,134*s,63),(153,109*s,72),
                                (153,72*s,73),(157,45*s,64),(159,38*s,41)],1.8)
        m.cut(boot, LEATHER if h < 200 else INK, [
            (h-29,-7,89,70,60,.81,-7,7), (h-7,-7,89,68,61,.92,-9,4),
            (h+3,-7,89,70,61,1.08,-8,3),
        ], flank=s, contour=SHOE)
        if h <= 250:
            for i in range(3):
                x = 54 + i * 13
                m.line(boot, LEATHER, [(x, 65*s, 116-i*7), (x+5, 91*s, 110-i*7),
                                      (x+11, 116*s, 100-i*7)], 3, 4)


def hand(m, k, s):
    u = m.person
    glove = m.role in ("engineer", "medic", "inlet_guard", "boatswain", "skipper")
    skin = u.skin if not glove else ("3c4d4a" if m.role == "medic" else "493d33")
    wrist = "Hand" + k
    palm = m.cut(wrist, skin, [
        (779, 1, 191, 40, 16, .86, -5),
        (793, 1, 193, 45, 21, 1.17, -6, 2),
        (808, 4, 194, 43, 19, .86, -3),
        (830, 6, 193, 42, 20, .96, 6),
        (857, 0, 191, 32, 18, .87, -2),
        (884, 0, 191, 28, 21, .67),
    ], flank=s, contour=STRAP)
    for i in (2,3):
        m.fold(wrist, skin, [palm[j][i][0] for j in (1,2,3,4)], (0,s,0), [1,7,4,1],2.7)
    for i, length in enumerate((60, 74, 83, 76)):
        x = -29 + i * 20
        y = 194 - abs(i - 1) * 2
        m.line("Fingers"+k, skin, [
            (x, y*s, 795), (x+i-1, (y-1)*s, 786-length*.33),
            (x+i-1, (y-3)*s, 786-length*.48),
            (x+i-1, (y-10)*s, 786-length*.72),
            (x+1, (y-22+i*2)*s, 786-length*.96),
            (x+1, (y-26+i*2)*s, 786-length),
        ], [11, 9.5, 10, 8.7, 7.5, 5.6], n=6)
    m.line(wrist, skin, [(20,182*s,839), (41,169*s,818), (54,156*s,791),
                         (50,146*s,766)], [19, 15, 12, 10])


def sleeves(m):
    u = m.person
    for k, s in (("L", 1), ("R", -1)):
        def arm(p):
            z = p[2]
            if z > 1360:
                return share("Arm"+k, "Clavicle"+k, fade(1360, 1485, z))
            return share("Forearm"+k, "Arm"+k, fade(1070, 1195, z))

        shoulder = 178 * u.breadth
        grip = 193
        sleeve = m.cut(arm, u.coat, [
            (864, -1, grip, 39, 33, .61, 6),
            (899, 0, grip, 49, 42, .72, 4, 8),
            (923, 9, 195, 59, 51, 1.12, 8, -6),
            (962, -1, 191, 52, 48, .86, -12, -8),
            (1010, 9, 197, 60, 57, 1.06, -11, 18),
            (1077, 1, 192, 65, 58, .84, 15, 3),
            (1118, -8, 194, 63, 53, .76, 11, -17),
            (1157, -8, 192, 68, 58, 1.04, 8, -18),
            (1197, 4, 192, 54, 51, .65, -4, 8),
            (1231, 7, 196, 65, 57, 1.1, -10, 7),
            (1336, 2, 196, 69, 64, .94, 5, -20),
            (1390, -10, shoulder+12, 77, 64, .93, 12, -12),
            (1437, -1, shoulder, 71, 57, 1.09, -9, -20),
            (1456, 1, shoulder-4, 61, 50, 1.02, -6, -16),
            (1469, -7, shoulder-16, 42, 37, 1.14, -7, -7),
        ], flank=s, wear=3.3)
        m.fold(arm,u.coat,[sleeve[j][i][0] for j,i in ((11,5),(11,4),(11,3),(11,2),(12,1))],
               (-.12,s,.3),[1,11,9,6,1],4)
        m.fold(arm,u.coat,[sleeve[j][i][0] for j,i in ((5,1),(6,2),(7,3),(7,4))],
               (.2,s,.4),[2,14,18,1],8)
        m.fold(arm,u.coat,[sleeve[j][i][0] for j,i in ((2,2),(3,3),(4,4),(6,5))],
               (-.5,s,.1),[1,8,11,1],5)
        m.fold(arm,u.coat,[sleeve[j][4][0] for j in (8,9,10,11,12)],
               (-.55,s,0),[1,4,6,5,1],3)
        m.cut(arm, u.inset, [
            (855, 4, grip, 42, 36, .74, 2, -5),
            (862, 3, grip, 48, 38, 1.18, 4, -4),
            (871, 4, grip, 51, 41, .93, 6, -2),
            (890, 1, grip, 51, 43, .88, 5, 3),
            (901, 1, grip, 50, 43, .92, 6, 6),
        ], flank=s, wear=1)
        if m.role == "skipper":
            for h in (867,885):
                m.cut(arm,"867254",[(h,2,grip,52,43,.62,4,1),
                                     (h+6,2,grip,53,45,.93,4,1)],flank=s)
        if m.role in ("father", "child") and s < 0:
            m.cut(arm, IVORY, [
                (853, 3, grip, 46, 39, .82, 2, -5),
                (868, 3, grip, 50, 41, .89, 4, -4),
            ], flank=s)
        if m.role == "medic" and s < 0:
            m.cut(arm, PATINA, [
                (1264, 4, 196, 71, 63, .77, 4, -3),
                (1351, 0, 196, 77, 68, 1, 6, -9),
            ], flank=s)
            m.band(arm, IVORY, [(1,-262,1274), (1,-265,1339)], 20, (1, 0, 0))
            m.band(arm, IVORY, [(-32,-258,1307), (0,-264,1307), (33,-262,1307)], 20, (0, 0, 1))
        hand(m, k, s)


def coat(m):
    u, role = m.person, m.role
    d, w, h = u.depth, u.breadth, u.hem
    hem_depth, hem_width = max(1, d), max(.994, w)
    # The shoulder slopes into the socket. The open cuff and the weight of
    # the hem pull in different directions on the windward side.
    tunic = m.cut(coat_weights, u.coat, [
        (h,-6,0,159*hem_depth,215*hem_width,.54,12,9),
        (h+15,-7,0,160*hem_depth,213*hem_width,.75,13,8),
        ((h+938)/2,-7,0,155*hem_depth,207*hem_width,.93,7,-11),
        (965, -6,0,153*hem_depth,192*hem_width,.84,13,-7),
        (1004,-6,0,141*hem_depth,176*hem_width,.61,6,-9),
        (1047,0,1,124*d,159*w,.95,-7,11),
        (1098,-4,-4,132*d,156*w,.74,-16,-8),
        (1123,-7,1,141*d,167*w,1.07,-7,-17),
        (1187,-1,1,131*d,164*w,.89,15,7),
        (1250,-4,-1,138*d,172*w,.94,9,-12),
        (1314,0,1,145*d,179*w,1.03,3,11),
        (1378,-5,0,134*d,190*w,.89,-12,7),
        (1416,-14,-1,116*d,206*w,1.06,9,-6),
        (1453,-13,0,104*d,181*w,1.20,0,5),
        (1488,-11,0,83*d,104*w,.84,-3,-6),
        (1496,-8,0,71*d,74*w,.48,3,0),
    ], contour=FRONT, wear=3.9)
    # Tension across the shoulder blades fades to the vertical back seam.
    m.fold(coat_weights,u.coat,[tunic[10][i][0] for i in (5,6,7,8,9,10,11)],
           (-1,0,.4),[1,9,12,13,10,9,1],5)
    m.fold(coat_weights,u.coat,[tunic[j][8][0] for j in (1,2,3,4,5,6,7,8,9,10)],
           (-1,0,0),[1,6,6,7,6,5,4,4,4,1],3)
    for i,s in ((5,1),(11,-1)):
        m.fold(coat_weights,u.coat,[tunic[j][i][0] for j in (0,1,2,3,4)],
               (-.28,s,.05),[1,9,11,8,1],4)
        m.fold(coat_weights,u.coat,[tunic[j][i+o*s][0] for j,o in ((5,1),(6,1),(7,0),(7,-1))],
               (-.25,s,.13),[2,14,10,1],6)
    if role in ("father","skipper"):
        for i,s in ((5,1),(11,-1)):
            m.band(coat_weights,mix(dye(u.inset),dye(u.coat),.62),
                   [tunic[5][i+o*s][0] for o in (0,1,2,3)], [18,35,36,31], (0,0,1), 5)
            m.line(coat_weights,u.inset,[(-120,s*55,1044),(-139,s*55,1044)],8,n=7)
    m.band(coat_weights, u.inset, [
        (154*hem_depth, 5, h+12), (151*hem_depth,7,961), (133*d,2,1049), (139*d,0,1127),
        (129*d,1,1195), (149*d,-4,1319), (128*d,-7,1378), (109*d,-1,1448),
    ], [15, 19, 16, 11, 12, 19, 24, 17], thick=4)
    for s in (1, -1):
        # Lapels have thickness and stand proud of the chest.
        m.band("Chest", u.inset, [
            (137*d, 8*s, 1352), (122*d,65*w*s,1395),
            (90*d,98*w*s,1443), (54*d,101*w*s,1482),
        ], [2, 49, 63, 20], across=(0, 1, -.17*s), thick=8)
        pocket = 3 if s > 0 else 13
        m.band(coat_weights, u.inset, [tunic[j][pocket][0] for j in (3,4,5)],
               [25, 23, 18], (1, -s, 0))
    m.cut("Chest", u.scarf, [
        (1391, 22, 1, 97, 98, .46, -20, -6),
        (1448, 15, -3, 104, 106, 1.05, 0, 14),
        (1473, 18, -5, 99, 104, .75, 8, 19),
        (1506, 14, -1, 95, 97, 1.08, -11, 10),
        (1528, 7, -1, 71, 79, .79, -16, -4),
    ], contour=FRONT, wear=3.5)
    # Back of the collar turned up against the weather.
    if role != "child":
        m.cut("Chest", u.inset, [
            (1417,-31,0,115,123,.75,27), (1466,-28,0,114,124,1.06,-12,-5),
            (1531,-36,-3,107,110,.72,-33,4),
        ], contour=FRONT, wear=3)
    if role in ("father", "child", "dispatcher"):
        m.band("Chest", u.scarf, [(81,-84,1475), (134,-32,1415), (148,29,1361),
                                (134,79,1277), (139,109,1234)],
               [52, 81, 74, 68, 55], across=(0, 1, .23), thick=9)
    if role in ("father", "skipper", "inlet_guard"):
        for s in (-1, 1):
            for z in (1137, 1229, 1313):
                x = (136 if z == 1313 else 124) * d
                m.line(coat_weights, RIM if role == "skipper" else u.inset,
                       [(x-6, s*50, z), (x+8, s*50, z)], 8)


def equipment(m):
    role, u = m.role, m.person
    w, d = u.breadth, u.depth
    b = "Chest"
    if role in ("medic", "engineer", "boatswain", "inlet_guard"):
        m.cut(coat_weights, LEATHER, [
            (1026, 0, 0, 143*d, 171*w, .73, 0, 12),
            (1087, 0, 0, 140*d, 166*w, .95, -4, 11),
        ], contour=FRONT)
        m.band(coat_weights, RIM, [(145*d,0,1039), (142*d,0,1083)], 57, thick=7)
    if role in ("medic", "child"):
        tint = "625743" if role == "medic" else "755b42"
        for s in (-1, 1):
            m.band(coat_weights, tint, [(-168, 99*s, 1230), (-123, 124*s, 1398),
                                       (-34, 123*s, 1479), (37, 118*s, 1463),
                                       (109, 112*s, 1383), (114, 110*s, 1315),
                                       (92, 123*s, 1219), (54, 144*s, 1119),
                                       (-97, 143*s, 1084)], [22,34,42,39,32,31,29,24,12],
                   across=(0,1,0), thick=5)
        m.cut(b, PATINA if role == "medic" else "615540", [
            (1034, -166, 0, 54, 126, .61, 15, -11),
            (1059, -172, 0, 79, 164, .74, 7, -9),
            (1211, -156, 1, 91, 165, .93, 0, 7),
            (1344, -140, 2, 80, 151, 1, -11, 4),
            (1380, -140, 4, 65, 127, 1.09, -7, -2),
        ], contour=STRAP, wear=4)
        m.cut(b, tint, [
            (1249,-182,0,71,165,.54,2,11), (1310,-158,0,87,170,.86,-3,14),
            (1379,-155,0,67,158,1,-5,4), (1395,-137,0,45,112,1.02,-9,1)
        ], contour=STRAP)
        m.band(b, LEATHER, [(-220,0,1381),(-258,0,1283),(-254,0,1228)], 27)
        if role == "medic":
            m.band(b, IVORY, [(-254,0,1092),(-259,0,1206)], 37, (0,1,0))
            m.band(b, IVORY, [(-257,-58,1149),(-259,58,1149)], 37, (0,0,1))
            m.band(b, PATINA, [(125,48,1273),(132,48,1345)], 20)
            m.band(b, PATINA, [(132,11,1310),(132,48,1310),(124,82,1310)], 19, (0,0,1))
    elif role == "engineer":
        # A stained canvas bib hangs off one shoulder. The other strap
        # ends at the belt beside the tool roll.
        for s in (-1, 1):
            m.band(coat_weights, "564735",
                   [(-162,43*s,1088), (-147,121*s,1374), (-44,143*s,1469), (0,147*s,1482),
                    (88,126*s,1443), (142,107*s,1364), (151,97*s,1303), (151,88*s,1223)],
                   [24,38,42,43,44,39,42,34], thick=6)
        m.cut(coat_weights, "64523e", [
            (1053,116,0,42,137,.67), (1126,117,1,51,131,.92,-2,4),
            (1207,111,3,49,123,.79,-4,8), (1251,109,3,54,110,1.1,-3,5),
        ], contour=FRONT, wear=3.6)
        m.band(coat_weights, LEATHER, [(166,16,1147),(164,23,1211)], [87,104], thick=4)
        m.cut("Waist", LEATHER, [
            (875,-67,-177,92,42,.59,-9), (931,-58,-175,97,48,.8),
            (1041,-61,-174,103,50,.93,7),
        ], contour=STRAP)
        for i in range(3):
            a = -93 + i * 40
            m.line("Waist", (HEMP, "6d352a", IRON)[i], [(a,-197,979), (a-16,-202,1094 + 19*i)],
                   13 if i < 2 else 9)
    elif role == "boatswain":
        for s in (1,-1):
            vest = m.cut(coat_weights, RUST, [
                (1090,124,94,45,68,.58,-7,8),
                (1107,126,94,49,71,.94,-7,4),
                (1164,130,94,52,74,.83,6,-6),
                (1217,137,93,54,77,.94,2,-2),
                (1226,134,94,51,76,.68,0,-2),
                (1241,134,94,55,77,.94,1,-3),
                (1304,136,102,52,79,.98,8,12),
                (1408,83,121,58,57,1.03,-23,-14),
                (1476,9,116,39,51,1.09,-15,-15)
            ], flank=s, contour=STRAP, wear=5)
            m.line(coat_weights,"754634",[vest[j][0][0] for j in (0,1,2,3,4,5,6,7)],3.4,5)
            back = m.cut(b,RUST,[
                (1156,-134,79,30,69,.62,4,-5),
                (1174,-140,79,39,75,.83,4,-4),
                (1250,-147,79,45,79,.99,8,-7),
                (1262,-144,79,36,77,.66,5,-7),
                (1276,-150,79,44,79,.92,-3,-7),
                (1367,-143,85,43,81,1.04,-6,-8),
                (1428,-98,98,38,66,.91,-15,-8),
                (1462,-52,105,33,59,1.06,5,-4)
            ],flank=s,contour=STRAP,wear=2)
            m.band(b,RUST,[(61,112*s,1454),(15,115*s,1473),(-47,111*s,1481),
                           (-86,103*s,1462),(-117,101*s,1436)],
                   [85,103,105,110,120],thick=18)
            m.band(b,"af9571", [(-61,s*109,1494),(-101,s*102,1477),
                                (-127,s*98,1451),(-150,s*92,1427)], 55, (0,1,0), 3)
            m.band(b,"b6a07a", [(172,s*69,1357),(168,s*96,1359),(160,s*131,1361)],
                   33, across=(0,0,1), thick=4)
            m.line(b,"754634", [back[j][4][0] for j in range(1,7)], 2.6,5)
            m.line(b,"683f2e", [back[3][j][0] for j in range(3,7)],2.4,5)
        m.cut(coat_weights, "293235", [
            (1137,7,0,194,194,.74,-8,10),
            (1174,7,0,194,195,.91,-7,10)
        ], contour=FRONT)
        m.band(coat_weights, "393735", [(207,0,1120),(208,0,1173)], 64,thick=8)
        m.band(coat_weights, "907657", [(215,0,1135),(216,0,1160)], 29,thick=4)
    elif role == "dispatcher":
        m.band(coat_weights, LEATHER, [(77,-116,1449), (125,-79,1389), (161,17,1281),
                                       (114,103,1146), (48,171,1035)], 39, thick=5)
        m.cut(coat_weights, "303c3c", [(1170,144,-47,31,44,.68), (1292,143,-47,32,43,1)],
              contour=STRAP)
        m.line(b, INK, [(147,-72,1280), (107,-120,1396), (72,-129,1452)], 5)
        m.band(b, "77877b", [(176,-48,1241), (177,-48,1264)], 53)
        m.line(b, INK, [(142,-66,1295), (102,-87,1400),
                       (81,-128,1480), (47,-98,1594)], 4)
    elif role == "inlet_guard":
        m.cut(b, "494a3b", [(1243,-6,0,175,257,.66,45,15),
                            (1387,-9,0,159,253,.90,16,-5),
                            (1462,-18,0,139,205,1,6,3),
                            (1510,-19,0,118,139,.8)], contour=FRONT, wear=7)
        for s in (-1, 1):
            m.line(b, LEATHER, [(44,123*s,1472), (171,78*s,1308), (170,39*s,1244)], 8)
            m.line(b, INK, [(174,41*s,1251), (175,42*s,1214), (176,47*s,1120)], [25,31,40], 8)
    elif role == "skipper":
        m.band(b, "867250", [(104,77,1390), (110,81,1367)], 53)
        for s in (-1, 1):
            m.band(b, u.inset, [(82,78*s,1455), (12,115*s,1485), (-23,165*s,1468)],
                   52, across=(1,0,0), thick=9)


def dress(role, rig, material):
    actor = Cloth(role)
    lower_body(actor)
    coat(actor)
    sleeves(actor)
    head(actor)
    headwear(actor)
    equipment(actor)
    actor.finish(rig, material)
