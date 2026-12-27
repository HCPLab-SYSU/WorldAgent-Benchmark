extends SceneTree
## 复用实际的装配与缩放规则。逐室释放，离线烘焙不启动游戏或载入演员。
const Room = preload("res://manor/room.tscn")
const Furnish = preload("res://manor/furnish.gd")


class Plain:
	extends RefCounted

	func finish(_p: Dictionary):
		return null


var stream: FileAccess
var parts := []


func _initialize():
	_capture.call_deferred()


func _write(item: Node3D, region: String, kind: String, side := -1):
	if item is MeshInstance3D and item.mesh is ArrayMesh:
		for i in item.mesh.get_surface_count():
			var arrays: Array = item.mesh.surface_get_arrays(i)
			var v: PackedVector3Array = item.global_transform * arrays[Mesh.ARRAY_VERTEX]
			var ids := PackedInt32Array()
			if arrays[Mesh.ARRAY_INDEX] != null:
				ids = arrays[Mesh.ARRAY_INDEX]
			parts.append([region, kind, side, stream.get_position(), v.size(), ids.size()])
			stream.store_buffer(v.to_byte_array())
			stream.store_buffer(ids.to_byte_array())
	for child in item.get_children():
		if child is Node3D and not child.is_queued_for_deletion():
			_write(child, region, kind, side)


func _capture():
	stream = FileAccess.open("res://mesh.dat", FileAccess.WRITE)
	var scene = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for info in scene.assets:
		if info.id == "pine":
			continue
		var room = Room.instantiate()
		root.add_child(room)
		room.install(info, Plain.new(), scene.trees)
		for p in room.parts:
			if p.kind not in ["door", "roof"]:
				_write(p.view, info.id, p.kind, p.side)
		if room._hall:
			_write(room._hall, info.id, "music")
		room.free()
	var upper := Node3D.new()
	root.add_child(upper)
	upper.position = Vector3(-13.999, 3.88, -1.72)
	var furniture = Furnish.new()
	furniture.install(upper)
	_write(upper, "salon", "furniture")
	upper.free()
	stream.close()
	var index := FileAccess.open("res://parts.json", FileAccess.WRITE)
	index.store_string(JSON.stringify(parts))
	index.close()
	print("Captured ", parts.size(), " surfaces")
	quit()
