extends SceneTree
## 复用同一个已编排的手记，轮换语言，验证实际绘制的引文与点击区。
const Language = preload("res://locale/language.gd")
const Notebook = preload("res://cinema/notebook.gd")


class Sheet extends "res://ui/engraving.gd":
	var words := PackedStringArray()
	var boxes: Array[Rect2] = []
	var speakers := PackedStringArray()
	var portraits_drawn := PackedFloat32Array()
	var errors := 0
	var minimum := 100

	func check(ok: bool, reason: String):
		if not ok:
			if errors < 10:
				push_error(reason)
			errors += 1

	func word(t: String, x: float, y: float, s: int = 18, c: Color = PAPER, font: Font = null,
			align := 0, width: float = -1., shadow := false):
		var label := Language.text(t)
		if x == 1184:
			speakers.append(label)
		var face_used := font if font else sans
		var length := face_used.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x
		var box := Rect2(roundf(x) - roundf(length * align * .5), y - s * .5, length, s)
		var page := Rect2(130, 90, 1850, 1000)
		if y > 206:
			page = Rect2(139, 219, 373, 859) if x < 538 else (
				Rect2(560, 219, 476, 859) if x < 1058 else Rect2(1100, 219, 860, 859))
		check(page.encloses(box), "超出栏宽 " + label)
		for i in boxes.size():
			if boxes[i].intersects(box):
				check(false, "文字相交 %s / %s" % [words[i], label])
		minimum = mini(minimum, s)
		words.append(label)
		boxes.append(box)
		super.word(t, x, y, s, c, font, align, width, shadow)

	func face(id: String, p: Vector2, r: float, col := BRASS):
		if p.x == 1142:
			portraits_drawn.append(p.y)
		super.face(id, p, r, col)


var book := Notebook.new()
var data: Dictionary
var sheet := Sheet.new()
var cjk := RegEx.create_from_string("[一-鿿《》「」，。！？、]")
var pages := 0
var sources := 0


func _initialize():
	call_deferred("_start")


func _start():
	data = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	book.prepare(data)
	root.add_child(sheet)
	sheet.configure()
	sheet.draw.connect(_run, CONNECT_ONE_SHOT)
	sheet.queue_redraw()
	await process_frame
	await process_frame
	var expected := 0
	for row in Notebook.Entries.ROWS:
		expected += row[0].split(" ").size()
	sheet.check(sources == expected * 2 and expected > 0, "引文未绘制完毕")
	sheet.check(sheet.minimum >= 17, "请检查小字号")
	print("EBONY_LOCALE_JOURNAL pages=%d quotes=%d min_font=%d errors=%d" % [
		pages, sources, sheet.minimum, sheet.errors])
	quit(int(sheet.errors != 0))


func _render(at: float, english: bool) -> String:
	if Language.en != english:
		Language.en = english
		sheet.choose_fonts()
	sheet.words.clear()
	sheet.boxes.clear()
	sheet.speakers.clear()
	sheet.portraits_drawn.clear()
	sheet.hits.clear()
	book.draw(sheet, at)
	var text := "".join(sheet.words)
	if english:
		sheet.check(cjk.search(text) == null, "英文界面漏译 " + str(sheet.words))
	for hit in sheet.hits:
		sheet.check(Rect2(0, 0, sheet.w, sheet.h).encloses(hit[0]), "点击区域越界 " + hit[1])
		if hit[1] != "story/page/mask":
			sheet.check(sheet.action_at(hit[0].get_center()) == hit[1], "按钮被遮挡 " + hit[1])
	pages += 1
	return text.replace(" ", "")


func _run():
	for size in [Vector2(1600, 900), Vector2(2560, 1440)]:
		sheet.w = size.x
		sheet.h = size.y
		_check_spaces()
		_check_pages()


func _check_spaces():
	# 插入的空镜只改变画面和片位。上一段末帧已披露的证词保留，下一段不能抢先解锁。
	for english in [true, false]:
		for shot in data.spaces:
			var start: float = shot.start / data.fps
			var last: float = (shot.start + shot.duration - 1.) / data.fps
			var page := _render(last, english)
			var clock := "%02d:%02d" % [floori(last / 60.), floori(last) % 60]
			sheet.check(page.contains(clock), "手记片位错误 " + shot.space)
			sheet.check(book.known(start) == book.known(last), "空镜提前解锁证词 " + shot.space)
			if shot.before == 0:
				sheet.check(sheet.speakers.is_empty(), "开场已有手记引文")


func _check_pages():
	_render(0., true)
	# 在每个解锁时刻核对两种语言切换前后的显示。
	var notes := book.known(INF)
	var end: float = notes.back().at
	var people := {}
	for note in notes:
		var zh := _render(note.at, false)
		var en := _render(note.at, true)
		sheet.check(en.contains(Language.text(note.body).replace(" ", "")), "正文不完整 " + note.id)
		sheet.check(sheet.speakers.size() == note.sources.size(), "缺失署名 " + note.id)
		for i in note.sources.size():
			var quote: Dictionary = note.sources[i]
			if quote.behind_door:
				sheet.check(sheet.speakers[i] == "Voice behind the door", "门后声音署名有误")
				sheet.check(not sheet.portraits_drawn.has(566. + i * 135.), "门后声音提前显示肖像")
			var line := Language.line(quote.id, quote.text)
			sheet.check(en.contains("“" + line.replace(" ", "") + "”"), "引文不完整 " + quote.id)
			sheet.check(zh.contains("「" + quote.text.replace(" ", "") + "」"), "中文原话有误 " + quote.id)
			sources += 1
		sheet.check(zh == _render(note.at, false), "切回中文后显示不同 " + note.id)
		for key in note.links:
			people[key] = true
			book.action("story/page/people/" + key)
			var person := _render(note.at, true)
			sheet.check(person.contains(Language.text(note.links[key]).replace(" ", "")), "短注不完整 " + key)
	for key in people:
		book.action("story/page/people/" + key)
		_render(end, true)
		_render(end, false)
	book.action("story/page/thread/《冬园》")
	_render(end, true)
	book.action("story/page/older")
	_render(end, true)
	_render(0., false)
