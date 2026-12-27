extends RefCounted

# The authored landscape reaches roughly 120 m from the manor. The lower
# edge of this continuous mountain mesh overlaps that surface underground.
const ORIGIN := Vector2(0.0, 10.0)
const SLICES := 1024
const RINGS := 112
const SECTORS := 10
const RIDGES := 16
const COLUMNS := SLICES / RIDGES
const GROVE_PARTS := 3

var _rock := FastNoiseLite.new()
var _slope := FastNoiseLite.new()
var _rng := RandomNumberGenerator.new()

func build(root: Node3D, rock: Material, pine: Material) -> void:
	_rng.seed = 186102
	_rock.seed = 377
	_rock.frequency = 0.0065
	_rock.fractal_type = FastNoiseLite.FRACTAL_RIDGED
	_rock.fractal_octaves = 6
	_rock.fractal_gain = 0.46
	_slope.seed = 1889
	_slope.frequency = 0.0061
	_slope.fractal_octaves = 4
	# The original 360° bounding box intersected every outdoor camera. Separate
	# contiguous sectors let the renderer reject entire ridges behind the lens.
	var faces := _indices()
	for i in RIDGES:
		var mountain := MeshInstance3D.new()
		mountain.mesh = _ranges(i * COLUMNS, faces)
		mountain.material_override = rock
		mountain.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		root.add_child(mountain)
	var near := _spruce(20, 10)
	var far := _spruce(13, 8)
	for i in SECTORS:
		_grove(root, pine, near, i, 56., 107., 95)
		_grove(root, pine, far, i, 103., 165., 144)

func _height(p: Vector2, r: float) -> float:
	var cut := _rock.get_noise_2d(p.x, p.y)
	var peak := _slope.get_noise_2d(p.x, p.y)
	var foothills := smoothstep(76., 128., r) * (18. + 6. * cut + 9. * peak)
	var massif := smoothstep(114., 263., r) * (31. + 37. * cut + 41. * peak)
	return -5. + foothills + massif

func _indices() -> PackedInt32Array:
	var indices := PackedInt32Array()
	indices.resize(COLUMNS * RINGS * 6)
	for j in RINGS:
		for k in COLUMNS:
			var id := j * (COLUMNS + 1) + k
			var idx := (j * COLUMNS + k) * 6
			indices[idx] = id
			indices[idx + 1] = id + COLUMNS + 1
			indices[idx + 2] = id + 1
			indices[idx + 3] = id + 1
			indices[idx + 4] = id + COLUMNS + 1
			indices[idx + 5] = id + COLUMNS + 2
	return indices


func _ranges(first: int, faces: PackedInt32Array) -> ArrayMesh:
	var vertices := PackedVector3Array()
	vertices.resize((RINGS + 1) * (COLUMNS + 1))
	for k in COLUMNS + 1:
		# Re-evaluate the identical sample on each edge, including the 0/2π seam.
		var axis := Vector2.from_angle(TAU * ((first + k) % SLICES) / SLICES)
		for j in RINGS + 1:
			var r := 75.0 + j * 2.8
			var delta := axis * r
			var p := ORIGIN + delta
			var id := j * (COLUMNS + 1) + k
			vertices[id] = Vector3(p.x, _height(delta, r), p.y)
	var data := []
	data.resize(Mesh.ARRAY_MAX)
	data[Mesh.ARRAY_VERTEX] = vertices
	data[Mesh.ARRAY_INDEX] = faces
	var result := ArrayMesh.new()
	result.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
	return result

