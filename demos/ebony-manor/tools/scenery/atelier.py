"""Shared lathe, moulding and textile tools. Run with bpy 4.5 and numpy.
All dimensions are metres in game coordinates (Y up, +Z towards the player).
The source textures are embedded in the project's credited salon GLBs.
"""
from contextlib import contextmanager
from math import cos, sin, tau, pi, radians
from pathlib import Path
import json
import tempfile
import struct
import bpy
from mathutils import Matrix, Vector

GAME = Path(__file__).resolve().parents[2] / "game"
OUT = GAME / "scenery"
bpy.ops.wm.read_factory_settings(use_empty=True)
transform = Matrix.Identity(4)
vertices, faces, smooth, slots, uv = [], [], [], [], []
materials = {}
images = {}


def extract(file, img):
    if img not in images:
        raw = (GAME / "art/salon" / (file + ".glb")).read_bytes()
        size = struct.unpack_from("<I", raw, 12)[0]
        data = json.loads(raw[20:20+size])
        descriptor = next(i for i in data["images"] if i["name"] == img)
        view = data["bufferViews"][descriptor["bufferView"]]
        start = 28 + size + view.get("byteOffset", 0)
        length = view["byteLength"]
        with tempfile.TemporaryDirectory() as temp:
            file = Path(temp) / (img + (".png" if descriptor["mimeType"] == "image/png" else ".jpg"))
            file.write_bytes(raw[start:start+length])
            image = bpy.data.images.load(str(file))
            image.pack()
        if image.size[0] <= 4:
            raise RuntimeError(img)
        images[img] = image
    return images[img]


def finish(name, color="ffffff", rough=.42, metal=0.0, albedo=None, bump=None):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    tree = m.node_tree
    surface = tree.nodes.get('Principled BSDF')
    surface.inputs['Base Color'].default_value = [((b / 255 + .055) / 1.055) ** 2.4 for b in bytes.fromhex(color)] + [1]
    surface.inputs['Metallic'].default_value = metal
    surface.inputs['Roughness'].default_value = rough
    if albedo:
        tex = tree.nodes.new("ShaderNodeTexImage")
        tex.image = extract(*albedo)
        tree.links.new(tex.outputs["Color"], surface.inputs["Base Color"])
    if bump:
        tex = tree.nodes.new("ShaderNodeTexImage")
        tex.image = extract(*bump)
        tex.image.colorspace_settings.name = 'Non-Color'
        n = tree.nodes.new('ShaderNodeNormalMap')
        n.inputs['Strength'].default_value = .34
        tree.links.new(tex.outputs['Color'], n.inputs['Color'])
        tree.links.new(n.outputs['Normal'], surface.inputs['Normal'])
    materials[name] = m


finish("Rosewood", rough=.295, albedo=("salon", "lacquered_cherry_wood_Diffuse"), bump=("salon", "lacquered_cherry_wood_nor_gl"))
finish("Ebonised", "231922", .21, .05, bump=("salon", "lacquered_cherry_wood_nor_gl"))
finish("Parcel gilt", "eeb765", .27, .74)
finish("Old brass", "a76733", .355, .66)
finish("Ivory", "ffefcf", .33)
finish("Peacock", "12595e", .24, .09)
finish("Cordovan", "882636", .52, bump=("sofa", "crushed-hide-normal"))
finish("Felt", "631522", .8)
finish("Sable", "130e15", .42)
finish("Laid paper", "e8c796", .73)
finish("Copper", "ca7750", .29, .75)
finish("Silk", "ffe9b5", .59)
finish("Carpet", rough=.94, albedo=("salon", "carpet1"))
finish("Leaves", "325441", .53)
finish("Spring", "689256", .49)
finish("Jade", "32766b", .42)
finish("Camellia", "cc2247", .45)
finish("Blush", "ff8988", .47)
finish("Brocade", "99203c", .64, bump=("salon", "quatrefoil_jacquard_fabric_nor_gl"))
finish("Canary", "ea9943", .34)
finish("Salmon", "ffcec1", .47)


@contextmanager
def frame(pos=(0, 0, 0), yaw=0, tilt=0, bank=0, scale=1):
    global transform
    old = transform
    transform = (old @ Matrix.Translation(pos) @ Matrix.Rotation(radians(yaw), 4, "Y")
                 @ Matrix.Rotation(radians(tilt), 4, "X") @ Matrix.Rotation(radians(bank), 4, "Z")
                 @ Matrix.Scale(scale, 4))
    try:
        yield
    finally:
        transform = old


