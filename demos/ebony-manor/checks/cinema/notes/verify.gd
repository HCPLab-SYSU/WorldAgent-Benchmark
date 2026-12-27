extends SceneTree

const Lang = preload("res://locale/language.gd")
const Notebook = preload("res://cinema/notebook.gd")
class Engraving extends "res://ui/engraving.gd":
	var faces := {}
	var words := PackedStringArray()

	func word(t: String, x: float, y: float, s: int = 18, c: Color = PAPER, face: Font = null,
			align := 0, width: float = -1., shadow := false):
		words.append(Lang.text(t))
		super.word(t, x, y, s, c, face, align, width, shadow)

	func face(id: String, p: Vector2, r: float, col := BRASS):
		faces[id] = true
		super.face(id, p, r, col)


var book = Notebook.new()
var plan: Dictionary
var lines := {}
var errors := 0
var drawn := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, message: String):
	if not ok:
		push_error(message)
		errors += 1


func _run():
	plan = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	book.prepare(plan)
	var duration: float = plan.frames / plan.fps
	var entries: Array = book.known(duration)
	for cut in plan.cuts:
		if cut.id != "":
			lines[cut.id] = cut
	var people := {}
	var threads := {}
	var links := {}
	var kinds := {}
	var chapters := {}
	_check(entries.size() == 71, "条目数有变化")
	_check(plan.cast.size() == 13 and not plan.cast.has("vera"), "历史录音不属于现场演员")
	Lang.en = true
	for i in entries.size():
		var e: Dictionary = entries[i]
		var row: Array = Notebook.Entries.ROWS[i]
		_check(e.id == row[0].split(" ")[-1], e.id + " 条目或引文顺序有误")
		_check(e.people.size() == row[5].split(" ").size(), e.id + " 人物未匹配")
		for label in [e.kind, e.thread, e.title, e.body] + e.links.values():
			_check(Lang.text(label) != label and not Lang.text(label).is_empty(), e.id + " 翻译缺失 " + label)
		_check(book.known(e.at - .00001).size() == i, e.id + " 提前解锁")
		_check(book.known(e.at).size() == i + 1, e.id + " 到点未解锁")
		_check(e.sources.size() in [1, 2, 3], e.id + " 引文超出页面")
		var source_ids := PackedStringArray()
		for source in e.sources:
			source_ids.append(source.id)
			_check(Lang.line(source.id, source.text) != source.text, "引文英文缺失 " + source.id)
			if source.id == "01_001":
				_check(source.behind_door and not e.people.has("host"), "门后声源提前揭露")
			var cut: Dictionary = lines[source.id]
			_check(cut.text == source.text and cut.speaker == source.speaker, e.id + " 引文与分镜不符")
			_check((cut.start + cut.lead + cut.length) / plan.fps <= e.at, e.id + " 台词未播完")
			_check((cut.start + cut.lead + cut.length_en) / plan.fps <= e.at, e.id + " 英文台词未播完")
			_check((cut.start + cut.duration) / plan.fps <= e.at, e.id + " 镜头未结束")
		_check(" ".join(source_ids) == row[0], e.id + " 引文未按放映顺序排列")
		for person in e.people:
			people[person] = true
		for key in e.links:
			_check(key in e.people, "人物短注缺少对应记录 " + key)
			links[key] = true
		threads[e.thread] = true
		kinds[e.kind] = true
		chapters[e.chapter] = true
	Lang.en = false
	_check(people.size() == 13 and links.size() == 13 and threads.size() == 8, "人物或线索遗漏")
	_check(kinds.size() == 5 and chapters.size() == 8, "分类或章节遗漏")
	_check(book.known(0.).is_empty(), "重播泄露结局")
	for cut in plan.cuts:
		var now: float = float(cut.start) / plan.fps
		var again := book.known(now)
		book.known(duration)
		_check(book.known(now) == again, "回看结果与首看不同")
		if now <= lines["08_021"].start / plan.fps:
			_check(again.all(func(e): return e.kind != "揭晓"), "科尔供述前泄漏答案")
	_check_reveals()
	_check_replay(entries)
	# 让 Godot 真实执行绘制回调，同时验证控件的命中区域。
	var g := Engraving.new()
	root.add_child(g)
	g.configure()
	for key in plan.cast:
		g.take(key)
	g.draw.connect(_draw_checks.bind(g, entries, duration), CONNECT_ONE_SHOT)
	g.queue_redraw()
	await process_frame
	await process_frame
	_check(drawn == 3, "手记绘制测试未完成")
	print("手记验收  记录 %d  人物 %d  线索 %d  分镜 %d  错误 %d" % [
		entries.size(), people.size(), threads.size(), plan.cuts.size(), errors,
	])
	quit(1 if errors > 0 else 0)


