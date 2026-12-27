extends RefCounted

# These five props appear in both rooms with different transforms but the same
# materials. Stateful clocks, hearths, lamps, actors and evidence stay independent.
const SHARED_DECOR = [
	"res://art/salon/antique_ceramic_vase_01.glb", "res://art/salon/sofa.glb",
	"res://art/salon/armchair.glb", "res://art/salon/marble_bust_01.glb",
	"res://art/salon/fancy_picture_frame_01.glb"
]
static var _decor := {}


# Only for the opted-in clothing and furniture atlases. These imported glTF
# resources are private to the visit. Do not touch face, hair, printed clues,
# cut-coordinate textures, alpha masks or the dedicated evidence models.
static func trim_atlases(model: Node3D, clothes := false) -> int:
	var resized := 0
	for part: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		if not part.mesh:
			continue
		for i in part.mesh.get_surface_count():
			var mat := part.get_active_material(i) as StandardMaterial3D
			if not mat or mat.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
				continue
			if clothes and mat.resource_name != "Material_0":
				continue
			for texture in [mat.albedo_texture, mat.normal_texture, mat.roughness_texture, mat.metallic_texture, mat.ao_texture]:
				if not texture is ImageTexture or maxi(texture.get_width(), texture.get_height()) <= 1024:
					continue
				var image: Image = texture.get_image()
				if not image or image.is_empty() or image.is_compressed():
					continue
				var ratio := 1024. / maxi(image.get_width(), image.get_height())
				var has_mips := image.has_mipmaps()
				image.clear_mipmaps()
				image.resize(maxi(1, roundi(image.get_width() * ratio)), maxi(1, roundi(image.get_height() * ratio)), Image.INTERPOLATE_BILINEAR)
				if has_mips:
					image.generate_mipmaps(texture == mat.normal_texture)
				texture.set_image(image)
				resized += 1
	return resized


static func open(path: String) -> Node3D:
	if _decor.has(path):
		var existing: Node3D = _decor[path].node.get_ref()
		if existing and not existing.is_queued_for_deletion():
			var copy := existing.duplicate(0) as Node3D
			copy.transform = _decor[path].original
			copy.visible = true
			return copy
		_decor.erase(path)
	var document := GLTFDocument.new()
	var state := GLTFState.new()
	var err := document.append_from_file(path, state)
	if err != OK:
		push_error("Failed to load %s (%s)" % [path, err])
		return Node3D.new()
	var scene := document.generate_scene(state) as Node3D
	if scene and path in SHARED_DECOR:
		_decor[path] = {"node": weakref(scene), "original": scene.transform}
	return scene


static func bounds(model: Node3D) -> AABB:
	var result := AABB()
	var first := true
	for node in model.find_children("*", "MeshInstance3D", true, false):
		if not node.mesh:
			continue
		var local: Transform3D = model.global_transform.affine_inverse() * node.global_transform
		var box: AABB = local * node.mesh.get_aabb()
		if first:
			result = box
			first = false
		else:
			result = result.merge(box)
	return result


static func place(parent: Node3D, path: String, p: Vector3, h: float, yaw: float) -> Node3D:
	var model := open(path)
	parent.add_child(model)
	var box := bounds(model)
	if box.size.y <= 0:
		return model
	model.scale = Vector3.ONE * h / box.size.y
	model.rotation.y = deg_to_rad(yaw)
	model.position = p - model.basis * Vector3(box.get_center().x, box.position.y, box.get_center().z)
	return model
