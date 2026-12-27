"""Make the Mist Harbor cast with Blender 4.5 in a clean background process.

    blender --background --factory-startup --python-exit-code 1 --python tools/blender/people.py

Clone the scene's skeleton and keep the one skinned mesh named Role_<id>.
The child uses a scene scale of .73. The origin is on the deck. Sit and
SitChild need a bench .447 metres above the origin, multiplied by the scale.
The CargoSocket bone locates the centre of a .46 by .40 by .64 m supply case
in the exported Y-up coordinates. The bow and all actors face +X.

Valve is a one-second pose track. Sample it at the normalized angular
travel of the console wheel. Stand .5 m in front of its hub, facing -Z.
"""

import json
import struct
import sys
from math import cos, pi, sin, sqrt, tau
from pathlib import Path

import bpy
from mathutils import Matrix, Quaternion, Vector

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent))
from anatomy import PEOPLE, dress, fade


DEST = Path(__file__).resolve().parents[2] / "public/models/people.glb"
X = Vector((1, 0, 0))
Y = Vector((0, 1, 0))
Z = Vector((0, 0, 1))
SIDES = (("L", 1), ("R", -1))


def rotate(roll=0, lean=0, yaw=0):
    return Quaternion(Z, yaw) @ Quaternion(Y, lean) @ Quaternion(X, roll)


class Rig:
    """Rig in mm. A posed bone rotates around its own head in actor space.

    Blender stores a local rotation in the rest axes of the bone. Keeping
    that conversion here lets the legs, hands and sockets share real points
    of contact, including while the shoulders and pelvis counter-rotate.
    """

    def __init__(self):
        data = bpy.data.armatures.new("HarborCrew")
        self.obj = bpy.data.objects.new("HarborCrew", data)
        bpy.context.collection.objects.link(self.obj)
        bpy.context.view_layer.objects.active = self.obj
        self.obj.select_set(True)
        self.origin, self.position, self.rotation = {}, {}, {}
        bpy.ops.object.mode_set(mode="EDIT")

        def add(name, parent, head, tail):
            b = data.edit_bones.new(name)
            self.origin[name] = Vector(head)
            b.head, b.tail = Vector(head)*.001, Vector(tail)*.001
            if parent:
                b.parent = data.edit_bones[parent]

        add("Pelvis", None, (0,0,940), (0,0,1030))
        add("Waist", "Pelvis", (0,0,1030), (0,0,1210))
        add("Chest", "Waist", (0,0,1210), (0,0,1472))
        add("Neck", "Chest", (0,0,1472), (13,0,1570))
        add("Head", "Neck", (13,0,1570), (13,0,1750))
        add("CargoSocket", "Pelvis", (406,0,1266), (406,0,1346))
        for k, s in SIDES:
            y = s * 89
            add("Thigh"+k, "Pelvis", (0,y,940), (0,y,510))
            add("Shin"+k, "Thigh"+k, (0,y,510), (0,y,92))
            add("Foot"+k, "Shin"+k, (0,y,92), (138,y,30))
            add("Toe"+k, "Foot"+k, (138,y,30), (201,y,30))
            y = s * 191
            add("Clavicle"+k, "Chest", (0,s*23,1438), (0,y,1438))
            add("Arm"+k, "Clavicle"+k, (0,y,1438), (0,y,1132))
            add("Forearm"+k, "Arm"+k, (0,y,1132), (0,y,869))
            add("Hand"+k, "Forearm"+k, (0,y,869), (0,y,790))
            add("Fingers"+k, "Hand"+k, (0,y,790), (0,y,708))
        bpy.ops.object.mode_set(mode="OBJECT")
        self.rest = {b.name: b.matrix_local.to_quaternion() for b in data.bones}

    def pivot(self, name):
        parent = self.obj.pose.bones[name].parent
        if not parent:
            return self.origin[name]
        p = parent.name
        return self.position[p] + self.rotation[p] @ (self.origin[name] - self.origin[p])

    def place(self, name, orientation, location=None):
        bone = self.obj.pose.bones[name]
        base = self.rest[name]
        parent = self.rotation[bone.parent.name] if bone.parent else Quaternion()
        local = base.inverted() @ parent.inverted()
        bone.rotation_quaternion = local @ orientation @ base
        self.rotation[name] = orientation
        self.position[name] = self.pivot(name) if location is None else location
        if location is not None:
            bone.location = local @ ((location - self.pivot(name)) * .001)

    def reach(self, upper, lower, target, bend):
        """Two rigid links, with an explicit direction for the knee or elbow."""
        start = self.pivot(upper)
        a = self.obj.data.bones[upper].length * 1000
        b = self.obj.data.bones[lower].length * 1000
        ray = target - start
        distance = ray.length
        if distance > a + b + .03 or distance < abs(a-b):
            raise ValueError(f"{upper} cannot reach {tuple(target)}, distance {distance:.1f} mm")
        along = ray.normalized()
        pole = Vector(bend)
        perpendicular = (pole - along.dot(pole) * along).normalized()
        projection = (a*a - b*b + distance*distance) / (2*distance)
        middle = start + along*projection + perpendicular*sqrt(max(0, a*a - projection*projection))
        self.place(upper, (-Z).rotation_difference((middle - start).normalized()))
        self.place(lower, (-Z).rotation_difference((target - middle).normalized()))

    def grip(self, k, s, centre, direction, palm, curl, pole=None):
        """Locate the knuckles, letting the wrist and elbow meet them."""
        back = -Vector(direction).normalized()
        thumb = (-s * Vector(palm)).cross(back).normalized()
        hand = Matrix((thumb, back.cross(thumb), back)).transposed().to_quaternion()
        wrist = Vector(centre) + back*71
        self.reach("Arm"+k, "Forearm"+k, wrist, pole or (-1, .45*s, -.84))
        self.place("Hand"+k, hand)
        self.place("Fingers"+k, hand @ rotate(-s * curl))