func _grove(root: Node3D, mat: Material, mesh: Mesh, sector: int,
	inner: float, outer: float, count: int) -> void:
	# Preserve the order of all RNG calls. Rebatch only after each tree has
	# received its authored position, height, yaw and tint.
	var groups := []
	for n in GROVE_PARTS:
		groups.append([])
	for k in count:
		var r := _rng.randf_range(inner, outer)
		var offset := _rng.randf()
		var delta := Vector2.from_angle(TAU * (sector + offset) / SECTORS) * r
		var p := ORIGIN + delta
		# Account for the existing rolling snowbanks by burying the trunk
		# and extending the crown. Preserve camera clearance on the south.
		if p.y > 0.0 and r < 74.0:
			r += 20.0
			delta = delta.normalized() * r
			p = ORIGIN + delta
		var ground := _height(delta, r)
		var y := maxf(-1.9, ground - 2.5)
		var mass := _slope.get_noise_2d(p.x * 3., p.y * 3.)
		var size := _rng.randf_range(6.0, 15.5) * (1.0 + .35 * mass)
		var h := size + clampf(6.5 - y, 0., 9.)
		var w := h * _rng.randf_range(.69, 1.18)
		var basis := Basis(Vector3.UP, _rng.randf() * TAU).scaled(Vector3(w, h, w))
		var index := mini(GROVE_PARTS - 1, int(offset * GROVE_PARTS))
		groups[index].append([Transform3D(basis, Vector3(p.x, y, p.y)), Color(_rng.randf_range(.63, 1.29), 0., 0.)])
	for group in groups:
		if not group.is_empty():
			_plant(root, mat, mesh, group)


func _plant(root: Node3D, mat: Material, mesh: Mesh, group: Array):
	var trees := MultiMesh.new()
	trees.mesh = mesh
	trees.transform_format = MultiMesh.TRANSFORM_3D
	trees.use_custom_data = true
	trees.instance_count = group.size()
	for i in group.size():
		trees.set_instance_transform(i, group[i][0])
		trees.set_instance_custom_data(i, group[i][1])
	var stand := MultiMeshInstance3D.new()
	stand.multimesh = trees
	stand.material_override = mat
	stand.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(stand)

func _tuft(s: SurfaceTool, p: Vector3, n: Vector3, cap: float, ao: float) -> void:
	s.set_normal(n)
	s.set_color(Color(cap, ao, clampf(p.y, 0., 1.)))
	s.add_vertex(p)

func _spruce(tiers: int, branches: int) -> Mesh:
	var s := SurfaceTool.new()
	s.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in 6:
		var a := TAU * i / 6.
		var n := Vector3(cos(a), 0., sin(a))
		_tuft(s, n * .014, n, 0., .1)
		_tuft(s, n.rotated(Vector3.UP, TAU / 6.) * .014, n, 0., .1)
		_tuft(s, Vector3.UP, n, .48, .7)
	for j in tiers:
		var t := float(j) / tiers
		var level := .18 + .82 * t
		var count := branches - int(t * branches * .49)
		for i in count:
			var a := TAU * (float(i) / count + .382 * j) + _rng.randf_range(-.12,.12)
			var n := Vector3(cos(a), 0., sin(a))
			var span := .205 * pow(1.0 - t, .81) * _rng.randf_range(.59, 1.29)
			var side := n.cross(Vector3.UP) * span * _rng.randf_range(.18,.37)
			var pivot := Vector3.UP * (level + _rng.randf_range(-.023, .024))
			var tip := pivot + n * span - Vector3.UP * span * _rng.randf_range(.18,.55)
			var drop := Vector3.UP * (.009 + .124 * span)
			var left := pivot.lerp(tip, .71) - side - drop
			var right := pivot.lerp(tip, .78) + side - drop * .75
			var ridge := pivot.lerp(tip,.56) + drop * .39
			var snow := _rng.randf_range(.48, 1.)
			for wing in [left, right]:
				_tuft(s, pivot, n, .09, .18)
				_tuft(s, wing, n, .07, .48)
				_tuft(s, ridge, n, snow, .99)
				_tuft(s, ridge, n, snow, .94)
				_tuft(s, wing, n, .17, .33)
				_tuft(s, tip, n, .42, .68)
				if tiers > 14:
					# Outer sprays droop beyond the weight-bearing stem.
					_tuft(s, tip, n, .27, .64)
					_tuft(s, wing, n, .05, .3)
					_tuft(s, wing + n * (.18 * span) - drop, n, 0., .02)
	s.index()
	return s.commit()
