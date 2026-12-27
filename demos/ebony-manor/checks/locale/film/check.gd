extends SceneTree
## 以实际放映用字体验收双语题签、点击区和整片字幕，不需要演完整部正片。
const Language = preload("res://locale/language.gd")
const Titles = preload("res://cinema/titles.gd")


class Screen extends "res://ui/engraving.gd":
	var words := PackedStringArray()
	var boxes: Array[Rect2] = []
	var cjk := RegEx.create_from_string("[一-鿿《》「」，。！？、]")
	var errors := 0

	func check(ok: bool, reason: String):
		if not ok:
			if errors < 12:
				push_error(reason)
			errors += 1

	func cartouche(r: Rect2, background := DARK, border := RULE, c := 8.):
		# 目录的整块底色都会遮住先画好的题签，包括列表里没有文字的空白处。
		if r.size.y > h * .5:
			for i in boxes.size():
				check(not boxes[i].intersects(r), "目录遮住题签 " + words[i])
		super.cartouche(r, background, border, c)

	func word(t: String, x: float, y: float, s: int = 18, c: Color = PAPER, font: Font = null,
			align := 0, width: float = -1., shadow := false):
		var label := Language.text(t)
		if label.is_empty():
			return
		if Language.en:
			check(cjk.search(label) == null, "尚未翻译 " + label)
		var selected := font if font else sans
		var length := selected.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x
		var box := Rect2(roundf(x) - roundf(length * align * .5), y - s * .5, length, s)
		check(width < 0. or length <= width, "文字被截断 " + label)
		check(Rect2(0, 0, w, h).encloses(box), "文字出界 " + label)
		for hit in hits:
			if hit[1] in ["story/notes", "story/mode", "story/settings", "story/restart", "story/voice", "story/sub", "story/panel"]:
				if hit[0].has_point(box.get_center()):
					check(hit[0].encloses(box), "文字超出按钮 " + label)
		for i in boxes.size():
			check(not boxes[i].intersects(box), "文字相交 %s / %s" % [words[i], label])
		boxes.append(box)
		words.append(label)
		super.word(t, x, y, s, c, font, align, width, shadow)


var screen := Screen.new()
var titles := Titles.new()
var lines := 0
var frames := 0


func _initialize():
	call_deferred("_start")


func _start():
	root.add_child(screen)
	screen.configure()
	screen.draw.connect(_run, CONNECT_ONE_SHOT)
	screen.queue_redraw()
	await process_frame
	await process_frame
	print("EBONY_LOCALE_FILM frames=%d layouts=%d errors=%d" % [frames, lines, screen.errors])
	quit(int(screen.errors != 0 or frames == 0 or lines == 0))


func _render(f: Dictionary):
	screen.hits.clear()
	screen.words.clear()
	screen.boxes.clear()
	titles.draw(screen, null, f)
	for hit in screen.hits:
		screen.check(screen.action_at(hit[0].get_center()) == hit[1], "按钮被遮挡 " + hit[1])
	frames += 1


func _run():
	var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for viewport in [Vector2(1600, 900), Vector2(2112, 1188), Vector2(2560, 1440)]:
		screen.w = viewport.x
		screen.h = viewport.y
		for english in [false, true]:
			Language.en = english
			screen.choose_fonts()
			_check_film(data, viewport.x / 2112.)