def step(q, distance, stance, jogging):
    """The planted foot recedes linearly in the moving frame. During recovery
    a Hermite curve carries the sole past the planted leg and back into
    contact at that same velocity. Rotate first about the heel and then
    about the ball of the foot, keeping the toes planted until release.
    """
    heel = .145 if jogging else .225
    tip = .865 if jogging else .528
    extent = distance * stance / 2
    if q <= stance:
        x = extent - distance*q
        pitch = tip * fade(stance*.63, stance, q) - heel * fade(stance*.24, 0, q)
        lift = t = 0
    else:
        t = (q - stance) / (1 - stance)
        x = distance * (t*t * (3-2*t) - (1-stance)*t) - extent
        pitch = tip*(1-t) - heel*t + (.67 if jogging else .32)*sin(tau*t)
        lift = (212 if jogging else 101) * sin(pi*t)**1.6
    if pitch > 0:
        toe = pitch * fade(0, .22, t)
        h = 62*cos(pitch) + 138*sin(pitch) + 30*cos(toe) + 55*sin(toe)
        dx = 138*(1-cos(pitch)) + 62*sin(pitch) + 55*(1-cos(toe)) + 30*sin(toe)
    else:
        toe = pitch
        h = 92*cos(pitch) - 75*sin(pitch)
        dx = -75*(1-cos(pitch)) + 92*sin(pitch)
    dx *= 1 - fade(0, .39, t) + fade(.74, 1, t)
    return x, h + lift, pitch, toe, dx, 18*sin(pi*t)**2


def wind_valve(rig, k, s, phase):
    """One hand works the rim while the other clears the protruding knob.

    The wheel turns 2.7 pi radians about +Z in the console's coordinates.
    A glove follows a material point for 100 degrees of each half turn,
    overlapping its partner by ten degrees. Both arms stay on their own
    side of the axle. The return curve matches the rim's tangential speed
    at contact and at release, so there is no jump when seeking backwards.
    """
    angle = 2.7 * pi * phase
    stroke = (angle + (95 if s < 0 else 5) * pi/180) % pi
    if s > 0 and angle > 448*pi/180:
        # The last stroke is shorter than half a turn. Reset the left hand
        # just far enough to let both hands settle on the stationary wheel.
        retreat = fade(448*pi/180, 482*pi/180, angle)
        clear = .49*sin(pi*retreat)**2
        travel = stroke - (62*pi/180)*retreat
    else:
        contact = 100 * pi/180
        retreat = max(0, (stroke - contact) / (pi - contact))
        clear = 1 - abs(cos(pi*retreat))**3
        travel = stroke - pi*fade(0, 1, retreat)
    elevation = (71*pi/180 - travel) if s > 0 else (-29*pi/180 + travel)
    radial = Vector((0, s*cos(elevation), sin(elevation)))
    # The rim is 305–355 mm from the hub. Curl the fingers over the outside
    # while maintaining clearance for the handle on the recoveries.
    target = Vector((500-191*clear, 0, 1080)) + radial*(345 + 86*clear)
    rig.grip(k, s, target, (1, -.06*s, -.18), -radial,
             1.21-.97*clear, (-.82, .77*s, -.97))


