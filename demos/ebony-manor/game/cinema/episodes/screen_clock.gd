extends Node
## 摄影用的四座钟。银幕可以回到第一天清晨甚至前一晚，案件采样仍从零开始。
const Clockwork = preload("res://manor/clockwork.gd")
const Mantel = preload("res://cinema/episodes/mantel.gd")
const Lens = preload("res://cinema/lens.gd")
var _lens := Lens.new()
var _mantel: Mantel
var _floor: Array[Clockwork] = []
var _saved: Array[float] = []


func _init(mantel: Mantel = null) -> void:
	_mantel = mantel


func capture(stage: Node3D, mantel: Mantel = null) -> void:
	if not _floor.is_empty():
		return
	if mantel:
		_mantel = mantel
	if not _mantel:
		_mantel = Mantel.new()
		add_child(_mantel)
	# A first screening can follow a detective session which never needed the salon.
	stage.salon.furnish()
	_floor.assign([stage.sections.hall._hall._clock, stage.salon._furniture._clock])
	for clock in _floor:
		_saved.append(clock._last)


# 以案件起点 07:36 为零。负值仅用于旋转网格，不传给 Timeline 或布景。
static func elapsed(scene: Dictionary, cut: Dictionary, index: int) -> float:
	# 开头、艾琳回忆与供述中的同一时刻共用一个读数。
	match index:
		0, 1, 2, 3, 4, 380, 381: return _morning(4)
		5, 6, 7, 8, 9, 40, 382: return _morning(5)
		10, 11, 12, 13, 14, 41, 383, 384, 385: return _morning(7)
		15, 16: return _morning(30)
		386: return _morning(15)
	if index >= 17 and index < 27:
		return 0.
	if index >= 27 and index < 37:
		return -12. * 3600.
	if index >= 372 and index < 380:
		return _morning(0)
	# 回房和安顿相隔十分钟，两镜可以沿用同一组卧室布景。
	if index == 212 or index == 213:
		return 76. * 3600. + (600. if index == 213 else 0.)
	if cut.has("world_time"):
		return cut.world_time
	if index >= 174 and index < 181:
		# 会客室翻面落针，等过三分钟后才听见杯声。
		return scene.time + 180.
	if index >= 232 and index < 239:
		return 80. * 3600. + 600.
	if index >= 254 and index < 263:
		return 98. * 3600. + 600.
	return scene.time


static func _morning(minute: int) -> float:
	return 7. * 3600. + minute * 60. - Clockwork.START


func compose(rig, stage: Node3D, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [5, 41] or cut.shot != "view:clock":
		return false
	capture(stage)
	# 两次回到同一个盘面，观众可以直接比较分针。沿盘面法线微推，保持刻度无透视偏转。
	var hand := _floor[0]._minute
	var front := hand.global_basis.z.normalized()
	var hub := hand.global_position - front * .007
	var t := smoothstep(0., 1., (seconds * 30. - cut.start) / cut.duration)
	var radius := lerpf(1.04, .997, t)
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	_lens._place(rig, "hall", hub + front * radius, hub, radius * .4)
	return true


static func at(scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> float:
	if index != -1:
		return elapsed(scene, cut, index)
	var fraction := clampf((seconds * 30. - cut.start) / cut.duration, 0., 1.)
	var span := fposmod(float(cut.dusk) - float(cut.dawn), 86400.)
	return float(cut.dawn) + span * fraction - Clockwork.START


func settle(stage: Node3D, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> void:
	capture(stage)
	var time := at(scene, cut, index, seconds)
	# reveal 已按布景时刻拨过可见钟，倒带或停在同一帧也要再校正。
	for clock in _floor:
		clock.set_elapsed(time)
	_mantel.settle(stage, time)


func restore() -> void:
	for i in _floor.size():
		if is_instance_valid(_floor[i]._minute) and is_instance_valid(_floor[i]._hour):
			_floor[i].set_elapsed(_saved[i])
	_floor.clear()
	_saved.clear()
	if is_instance_valid(_mantel):
		_mantel.restore()


func _exit_tree() -> void:
	restore()