func _check_replay(entries: Array):
	# 独立用来源的最后一帧算出各条的最早出现时间，正放、倒回、再放不跳帧。
	var unlock := PackedInt32Array()
	for entry in entries:
		var last := 0
		for source in entry.sources:
			var cue: Dictionary = lines[source.id]
			last = maxi(last, int(cue.start + maxf(cue.duration, cue.lead + cue.length)))
		unlock.append(last)
	var frames := int(plan.frames)
	# 连续播放使用累加时钟。暂停在解锁首帧时，应与直接跳到这一帧完全相同。
	var elapsed := 0.
	var next := 0
	for frame in frames + 1:
		if next < unlock.size() and frame == unlock[next]:
			_check(book.known(elapsed).size() == next + 1, "顺播首帧未解锁 " + entries[next].id)
			next += 1
		elapsed += 1. / plan.fps
	_check(next == entries.size(), "顺播未覆盖全部手记")
	for direction in [1, -1, 1]:
		for i in frames + 1:
			var frame: int = i if direction == 1 else frames - i
			var expected := unlock.bsearch(frame, false)
			var actual := book.known(frame / float(plan.fps))
			if actual.size() != expected or (expected > 0 and actual.back().id != entries[expected - 1].id):
				_check(false, "倒回或重演不一致，帧 %d 方向 %d" % [frame, direction])
				return
	print("正放、倒回、重演各核验 %d 帧及片尾" % frames)


func _finish(cut: Dictionary) -> float:
	return (cut.start + maxf(cut.duration, cut.lead + cut.length)) / plan.fps


func _check_reveals():
	# 纸鲸的外观、科尔的失言、拆封与两次供述应在不同的台词之后才能查到。
	var stages := [
		["01_065", "七点零五", "推断", "七点零五分"],
		["02_032", "合同", "证词", "薇拉"],
		["03_023", "已交还本人", "证词", "已交还本人"],
		["04_023", "试音", "证词", "试压片"],
		["04_025", "让我一个人待一会儿", "发现", "三分钟整"],
		["04_040", "封好蜡", "发现", "蓝鲸"],
		["05_034", "一点三十六", "证词", "凌晨一点三十六分"],
		["05_038", "钟停", "证词", "费恩死了"],
		["06_013", "玻璃房", "证词", "玻璃房"],
		["07_006", "十年", "反证", "只能署名十年"],
		["08_009", "蓝鲸", "反证", "巴掌大"],
		["08_015", "封是我拆的", "证词", "拆开了红封套"],
		["08_021", "我杀了他", "揭晓", "科尔承认自己杀了维克多"],
		["08_027", "砸了书房", "揭晓", "砸了书房的试压片"],
		["08_032", "我推了他", "揭晓", "推倒了费恩"],
		["08_040", "哈特留在厅里", "揭晓", "越过庄园大门"],
	]
	for stage in stages:
		var cut: Dictionary = lines[stage[0]]
		_check(cut.text.contains(stage[1]), stage[0] + " 请复核对白与剪辑版本")
		var finish := _finish(cut)
		for entry in book.known(finish - .00001):
			_check(not str(entry).contains(stage[3]), stage[0] + " 线索提前出现")
		var after: Dictionary = book.known(finish).back()
		_check(after.id == stage[0] and after.kind == stage[2] and after.body.contains(stage[3]),
			stage[0] + " 披露进度或条目分类有误")