# Role-specific resting posture. Foot lead, bearing on the left leg, lean
# at the waist, head dip and side glance, all before the breathing cycle.
STANCE = {
    "Idle":        ( 37,   8, .050,  .032,  .063),
    "medic":       ( 83,  21, .082,  .046, -.180),
    "engineer":    (-62, -23, .160,  .203,  .080),
    "father":      ( 59, -36, .181,  .262, -.248),
    "child":       ( 21,  14, .075, -.133,  .293),
    "skipper":     (-65,  13, .109, -.082, -.087),
    "boatswain":   ( 94, -28, .126,  .046,  .102),
    "dispatcher":  (-28,  29, .074,  .094,  .234),
    "inlet_guard": ( 94,  21, .041, -.087, -.303),
}


def pose(rig, clip, phase):
    q = phase % 1
    beat, sway = cos(tau*q), sin(tau*q)
    if clip == "Levers":
        # Both arms must inherit exactly the same shoulder transforms even
        # when the two controls are sampled at opposite ends of their travel.
        beat = sway = 0
    role = clip[5:] if clip.startswith("Idle_") else "Idle"
    moving = clip in ("Run", "Walk", "Carry")
    loaded = clip in ("Carry", "CarryIdle")
    seated, running = clip in ("Sit", "SitChild"), clip == "Run"
    small = clip == "SitChild"
    controls = clip in ("Levers", "Helm", "Valve")
    spacing, shift, lean, dip, look = STANCE[role]
    if loaded:
        lean, dip, look = .016, .118, -.056
    elif controls:
        lean, dip, look = .157, .044, -.035
    if moving:
        stride = 2480 if running else 1200 if loaded else 1420
        plant = .34 if running else .536
        lean = .264 if running else .033 if loaded else .110
        twist = (.135 if running else .089) * beat
        y = -sway * (12 if running else 22)
        z = (861 + 38*cos(2*tau*q + 1.069) if running else
             877 + 51*sway*sway + (7 if loaded else 0))
        x = -29 if loaded else -5
        pelvis = rotate(.041*sway, .04, twist)
    elif clip == "Valve":
        # Feet brace against the push. The upper body takes up the travel.
        effort = sin(phase*5.4*pi)
        spacing, shift = 73, 19*effort
        x, y, z = -21, shift, 856 - 9*effort
        twist = .042*effort
        lean, dip, look = .335 + .021*effort, .51, .056*effort
        pelvis = rotate(.017*effort, .065, twist)
    elif seated:
        if small:
            x, y, z, lean, dip, look = 78, 13, 539, .33, -.158, .45
        else:
            x, y, z, lean, dip, look = -21, -8, 539, .098, .228, -.45
        twist, pelvis = (.12 if small else -.12), rotate(0, -.024, 0)
    else:
        twist = .007*sway if controls else -.056 * shift/32
        x, y, z = (-20 if loaded else -11), shift + 6*sway, 937 + 1.7*beat
        pelvis = rotate(.021*shift/27, .026, twist)
    setback = 90 if clip == "Levers" else 0
    x -= setback
    feet = {}
    for k, s in SIDES:
        if moving:
            local = (q + (.5 if s > 0 else 0)) % 1
            fx, height, pitch, toe, dx, outward = step(local, stride, plant, running)
            fx += dx*cos(.05)
            fy = s * (82 + outward + dx*sin(.05))
        else:
            fx, height, pitch, toe = (482 + s*57 if seated else spacing*s), 92, 0, 0
            fy = s*(149 if seated else 102 if role == "child" else 125)
            if clip == "Valve":
                fy = s*177
            if small:
                fx, fy, height = 422+s*32*sway, s*95, 98+11*beat
                pitch = toe = .123+s*.036*sway
        target = Vector((fx - setback, fy, height))
        feet[k] = (target, pitch, toe)
        hip = Vector((x,y,0)) + pelvis @ Vector((0, s*89, 0))
        h = 847**2 - (target.x - hip.x)**2 - (target.y - hip.y)**2
        z = min(z, height + sqrt(h) - hip.z)
    root = Vector((x,y,z))
    rig.place("Pelvis", pelvis, root)
    for k, s in SIDES:
        foot, pitch, toe = feet[k]
        rig.reach("Thigh"+k, "Shin"+k, foot, (1, s*(.17 if seated else .037), 0))
        angle = s*(.05 if moving else .135)
        rig.place("Foot"+k, rotate(0, pitch, angle))
        rig.place("Toe"+k, rotate(0, toe, angle))
    breath = 0 if clip == "Levers" else .012*sway
    roll = -.047*sway if moving else .026*shift/31 + breath
    chest_yaw = twist if seated else (-.24 if loaded else -1.1)*twist
    rig.place("Waist", rotate(roll*.45, lean*.77, -.15*twist))
    chest = rotate(roll, lean + breath, chest_yaw)
    rig.place("Chest", chest)
    nod = .020*sin(2*tau*q) if moving else .041*beat
    rig.place("Neck", rotate(roll*.6, lean+.095, .55*look))
    rig.place("Head", rotate(roll*.33, dip+nod, look + .055*sway))
    case = root + Vector((406, 0, 326))
    rig.place("CargoSocket", rotate(.013*sway, .009*beat, .19*chest_yaw), case)
    for k, s in SIDES:
        rig.place("Clavicle"+k, chest @ rotate(.042*s, 0, -.091*s if controls or loaded else 0))
        if loaded:
            # The fingertips support the underside while the wrists and
            # thick cuffs stay just outside the two 320 mm half-widths.
            target = case + rig.rotation["CargoSocket"] @ Vector((-62, s*334, -219))
            rig.grip(k, s, target, (.574, -.819*s, .05), (0,0,1), -.18, (-.82, 1.35*s, -.90))
        elif clip == "Helm":
            rig.grip(k, s, (560, s*255, 1158), (1,0,-.12), (0,-s,-.18), 1.31)
        elif clip == "Valve":
            wind_valve(rig, k, s, phase)
        elif clip == "Levers":
            angle = .4 - .8*phase
            target = (350 - 460*sin(angle), 170 if s > 0 else -220, 740 + 460*cos(angle))
            rig.grip(k, s, target, (1,-s*.35,-.52), (0,-s,-.38), 1.34)
        elif seated:
            if small:
                rig.grip(k,s,(397+12*s, s*43, 651+15*s+2*sway), (.54,-s*.9,-.24), (0,0,-1), .38)
            else:
                rig.grip(k,s,(265+s*57, s*131, 632-14*s+3*sway), (.9,-s*.39,-.18), (0,0,-1), .24)
        elif not moving and role == "dispatcher" and s < 0:
            rig.grip(k, s, (78,-133,1586), (-.65,.22,1), (0,1,0), .38, (.7,-.64,-1))
        elif not moving and role == "medic" and s > 0:
            rig.grip(k, s, (174,120,1284), (-.4,-.27,.9), (-1,-.3,0), .72, (-.75,.48,-1))
        elif not moving and role == "child":
            rig.grip(k, s, (202,-s*47,1165+s*35), (0,-s,.17), (-1,0,0), .57, (0,s,-1))
        elif not moving and role == "father" and s < 0:
            rig.grip(k, s, (173,-22,1106), (0,1,-.12), (-1,0,0), .45)
        elif not moving and role == "engineer" and s < 0:
            rig.grip(k, s, (32,-227,1007), (.77,.12,-.64), (0,1,0), .7, (-1,-.48,-.5))
        else:
            drive = -s * (.76 if running else .443) * beat if moving else .06*s + breath
            elbow = (1.39 - .27*drive - .12*s*sway if running else
                     .38 + .117*drive if moving else .29 + (.025+s*.08)*beat)
            arm = rotate(s * (.147 if moving else .177), .160 + drive, .23*chest_yaw)
            fore = arm @ rotate(-s*.095, -elbow, -.069*s)
            palm = fore @ rotate(.018*s, .118, .36*s)
            rig.place("Arm"+k, arm)
            rig.place("Forearm"+k, fore)
            rig.place("Hand"+k, palm)
            rig.place("Fingers"+k, palm @ rotate(-s*(.78 if running else .42)))


