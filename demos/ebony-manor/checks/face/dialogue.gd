extends SceneTree
## 在独立的原生 game 副本中用 --headless --audio-driver Dummy --script <本文件绝对路径>。
## 补充 checks/cinema/acting 的逐句检查，专门覆盖强音、停顿、眼神方向与逆序重采样。
const Face = preload("res://actors/face/expression.gd")
const Speech = preload("res://cinema/acting/speech.gd")
var failures := 0


func _check(ok: bool, message: String) -> void:
	if not ok:
		if failures < 12:
			printerr(message)
		failures += 1


func _support(id: String) -> void:
	var seed := id.hash() % 97
	var prior: Array[Vector2] = []
	var changed := false
	for frame in 120:
		var t := frame / 30.
		var mouth := Speech.articulation(t, 1., 12. + t, seed, false)
		prior.append(mouth)
		_check(mouth.x > .4 and mouth.x <= 1. and absf(mouth.y) < 1., id + " 强音颌动或圆唇越界")
		changed = changed or not mouth.is_equal_approx(Speech.articulation(t, 1., 14.3 + t, seed, false))
	_check(changed, id + " 不同句子完全重复")
	_check(Speech.articulation(-.01, 1., 11.99, seed, false) == Vector2.ZERO, id + " 句前开口")
	_check(Speech.articulation(.5, 1., 12.5, seed, true) == Vector2.ZERO, id + " 倒地开口")
	for frame in range(119, -1, -1):
		var t := frame / 30.
		_check(Speech.articulation(t, 0., 12. + t, seed, false) == Vector2.ZERO, id + " 停顿未合唇")
		_check(Speech.articulation(t, 1., 12. + t, seed, false) == prior[frame], id + " 倒放口型偏移")


func _actor(id: String) -> void:
	var gltf := GLTFDocument.new()
	var state := GLTFState.new()
	if gltf.append_from_file("res://art/people/" + id + "_rig.glb", state) != OK:
		_check(false, id + " 无法读取人物模型")
		return
	var model := gltf.generate_scene(state) as Node3D
	if not model:
		_check(false, id + " 无法装配人物")
		return
	var face := Face.new(model, id)
	var lead := Face.MANNER.has(id)
	if face._slots.size() != (11 if lead else 3):
		_check(false, id + " 缺少表情通道")
		model.free()
		return
	var eyes := {"focus": 1., "strength": 1., "accent": .85, "listening": 0.,
		"dialogue": 0., "closure": 0., "gaze": Vector2.ZERO}
	var prior: Array[PackedFloat32Array] = []
	for frame in 120:
		var t := frame / 30.
		eyes.dialogue = t
		eyes.gaze = Vector2(-.41 if frame < 60 else .41, 0.)
		face.update(12. + t, 1., "warm", eyes)
		var v := face._mix.duplicate()
		prior.append(v)
		if v[0] < .5:
			_check(v[1] * eyes.gaze.x > 0. and absf(v[1]) < .466, id + " 侧视方向或幅度错误")
		if lead:
			var voiced := v[7] + v[8] + v[9] + v[10]
			_check(voiced > .3 and voiced + v[6] < 1., id + " 强音整拍闭嘴或过驱")
	for frame in range(119, -1, -1):
		var t := frame / 30.
		eyes.dialogue = t
		eyes.gaze = Vector2(-.41 if frame < 60 else .41, 0.)
		eyes.closure = 1.
		eyes.listening = 1.
		face.update(12. + t, 0., "curious", eyes)
		var v := face._mix
		_check(v[0] == 1. and v[1] == 0. and v[2] == 0., id + " 闭眼后眼球仍偏移")
		if lead:
			_check(is_equal_approx(v[6], face._closed) and v[7] + v[8] + v[9] + v[10] == 0., id + " 听者跟读")
		eyes.closure = 0.
		eyes.listening = 0.
		face.update(12. + t, 1., "warm", eyes)
		_check(face._mix == prior[frame], id + " 重采样不一致")
	face.dispose()
	model.free()


func _initialize() -> void:
	if DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	for id in Speech.LIPS:
		_support(id)
		if id not in ["host", "old_lady"]:
			_actor(id)
	for id in Face.MANNER:
		_actor(id)
	print("Dialogue face failures: ", failures)
	quit(1 if failures else 0)