func _has(g, code: String) -> bool:
	for hit in g.hits:
		if hit[1] == code:
			_check(g.action_at(hit[0].get_center()) == code, "命中位置被遮挡 " + code)
			return true
	return false


func _render(g, seconds: float):
	g.hits.clear()
	g.faces.clear()
	g.words.clear()
	book.draw(g, seconds)
	_check(_has(g, "story/notes"), "缺少关闭按钮")
	for hit in g.hits:
		_check(Rect2(0, 0, g.w, g.h).encloses(hit[0]), "超出画布 " + hit[1])


func _draw_checks(g, entries: Array, duration: float):
	for size in [Vector2(2112, 1188), Vector2(1600, 900), Vector2(2560, 1440)]:
		g.w = size.x
		g.h = size.y
		_render(g, duration)
		_check(_has(g, "story/page/older"), "无法往前翻页")
		book.action("story/page/older")
		_render(g, duration)
		_check(_has(g, "story/page/newer"), "无法往后翻页")
		book.action("story/page/people")
		_render(g, duration)
		for key in plan.cast:
			_check(_has(g, "story/page/people/" + key), "缺少人物 " + key)
		book.action("story/page/people/writer")
		_render(g, duration)
		_render(g, entries[0].at)
		_check(not _has(g, "story/page/people/writer"), "回退后残留人物")
		_check(not _has(g, "story/page/thread/红封套"), "回退后残留线索")
		_render(g, 0.)
		_check(not _has(g, "story/page/select/0"), "片头已有记录")
		_render(g, _finish(lines["01_050"]))
		book.action("story/page/people")
		_render(g, _finish(lines["01_050"]))
		_check(not _has(g, "story/page/people/host") and not g.faces.has("host"), "提前显示维克多肖像")
		_render(g, _finish(lines["01_056"]))
		_check(g.faces.has("host"), "维克多出场后缺少肖像")
		drawn += 1
	for english in [false, true]:
		Lang.en = english
		g.choose_fonts()
		_screen_boundaries(g, duration)
		for e in entries:
			_render(g, e.at)
			_check(_has(g, "story/page/select/0"), "缺少最新记录 " + e.id)
			_check(g.words.has(Lang.text(e.title)), "缺少手记标题 " + e.id)
	Lang.en = false


func _screen_boundaries(g, duration: float):
	# 按台词号定位，取镜头开头、发声中段及解锁前一帧。每次带着人物筛选倒回。
	for shot in [
		["02_031", "薇拉", "Vera"],
		["03_023", "已交还本人", "returned to owner"],
		["04_039", "蓝鲸", "blue whale"],
		["08_009", "巴掌大", "palm"],
		["08_028", "借罗伊的名字敲门", "At the door in Roy's name"],
		["08_032", "推倒了费恩", "pushing Fenn"],
	]:
		var cut: Dictionary = lines[shot[0]]
		var word: String = shot[2] if Lang.en else shot[1]
		for frame in [cut.start, cut.start + cut.lead + floorf(cut.length * .5), _finish(cut) * plan.fps - 1]:
			_render(g, duration)
			book.action("story/page/people/writer")
			_render(g, duration)
			_render(g, frame / plan.fps)
			_check(not "".join(g.words).to_lower().contains(word.to_lower()), "%s 第 %d 帧提前披露" % [shot[0], frame])
	var stamp := _finish(lines["02_032"])
	var name_on_paper := "Vera" if Lang.en else "薇拉"
	_render(g, stamp)
	_check("".join(g.words).contains(name_on_paper), "费恩提及合同后仍无签名记录")
	book.action("story/page/thread/《冬园》")
	_render(g, stamp)
	_check(not "".join(g.words).contains(name_on_paper), "过早把半页合同归到《冬园》名下")
	_render(g, _finish(lines["01_050"]))
	_check(g.words.has(Lang.text("门后的声音")) and not g.faces.has("host")
		and not "".join(g.words).contains(Lang.text("维克多")), "首章手记提前显示声源")