def animate(rig):
    clips = {"Idle": 105, "Walk": 30, "Carry": 34, "Run": 21, "CarryIdle": 105,
             "Sit": 114, "SitChild": 93, "Helm": 96, "Levers": 30, "Valve": 30}
    clips.update({"Idle_" + role: 120 for role in PEOPLE})
    anim = rig.obj.animation_data_create()
    for name, frames in clips.items():
        action = bpy.data.actions.new(name)
        anim.action = action
        frames *= 2
        interval = 1 if name in ("Run", "Valve") else 2 if frames < 180 else 6
        for n in range(0, frames + 1, interval):
            pose(rig, name, n / frames)
            for bone in rig.obj.pose.bones:
                bone.keyframe_insert("rotation_quaternion", frame=n+1)
                if bone.name in ("Pelvis", "CargoSocket"):
                    bone.keyframe_insert("location", frame=n+1)
        anim.action = None
        track = anim.nla_tracks.new()
        track.name = name
        track.strips.new(name, 1, action)
        track.mute = True
    return clips


def split_levers(path, clips):
    """Index the lever performance by arm, reusing the same glTF accessors.

    The west track owns the common stance. No bone is written twice when
    the viewer samples the two controls at different angles.
    """
    data = path.read_bytes()
    size = struct.unpack_from("<I", data, 12)[0]
    doc = json.loads(data[20:20+size])
    tracks = {a["name"]: a for a in doc["animations"]}
    nodes = [n["name"] for n in doc["nodes"]]
    if set(tracks) != set(clips) or any("Role_"+role not in nodes for role in PEOPLE):
        raise ValueError("Incomplete cast export")
    source = tracks["Levers"]
    right = {"ClavicleR", "ArmR", "ForearmR", "HandR", "FingersR"}
    for name in ("LeversWest", "LeversEast"):
        channels, samplers = [], []
        for channel in source["channels"]:
            is_right = nodes[channel["target"]["node"]] in right
            if is_right == (name == "LeversEast"):
                channels.append({**channel, "sampler": len(samplers)})
                samplers.append(source["samplers"][channel["sampler"]])
        doc["animations"].append({"name": name, "channels": channels, "samplers": samplers})
    metadata = json.dumps(doc, separators=(",", ":")).encode()
    metadata += b" " * (-len(metadata) % 4)
    chunks = data[20+size:]
    header = struct.pack("<4sIII4s", b"glTF", 2, 20+len(metadata)+len(chunks), len(metadata), b"JSON")
    path.write_bytes(header + metadata + chunks)


