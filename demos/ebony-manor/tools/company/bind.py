"""Offline GLB skin builder. Existing meshes, attributes and material references are kept."""
from __future__ import annotations
import argparse
from functools import partial
import hashlib
import json
import struct
import sys
from pathlib import Path
import numpy as np
from suit import rig, skin

ROOT = Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "game/art/people"
ROLES = ("butler", "pianist", "merchant", "writer", "host", "old_lady",
         "gardener", "hunter", "doctor", "nurse", "maid", "cook")


def bind(name, raw, src):
    magic, version, total, size, kind = struct.unpack_from("<4s4I", raw, 0)
    if magic != b'glTF' or version != 2 or len(raw) != total or kind != 0x4E4F534A:
        raise ValueError(f"{src} must be a complete, locally materialized GLB")
    data = json.loads(raw[20:20+size])
    if data.get("skins") or data.get("animations") or len(data["buffers"]) != 1:
        raise ValueError(f"{src} should have a static bind pose")
    length = data["buffers"][0]["byteLength"]
    blob = bytearray(raw[28+size:28+size+length])

    def positions(index):
        a = data['accessors'][index]
        view = data['bufferViews'][a['bufferView']]
        if a["componentType"]!=5126 or a["type"]!="VEC3":
            raise ValueError(f"Unsupported position format: {src}")
        return np.ndarray((a["count"],3), dtype="<f4", buffer=raw,
                          offset=28+size+view.get("byteOffset",0)+a.get("byteOffset",0),
                          strides=(view.get("byteStride",12),4)).copy()

    def triangles(part):
        if "indices" not in part:
            return None
        a = data['accessors'][part["indices"]]
        view = data['bufferViews'][a['bufferView']]
        dt = np.dtype({5121: 'u1', 5123: '<u2', 5125: '<u4'}[a['componentType']])
        return np.ndarray((a["count"],), dtype=dt, buffer=raw,
                          offset=28+size+view.get("byteOffset",0)+a.get("byteOffset",0),
                          strides=(view.get("byteStride",dt.itemsize),)).reshape(-1,3)

    def accessor(values, shape, component, target=None):
        blob.extend(bytes(-len(blob)%4))
        view = {"buffer":0,"byteOffset":len(blob),"byteLength":values.nbytes}
        if target:
            view["target"] = target
        data["bufferViews"].append(view)
        blob.extend(values.tobytes())
        data["accessors"].append({"bufferView":len(data["bufferViews"])-1,"count":len(values),
                                  "type":shape,"componentType":component})
        return len(data["accessors"])-1

    entries = []
    for node in data['nodes']:
        if "mesh" not in node:
            continue
        if any(k in node for k in ("translation","rotation","matrix","scale")):
            raise ValueError(f"Bake transforms before skinning {src}:{node['name']}")
        mesh = data['meshes'][node['mesh']]
        for part in mesh['primitives']:
            mat = data["materials"][part["material"]].get("name","")
            label = f"{node.get('name','')} {mesh.get('name','')} {mat}".lower()
            attrib = part['attributes']
            entries.append((attrib, positions(attrib["POSITION"]), label, triangles(part)))
        node["skin"] = 0

    skeleton = rig(name, np.vstack([entry[1] for entry in entries]))
    joints = skeleton[0]
    for attr, points, label, faces in entries:
        order, weight = skin(name, points, label, skeleton, faces)
        attr["JOINTS_0"]=accessor(order,"VEC4",5121,34962)
        attr["WEIGHTS_0"]=accessor(weight,"VEC4",5126,34962)
    nodes = data['nodes']
    base = len(nodes)
    inverse = []
    for key, (i,parent,pos) in joints.items():
        translation = pos-joints[parent][2] if parent else pos
        nodes.append({"name":key,"translation":translation.tolist()})
        if parent:
            nodes[base+joints[parent][0]].setdefault("children",[]).append(base+i)
        mat = np.eye(4,dtype="<f4")
        mat[3,:3] = -pos
        inverse.append(mat.reshape(-1))
    ibm = accessor(np.array(inverse,dtype="<f4"),"MAT4",5126)
    data["scenes"][data.get("scene",0)]["nodes"].append(base)
    data["skins"]=[{"joints":list(range(base,len(nodes))),"skeleton":base,
                    "inverseBindMatrices":ibm,"name":"Posture"}]
    data["buffers"][0]["byteLength"]=len(blob)
    blob.extend(bytes(-len(blob)%4))
    header=json.dumps(data,separators=(',',':')).encode()
    header+=b' '*(-len(header)%4)
    return (struct.pack('<4s4I',b'glTF',2,28+len(header)+len(blob),len(header),0x4e4f534a)
            +header+struct.pack('<I4s',len(blob),b'BIN\0')+blob)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input",type=Path,default=DEFAULT)
    parser.add_argument("--output",type=Path,default=DEFAULT)
    parser.add_argument("--skip-face", action="store_true")
    parser.add_argument("--base-rig", action="store_true",
                        help="只绑骨架和表情，跳过针对指定版型的服装、手部与道具精修")
    parser.add_argument("--verify", action="store_true",
                        help="Rebuild in memory and compare against the rig and receipt without writing.")
    parser.add_argument("--manifest",type=Path,
                        help="Update a build receipt. Hashes refer to the precise input mesh, shape bank and output bytes.")
    parser.add_argument("roles",nargs="*")
    args=parser.parse_args()
    if not args.verify:
        args.output.mkdir(parents=True,exist_ok=True)
    receipt = {}
    if args.manifest and args.manifest.exists():
        receipt = json.loads(args.manifest.read_text(encoding='utf8'))
    addon = None
    face_path=ROOT/"tools/face/bind.py"
    if not args.skip_face:
        from importlib.util import spec_from_file_location, module_from_spec
        spec=spec_from_file_location("company_expression",face_path)
        addon=module_from_spec(spec)
        sys.modules[spec.name]=addon
        spec.loader.exec_module(addon)
    fitting = {}
    if addon and not args.base_rig:
        sys.path.insert(0, str(ROOT / "tools"))
        from art.refine import butler, clasp, collar, gloves, ladle, millinery, pianist, writer
        fitting = {"butler": [butler.refine], "pianist": [pianist.refine], "writer": [writer.refine]}
        # 后续轮次使用前一次精修的几何和材质槽，各工序独立核验输入摘要。
        for module in (millinery, collar):
            for role in module.BASE:
                fitting[role] = [partial(module.refine, role)]
        for role, module in (("gardener", gloves), ("cook", ladle), ("doctor", clasp)):
            fitting[role].append(partial(module.refine, role))
    failed = []
    for name in args.roles or ROLES:
        if name not in ROLES:
            parser.error("Unsupported role "+name)
        src=args.input/(name+".glb")
        raw=src.read_bytes()
        result=bind(name,raw,src)
        if addon:
            result=addon.attach(name,result)
        for fit in fitting.get(name, ()):
            result = fit(result)
        target=args.output/(name+"_rig.glb")
        shape_bank=face_path.with_name(name+".bin")
        record = {
            "source":src.name,
            "source_sha256":hashlib.sha256(raw).hexdigest(),
            "face_sha256":hashlib.sha256(shape_bank.read_bytes()).hexdigest()
                if not args.skip_face and shape_bank.is_file() and face_path.exists() else None,
            "rig":target.name,
            "rig_sha256":hashlib.sha256(result).hexdigest()
        }
        if args.verify:
            if not target.is_file() or target.read_bytes() != result:
                failed.append(str(target))
            if args.manifest and receipt.get(name) != record:
                failed.append(f"{args.manifest} / {name}")
            continue
        tmp=target.with_suffix(".tmp")
        tmp.write_bytes(result)
        tmp.replace(target)
        print(name,len(result))
        receipt[name]=record
    if failed:
        raise SystemExit("Rig inputs or outputs have changed: " + ", ".join(failed))
    if args.verify:
        print("Rebuilt and verified", len(args.roles or ROLES), "rigs in memory")
    elif args.manifest:
        args.manifest.write_text(json.dumps(receipt,indent=2,sort_keys=True)+"\n",encoding='utf8')

if __name__=="__main__":
    main()
