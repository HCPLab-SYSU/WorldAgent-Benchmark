extends RefCounted
## 摄影完成后读取鞋骨。只有抬脚期间确实走了一段路，落下时才发声。
const Acoustics = preload("res://audio/acoustics.gd")
const LEVEL := {"stone": .26, "oak": .215, "rug": .115, "drift": .185}
const CHANNELS := 8
var _previous := -1.
var _scene := -1
var _tracks := {}
var _channel := 0


func sync(mix, cast, lens: Camera3D, cut: Dictionary, cue: Dictionary) -> void:
	var dt: float = cue.seconds - _previous
	_previous = cue.seconds
	# 换字幕或配音会原位重投同一帧。脚还悬着时保留已经走过的距离。
	if (cue.seek and dt != 0.) or dt < 0. or dt > .5 or cut.scene != _scene:
		_tracks.clear()
	_scene = cut.scene
	if not cast.is_visible_in_tree() or cue.muted or cue.volume <= 0.:
		_tracks.clear()
		return
	if not cue.playing or dt == 0.:
		return
	for id in cast.nodes:
		var actor: Node3D = cast.nodes[id]
		if not actor.visible:
			_tracks.erase(id)
			continue
		var p := actor.global_position
		var at := Vector2(p.x, p.z)
		var state: Dictionary = _tracks.get(id, {})
		if state.is_empty() or at.distance_to(state.at) > 6. * dt:
			_tracks[id] = {"at": at, "lift": [null, null], "height": [0., 0.], "count": 0}
			continue
		if state.at == at and state.lift[0] == null and state.lift[1] == null:
			continue
		var previous: Vector2 = state.at
		state.at = at
		var sk: Skeleton3D = cast.attention[id]._sk
		if not sk.is_visible_in_tree():
			_tracks.erase(id)
			continue
		var shoes := ["RShoe", "LShoe"] if id == "detective" else ["ShoeR", "ShoeL"]
		for side in 2:
			var bone := sk.find_bone(shoes[side])
			var ankle := sk.global_transform * sk.get_bone_global_pose(bone).origin
			var rest := sk.global_transform * sk.get_bone_global_rest(bone).origin
			var lift := ankle.y - rest.y
			var before: float = state.height[side]
			state.height[side] = lift
			if state.lift[side] == null:
				if lift > .018:
					state.lift[side] = at
			elif lift <= .003:
				var travel := at.distance_to(state.lift[side])
				state.lift[side] = null
				# 入画时可能恰好跨过画边。按脚踝落过阈值时的躯干位置判断。
				var hit := previous.lerp(at, inverse_lerp(before, lift, .003))
				var chest := Vector3(hit.x, p.y + 1.12, hit.y)
				var shoulder := lens.global_basis.x * .18
				if travel < .055 or not (lens.is_position_in_frustum(chest + shoulder)
						or lens.is_position_in_frustum(chest - shoulder)):
					continue
				ankle.y = p.y
				_play(mix, ankle, lens.global_position.distance_to(ankle), id.hash() + state.count)
				state.count += 1


func _play(mix, point: Vector3, distance: float, variation: int) -> void:
	var floor_id := Acoustics.surface(point, Acoustics.room(point))
	var gain: float = LEVEL[floor_id] * (1. - smoothstep(1., 10., distance))
	# 给对白、关键道具声和听证时的静场留出空间。
	gain *= lerpf(1., .43, mix._duck) * mix._score_level
	if gain < .002:
		return
	# 由 Mix 统一暂停、跳时中断和释放。按落脚顺序轮换，离线录制也不依赖声卡进度。
	var label := "Footfall%d" % _channel
	var player := mix.get_node_or_null(label) as AudioStreamPlayer
	if not player:
		player = mix._player(label)
	_channel = (_channel + 1) % CHANNELS
	player.stream = mix._library.clip("res://audio/%s%d.ogg" % [floor_id, variation % 4])
	player.pitch_scale = .954 + .012 * ((variation * 7) % 9)
	player.volume_linear = gain
	if player.stream:
		player.play()
