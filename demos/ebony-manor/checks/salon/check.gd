extends SceneTree
## 仓库根目录运行 Godot --headless --audio-driver Dummy --path game --script ../checks/salon/check.gd
const Rehearsal = preload("res://walk/rehearsal.gd")
const Lens = preload("res://camera/lens.gd")
const Salon = preload("res://ui/salon.gd")
var act = Rehearsal.new()
var panel = Salon.new()
var rig
var failures := 0
var checks := 0


# 走位、镜头和对白均用游戏代码，略过加载三维演员。
class StandIn:
	var nodes = {"detective": {"visible": true}, "butler": {"visible": true}}

	var line := ""
	var duration := 0.

	func walk(_p, _h, _yaw, _d, _dt, _clock, _person, _face, _target, _gain, _time, entry, length):
		line = entry
		duration = length


var cast = StandIn.new()


func _initialize():
	call_deferred("_run")


func check(ok: bool, note: String):
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL ", note)


func visit(id: String):
	act.visit(id)
	for tick in 480:
		act.advance(1. / 30., Vector2.ZERO, false, rig, cast)
		if act.current:
			break
	check(act.target == id and not act.words.is_empty(), "到达 " + id)
	check(cast.line == act.current and cast.duration == act.duration and cast.duration > 0., "台词和动作同步 " + id)
	check(act.pilot.point.distance_to(act.PLACES[id][3]) < .01, "站位 " + id)


func branch(id: String, selections: Array, ending: String):
	visit(id)
	check(act.current == id, "首轮 " + id)
	act.pick(-1, rig)
	check(act.current == id, "空格不能代选")
	for i in selections:
		act.pick(i, rig)
	check(act.current == ending, "首轮分支 " + ending)
	act.close(rig)
	check(act.waltz.endings.get(id) == ending and rig.radius == 0., "收束 " + ending)


func check_framing():
	rig.walk()
	act.reset()
	var start: Vector2 = act.pilot.point
	var wide := Vector3(rig.yaw, rig.tilt, rig.span)
	rig.switch_walk_view(start)
	rig.apply()
	check(rig.walking_close() and rig.lens.projection == Camera3D.PROJECTION_PERSPECTIVE, "试走切近身")
	var centre: Vector3 = Rehearsal.Level.WALK_PLANE + Vector3(start.x, 0., start.y)
	for i in 16:
		rig.rotate(Vector2(PI / (.0053 * 8.), 0.))
		rig.apply()
		for height in [0., 1.85]:
			var point: Vector3 = centre + Vector3.UP * height
			var ndc: Vector3 = rig.lens.to_local(point)
			var margin := -ndc.z * tan(deg_to_rad(rig.lens.fov) * .5) - absf(ndc.y)
			check(-ndc.z > rig.lens.near and margin > .05, "近身转一周保留头顶和脚下")
	rig.zoom(-15.)
	rig.rotate(Vector2(36., 5.))
	var detail := Vector3(rig.yaw, rig.tilt, rig.span)
	rig.switch_walk_view(start)
	check(wide.is_equal_approx(Vector3(rig.yaw, rig.tilt, rig.span)), "全景独立构图")
	rig.switch_walk_view(start)
	check(detail.is_equal_approx(Vector3(rig.yaw, rig.tilt, rig.span)), "近身独立构图")
	visit("pianist")
	check(not rig.walking_close() and rig.radius > 0., "近身转对白")
	rig.switch_walk_view(act.pilot.point)
	act.pick(1, rig)
	act.close(rig)
	check(rig.walking_close() and detail.is_equal_approx(Vector3(rig.yaw, rig.tilt, rig.span)), "对白复位")
	rig.walk()
	check(not rig.walking_close() and rig.radius == 0., "试走镜头复位")


func _run():
	rig = Lens.new(root, null)
	check_framing()
	rig.walk()
	act.reset()
	act.visit("clock")
	act.advance(.1, Vector2.RIGHT, false, rig, cast)
	check(not act.approach and act.pilot.route.is_empty(), "行走中取消")
	visit("pianist")
	act.pick(0, rig)
	act.pick(-1, rig)
	act.close(rig)
	visit("butler")
	act.pick(0, rig)
	act.close(rig)
	for id in ["pianist", "butler"]:
		visit(id)
		check(act.current == ("rhythm" if id == "pianist" else "tea"), "分别续谈 " + id)
		act.pick(-2, rig)
		check(act.waltz.suggestion() == id, "优先续谈刚才的对象 " + id)
	check(act.waltz.endings.is_empty(), "中断没有算作谈完")

	for line in Rehearsal.Waltz.CALLBACKS:
		act.reset()
		var id = Rehearsal.LINES[line][0]
		var path = [1, -1] if line in ["case_answer", "game"] else [0, -1, int(line in ["author", "later"])]
		branch(id, path, line)
		visit(id)
		var greeting = act.words
		act.close(rig)
		var prop = Rehearsal.Waltz.CALLBACKS[line][0]
		check(act.waltz.suggestion() == prop, "按首轮回答指路 " + line)
		visit(prop)
		act.pick(-1, rig)
		visit(id)
		check(act.current == "reprise" and greeting != act.words, "见物接话 " + line)
		act.close(rig)

	for choice in 2:
		act.reset()
		branch("pianist", [0, -1, 1], "author")
		check(act.waltz.suggestion() == "desk", "署名引向绿罩台灯")
		branch("butler", [1, -1], "game")
		for i in 5:
			var id = act.waltz.suggestion()
			check(id in act.DETAILS and not panel._hint(act, id).is_empty(), "引导 " + id)
			visit(id)
			var first = act.words
			act.pick(-1, rig)
			visit(id)
			check(first != act.words and not cast.nodes.detective.visible, "复看 " + id)
			act.close(rig)
		check(act.waltz.ready() and act.waltz.suggestion() == "pianist", "末拍邀请")
		visit("pianist")
		act.pick(-1, rig)
		act.close(rig)
		visit("pianist")
		check(act.current == "finale" and act.choices.size() == 2, "接续末拍")
		act.pick(choice, rig)
		act.pick(-1, rig)
		check(act.waltz.coda == ("ember" if choice == 0 else "pause") and not act.waltz.suggestion(), "曲终")
		visit("butler")
		check(act.words == Rehearsal.Waltz.CODA[act.waltz.coda][1], "管家回应末拍")
		act.reset()
		rig.walk()
		check(not act.current and not act.toast and act.waltz.suggestion() == "pianist", "离场重置")
		check(act.waltz.seen.is_empty() and act.waltz.paused.is_empty(), "清空试走状态")
	print("EBONY_SALON checks=", checks, " failures=", failures)
	quit(int(failures != 0))