def build():
    if not bpy.app.background:
        raise RuntimeError("Run people.py in a separate blender --background process")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.context.scene.render.fps = 60
    rig = Rig()
    material = bpy.data.materials.new("WeatheredCloth")
    material.use_nodes = True
    material.use_backface_culling = True
    nodes = material.node_tree.nodes
    paint = nodes.new("ShaderNodeVertexColor")
    paint.layer_name = "Oil"
    shader = nodes["Principled BSDF"]
    shader.inputs["Roughness"].default_value = .97
    shader.inputs["Specular IOR Level"].default_value = .11
    material.node_tree.links.new(paint.outputs["Color"], shader.inputs["Base Color"])
    for role in PEOPLE:
        dress(role, rig.obj, material)
    clips = animate(rig)
    DEST.parent.mkdir(parents=True, exist_ok=True)
    result = bpy.ops.export_scene.gltf(
        filepath=str(DEST), export_format="GLB", export_yup=True,
        export_animations=True, export_animation_mode="NLA_TRACKS",
        export_force_sampling=True, export_frame_range=False,
        export_anim_slide_to_zero=True, export_optimize_animation_size=True,
        export_skins=True, export_def_bones=False,
    )
    if "FINISHED" not in result:
        raise RuntimeError("glTF export aborted")
    split_levers(DEST, clips)


if __name__ == "__main__":
    build()