func _check_film(data: Dictionary, k: float):
	var f := {"title": Language.text(data.title), "chapter": 0, "chapters": data.chapters,
		"seconds": 500., "duration": data.frames / data.fps, "playing": true, "end": false, "panel": false,
		"waiting": false, "controls": true, "clean": false, "linked": false, "manual": true,
		"voiced": true, "captions": true, "fade": 0., "card": "", "card_u": .5,
		"speaker": Language.text("维克多"), "role": Language.text("门后的声音"),
		"narrator": true, "stamp": "", "subtitle": ""}
	screen.cursor = Vector2(80. * k, screen.h - 90. * k)
	for chapter in data.chapters.size():
		f.chapter = chapter
		f.card = "chapter"
		_render(f)
		screen.check("".join(screen.words).contains(Language.text(data.chapters[chapter].title)), "章名错误")
	for card in ["opening", "ending", ""]:
		f.card = card
		_render(f)
	f.panel = true
	_render(f)
	screen.check(screen.words.has("32:53"), "进度条总时长应与主菜单一致")
	for chapter in data.chapters:
		screen.check(screen.words.has(Language.text(chapter.title)), "缺少选章入口 " + chapter.title)
	for cut in data.cuts:
		if not cut.card.is_empty():
			f.chapter = int(cut.chapter)
			f.card = cut.card
			_render(f)
	f.card = ""
	f.panel = false
	for scene in data.scenes:
		f.stamp = Language.text(scene.stamp)
		_render(f)
	f.stamp = Language.text("唱针落下后三分钟")
	_render(f)
	screen.check(screen.words.has(f.stamp), "暂停时没有计时")
	f.controls = false
	f.subtitle = "Martin…" if Language.en else "马丁……"
	_render(f)
	screen.check(screen.words.has("Voice behind the door" if Language.en else "门后的声音"), "门后署名")
	screen.check(not screen.words.has(f.speaker), "门后泄露姓名")
	f.role = Language.text("留声机录音")
	_render(f)
	screen.check("".join(screen.words).contains(f.role), "复听缺少录音署名")
	f.narrator = false
	f.actor = "host"
	f.left = "host"
	f.right = "pianist"
	f.left_mood = ""
	f.right_mood = ""
	f.role = Language.text("庄园主人")
	f.controls = true
	_render(f)
	screen.check(screen.words.has(f.speaker) and screen.words.has(f.role), "对话框缺少姓名或身份")
	_wait_without_subtitles(f.duplicate())
	f.end = true
	f.manual = false
	f.voiced = false
	f.captions = false
	_render(f)
	for cue in data.cuts:
		if cue.text.is_empty():
			continue
		var text := Language.line(cue.id, cue.text)
		for layout in [Vector2(31, 1080), Vector2(33, 1110)]:
			for factor in [1., 1.15, 1.30]:
				var size := roundi(layout.x * k * factor)
				var width: float = layout.y * k
				var rows := titles.dialogue._lines(text, screen.sans, size, width)
				screen.check(rows.size() <= (2 if factor == 1. else 4), "字幕行数过多 " + cue.id)
				if Language.en:
					screen.check(screen.cjk.search(text) == null, "漏译 " + cue.id)
					screen.check(" ".join(rows) == text.replace("\n", " "), "单词断开 " + cue.id)
				for row in rows:
					var length := screen.sans.get_string_size(row, HORIZONTAL_ALIGNMENT_LEFT, -1., size).x
					screen.check(length <= width, "字幕过长 " + cue.id)
				lines += 1


func _wait_without_subtitles(f: Dictionary):
	f.stamp = ""
	f.captions = false
	f.waiting = true
	f.playing = false
	var key := "Space" if Language.en else "空格"
	var label := "Continue" if Language.en else "继续"
	for narration in [true, false]:
		f.narrator = narration
		for controls in [true, false]:
			f.controls = controls
			_render(f)
			screen.check(screen.words.has(key) and screen.words.has(label), "无字幕时缺少逐句继续提示")
			screen.check(not screen.words.has(f.subtitle) and not screen.words.has(f.speaker), "继续提示泄露字幕")
			var hit := screen.hits.filter(func(item): return item[1] == "story/nextline")
			screen.check(hit.size() == 1, "无字幕时缺少逐句点击区")
			if hit.size() == 1:
				for word in [key, label]:
					var i := screen.words.find(word)
					screen.check(i >= 0 and hit[0][0].encloses(screen.boxes[i]), "继续提示超出按钮")
	f.clean = true
	_render(f)
	screen.check(screen.words.is_empty() and screen.hits.is_empty(), "导出时仍有逐句提示")
	f.clean = false
	f.waiting = false
	f.playing = true
	_render(f)
	screen.check(screen.words.is_empty() and screen.hits.is_empty(), "播放中残留逐句提示")