def point(p):
    v = transform @ Vector(p)
    vertices.append((v.x, -v.z, v.y))
    return len(vertices) - 1


def face(mat, ids, rounded=False, mapping=None):
    faces.append(ids)
    slots.append(mat)
    smooth.append(rounded)
    uv.append(mapping)


def patch(mat, points, mapping=None):
    face(mat, [point(p) for p in points], mapping=mapping)


def grid(mat, lines, closed=False, rounded=True, caps=False):
    rows = [[point(p) for p in line] for line in lines]
    if caps:
        face(mat, rows[0])
        face(mat, rows[-1][::-1])
    for a, b in zip(rows, rows[1:]):
        for i in range(0 if closed else 1, len(a)):
            face(mat, [a[i-1], b[i-1], b[i], a[i]], rounded)


def lathe(mat, x, y, z, profile, sides=24, caps=True, aspect=1):
    grid(mat, [[(x+r*cos(tau*i/sides), y+h, z+r*sin(tau*i/sides)*aspect) for i in range(sides)]
               for h, r in profile], True, True, caps)


def disk(mat, x, y, z, radius, h, n=24, aspect=1):
    lathe(mat, x, y-h*.5, z, [(0, radius), (h, radius)], n, aspect=aspect)


def wire(mat, a, b, r, n=6, end=None):
    direction = (Vector(b) - Vector(a)).normalized()
    u = direction.orthogonal().normalized()
    v = u.cross(direction)
    grid(mat, [[Vector(p)+(cos(i*tau/n)*u+sin(i*tau/n)*v)*radius for i in range(n)]
               for p, radius in [(a, r), (b, r if end is None else end)]], True, True, True)


def circ(mat, x, y, z, radius, tube, n=32, aspect=1):
    lathe(mat, x, y, z, [(sin(i*tau/6)*tube, radius+cos(i*tau/6)*tube) for i in range(7)], n, False, aspect)


def rectangle(x, z, w, d, r=0, n=3):
    if not r:
        return [(x+w*a/2, z+d*b/2) for a,b in [(1,1),(-1,1),(-1,-1),(1,-1)]]
    return [(x+a*(w*.5-r)+r*cos((j+i/n)*pi/2), z+b*(d*.5-r)+r*sin((j+i/n)*pi/2))
            for j,(a,b) in enumerate([(1,1),(-1,1),(-1,-1),(1,-1)]) for i in range(n+1)]


def box(mat, x, y, z, w, h, d, r=0, bevel=0, n=3):
    def layer(dy, k):
        return [(u, y+dy, v) for u,v in rectangle(x,z,w-2*k,d-2*k,max(0,r-k) if not r else max(.0001,r-k),n)]
    profile = [(-h/2, bevel), (h/2, bevel)]
    if bevel:
        profile[1:1] = [(-h/2+bevel,0), (h/2-bevel,0)]
    grid(mat, [layer(dy,k) for dy,k in profile], True, bool(r and not bevel), True)


def export(name):
    print(name, sum(len(ids)-2 for ids in faces), "triangles")
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(vertices, [], faces)
    mesh.update()
    if mesh.validate():
        raise ValueError("Invalid geometry: " + name)
    palette = list(dict.fromkeys(slots))
    for key in palette:
        mesh.materials.append(materials[key])
    layer = mesh.uv_layers.new(name="Veneer")
    for i, p in enumerate(mesh.polygons):
        p.use_smooth = smooth[i]
        p.material_index = palette.index(slots[i])
        axes = sorted(range(3), key=lambda j: abs(p.normal[j]))[:2]
        a,b = sorted(axes)
        for j, idx in enumerate(p.loop_indices):
            v = vertices[mesh.loops[idx].vertex_index]
            layer.data[idx].uv = uv[i][j] if uv[i] else (v[a]*1.7, v[b]*1.7)
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.scene.collection.objects.link(obj)
    obj.select_set(True)
    bpy.context.view_layer.objects.active = obj
    bpy.ops.export_scene.gltf(filepath=str(OUT / (name + ".glb")), export_format="GLB",
        use_selection=True, export_yup=True, export_image_format='AUTO', export_extras=False,
        export_cameras=False, export_lights=False)
    obj.select_set(False)
    for buffer in [slots, smooth, vertices, faces, uv]:
        buffer.clear()
