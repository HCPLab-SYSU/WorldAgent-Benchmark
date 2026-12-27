extends SceneTree
## Load the same batched meshes, replacement GLBs and hall add-ons as the
## production rooms. Export non-shaded triangle vertices in global metres.
const Room = preload("res://manor/room.tscn")
const Timeline = preload("res://world/timeline.gd")


class NoSurface:
	extends RefCounted

	func finish(_p: Dictionary):
		return null


var parts: Array = []
var tracks: Array = []
var stream: FileAccess


func _initialize() -> void:
	_capture.call_deferred()


func _geometry(item: Node3D, region: String, kind: String, tag: String) -> void:
	if item is MeshInstance3D and item.mesh is ArrayMesh:
		var model: ArrayMesh = item.mesh
		for i in model.get_surface_count():
			var data: Array = model.surface_get_arrays(i)
			var vertices: PackedVector3Array = item.global_transform * data[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = data[Mesh.ARRAY_INDEX]
			var mat := item.get_active_material(i) as Material
			var surface: String = "" if mat == null else mat.resource_name
			parts.append(
				[
					region,
					kind,
					tag,
					String(item.name),
					surface,
					stream.get_position(),
					vertices.size(),
					idx.size()
				]
			)
			stream.store_buffer(vertices.to_byte_array())
			stream.store_buffer(idx.to_byte_array())
	for child in item.get_children():
		if child is Node3D and not child.is_queued_for_deletion():
			_geometry(child, region, kind, tag)


func _capture() -> void:
	var world := Timeline.new()
	for actor in world._actors:
		var name: String = actor._who
		var at: Dictionary = world.at(0.).poses[name]
		var previous := 0.0
		var origin := Vector2(at.x, at.z)
		for leg in actor._legs:
			if leg.start >= world.duration:
				break
			if leg.start > previous:
				tracks.append(
					[
						name,
						leg.source,
						leg.source,
						previous,
						leg.start,
						[[origin.x, origin.y]],
						0.,
						false,
						false
					]
				)
			var end_time: float = minf(leg.finish, world.duration)
			var stop: float = leg.length if end_time == leg.finish else leg.travel(end_time).x
			var points: Array = []
			for i in leg.points.size():
				if leg.offsets[i] >= stop:
					break
				points.append([leg.points[i].x, leg.points[i].y])
			origin = leg.at(stop)
			points.append([origin.x, origin.y])
			tracks.append(
				[
					name,
					leg.source,
					leg.target,
					leg.start,
					leg.finish,
					points,
					leg.length,
					leg.depart,
					leg.arrive
				]
			)
			previous = end_time
		if previous < world.duration:
			var cell: String = world.at(world.duration).poses[name].cell
			tracks.append(
				[
					name,
					cell,
					cell,
					previous,
					world.duration,
					[[origin.x, origin.y]],
					0.,
					false,
					false
				]
			)
	var scene = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	var doors = []
	stream = FileAccess.open("res://triangles.dat", FileAccess.WRITE)
	for info in scene.assets:
		if info.id in ["pine", "salon"]:
			continue
		var room = Room.instantiate()
		root.add_child(room)
		room.install(info, NoSurface.new(), scene.trees)
		for p in room.parts:
			if p.kind == "door":
				doors.append([info.id, p.side, p.anchor])
			_geometry(p.view, info.id, p.kind, p.get("slug", p.view.name))
		if room._hall:
			_geometry(room._hall, info.id, "concert", "extra")
		room.free()
	stream.close()
	var index = FileAccess.open("res://measurements.json", FileAccess.WRITE)
	index.store_string(
		JSON.stringify(
			{
				"parts": parts,
				"tracks": tracks,
				"doors": doors,
				"rooms": scene.directory,
				"duration": world.duration
			},
			"",
			true,
			true
		)
	)
	index.close()
	print(
		"Capture complete ",
		tracks.size(),
		" tracks, ",
		parts.size(),
		" surfaces, ",
		doors.size(),
		" door leaves"
	)
	quit(0)
