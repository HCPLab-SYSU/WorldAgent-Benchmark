extends SceneTree
## 在实际放映机里逐句测两种配音，补足 verify.gd 的单人动作及网格检查。
## 以 --headless --audio-driver Dummy、独立的 User 和 Local 运行。
const Lang = preload("res://locale/language.gd")
const INSERTS := ["01_053", "01_012", "02_027", "03_017", "03_023", "08_044"]
const HOST := ["01_056", "01_060", "01_061", "08_017", "08_019"]
var game
var film
var failures := 0
var lines := 0
var visible_lines := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, reason: String):
	if not ok:
		if failures < 12:
			printerr("FAIL ", reason)
		failures += 1


func _voice(id: String) -> float:
	if not game.cast.nodes.has(id) or not game.cast.nodes[id].is_visible_in_tree():
		return 0.
	var acting = film.picture.acting
	if acting._mouths.has(id):
		var mouth = acting._mouths[id]
		return mouth._part.get_blend_shape_value(mouth._start)
	var face = game.cast.faces[id]
	var gain := 0.
	for i in range(7, face._slots.size()):
		gain += face._mesh.get_blend_shape_value(face._slots[i])
	return gain


func _track(mode: int):
	Lang.audio_mode = mode
	var roles := {}
	var heard := []
	for c in film.data.cuts:
		if not c.voice:
			continue
		lines += 1
		var envelope := Lang.mouth(c)
		var id: String = c.speaker
		# 08_028 虽收在科尔的供述中，镜头内却是他本人在门外直接喊话。
		if (c.vo and c.id != "08_028") or c.id in INSERTS:
			film.seek((c.start + c.lead + envelope.length() * .5) / 30.)
			_check(is_zero_approx(_voice(id)), "画外音或特写带动现场口型 " + c.id)
			continue
		visible_lines += 1
		var peak := 0.
		for f in [envelope.find("9"), floori(envelope.length() * .25), floori(envelope.length() * .41),
				floori(envelope.length() * .57), floori(envelope.length() * .73), floori(envelope.length() * .85)]:
			if f >= 0:
				film.seek((c.start + c.lead + f + .1) / 30.)
				peak = maxf(peak, _voice(id))
		_check(peak > .005, "未检测到发音 " + c.id)
		roles[id] = true
		if id == "host":
			heard.append(c.id)
			for f in int(c.duration):
				film.seek((c.start + f) / 30.)
				var t := f - int(c.lead)
				var active := t >= 0 and t < envelope.length() and envelope.unicode_at(t) > 48
				_check((_voice(id) > .00001) == active, "主人口型错帧 %s/%d" % [c.id, f])
	_check(heard == HOST and roles.size() == 13, "两次回忆中的五句现场台词和十三位说话人")


func _run():
	if DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for n in 1200:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	film = game.feature
	film.silent = true
	film.clean = true
	var head: MeshInstance3D = game.cast.nodes.host.find_child("Portrait", true, false)
	var original := head.mesh
	var fabric := head.get_active_material(0) as ShaderMaterial
	var finish = fabric.get_shader_parameter(&"eye_surface")
	film.begin(0.)
	for mode in [1, 2]:
		_track(mode)
		for i in [15, 16]:
			film.seek(film.data.cuts[i].start / 30.)
			_check(head.is_visible_in_tree(), "发现现场缺少维克多")
			for k in head.get_blend_shape_count():
				_check(is_zero_approx(head.get_blend_shape_value(k)), "返回现场后表情未恢复")
			_check(fabric.get_shader_parameter(&"eye_surface") == finish, "返回现场后眼部材质未恢复")
	film.leave()
	_check(head.mesh == original and head.get_active_material(0) == fabric, "原案模型未归还")
	_check(lines == 654 and visible_lines == 592, "两套配音的总句数或出镜句数")
	print("EBONY_VOICES lines=", lines, " onscreen=", visible_lines, " failures=", failures)
	game.queue_free()
	await process_frame
	quit(int(failures != 0))
