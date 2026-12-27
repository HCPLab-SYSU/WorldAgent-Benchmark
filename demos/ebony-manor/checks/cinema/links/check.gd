extends SceneTree
## 用 --headless --audio-driver Dummy --path game --script <本文件绝对路径> 运行。
const Links = preload("res://cinema/replay_links.gd")
const Transport = preload("res://main/transport.gd")
const Chronicle = preload("res://world/chronicle.gd")
# 终点为不含在内的第一帧。最后一个终点紧接 174 帧的门灯空镜。
const SPANS := [Vector2i(53106, 55028), Vector2i(55028, 55456), Vector2i(55456, 56346), Vector2i(57377, 57870)]
var errors := 0


class Canvas extends "res://ui/engraving.gd":
	var overlay = preload("res://ui/replay.gd").new()
	var track := Rect2()
	var event_until := 0.
	var sample: Dictionary

	func scrubbing():
		return false

	func label(_room):
		return "大厅"

	func _draw():
		hits.clear()
		overlay.draw(self, sample)


func check(ok: bool, reason: String):
	if not ok:
		printerr(reason)
		errors += 1


func _initialize():
	call_deferred("_run")


func _run():
	var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for i in 4:
		var span := Links.interval(data, i)
		var start := floori(span.x * data.fps + .00001)
		var end := floori(span.y * data.fps + .00001)
		check(Vector2i(start, end + 1) == SPANS[i], "重演首末帧 %d" % i)
		for space in data.spaces:
			check(space.start + space.duration <= start or space.start > end, "重演误入空镜 " + space.space)
		var action: String = ["shove", "strike", "shove", "flee"][i]
		var seen := false
		var frames := 0
		for cut in data.cuts:
			if cut.start <= end and cut.start + cut.duration > start:
				var scene: Dictionary = data.scenes[int(cut.scene)]
				check(scene.start == start and scene.place == ["study", "hall", "merchant", "gate"][i], "串场 %d" % i)
				seen = seen or cut.action == action
				check(cut.start == start + frames, "重演缺帧或重复 %d" % i)
				frames += int(cut.duration)
		check(frames == end + 1 - start, "重演没有完整覆盖原演出 %d" % i)
		check(seen, "缺少动作 %d" % i)
		check(Links.nearest([0., 80., 89., 154.][i] * 3600.) == i, "世界时间 %d" % i)
		print("场次 ", i, " 含首尾帧 ", start, "–", end)
	check(Links.nearest(152. * 3600.) == 3, "雪停")
	check(Links.interval(data, -1) == Vector2.ZERO and Links.interval(data, 4) == Vector2.ZERO, "越界")
	var g := Canvas.new()
	var recording := {"duration": 154. * 3600., "events": []}
	var reel := Transport.new(recording.duration)
	g.sample = {
		"keys": g, "stage": g, "reel": reel, "recording": recording, "book": Chronicle.new(recording),
		"reading": {"marks": []}, "time": 1., "sheet": "", "roaming": false, "pointed": "",
		"previous_view": {"room": "hall"}, "cast": {"LABELS": {}},
		"rig": {"mode": "room", "room": "hall", "yaw": 0., "prop": ""}
	}
	root.add_child(g)
	g.configure()
	for size in [Vector2(1600, 900), Vector2(2112, 1188)]:
		g.w = size.x
		g.h = size.y
		g.cursor = Vector2(g.w - 50., 44.)
		for film in [false, true]:
			reel.cinema(film)
			reel.running = film
			for state in ["closed", "open", "sheet"]:
				g.sample.links_open = state != "closed"
				g.sample.sheet = "people" if state == "sheet" else ""
				g.overlay.clock.show(1.)
				g.queue_redraw()
				await process_frame
				await process_frame
				var ids := {}
				for hit in g.hits:
					ids[hit[1]] = hit[0]
				check("bookmark" in ids and "atlas" in ids, "原有导航")
				check(("reenact" in ids) == (state != "sheet"), "重演开关")
				for i in 4:
					check(("reenact/%d" % i in ids) == (state == "open"), "重演选项 %d" % i)
				for id in ids:
					if not id.begins_with("reenact"):
						continue
					check(g.action_at(ids[id].get_center()) == id, "命中 " + id)
					for other in ids:
						if id != other and other != "block":
							check(not ids[id].intersects(ids[other]), "重叠 " + id + " " + other)
	g.free()
	print("EBONY_LINKS ", "PASS" if not errors else "FAIL")
	quit(1 if errors else 0)
