extends SceneTree
## 运行真实档案绘制和命中测试，采集界面文字与人像，核查时间回退后没有残留。
const Clock = preload("res://world/chronicle.gd")
const BOX := Rect2(0., 0., 1070., 607.)
var recording = preload("res://world/timeline.gd").new()
var book = Clock.new(recording)
var journal = preload("res://ui/chronicle.gd").new()
var canvas = Paper.new()
var stage = self
var cast := {"LABELS": {"host": "庄园主人", "merchant": "商人", "writer": "作家", "detective": "侦探"}}
var reel := {"position": 0.}
var previous_view := {}
var visit := []
var failures := 0


class Paper extends "res://ui/engraving.gd":
	var words := []
	var faces := []

	func word(t: String, x: float, y: float, s: int = 18, c: Color = PAPER, font: Font = null,
			align := 0, width: float = -1., shadow := false):
		words.append(t)
		super.word(t, x, y, s, c, font, align, width, shadow)

	func face(id: String, p: Vector2, r: float, col := BRASS):
		faces.append(id)
		super.face(id, p, r, col)


func label(id: String) -> String:
	return "@" + id


func viewpoint() -> Dictionary:
	return {"time": reel.position}


func act(code: String):
	visit = [reel.position, code]


func position_at(t: float):
	reel.position = t


func visit_moment(t: float, role: String):
	visit = [t, role]


func expect(ok: bool, message: String):
	if not ok:
		failures += 1
		push_error(message)


func _initialize():
	call_deferred("run")


func _draw():
	canvas.hits.clear()
	canvas.words.clear()
	canvas.faces.clear()
	journal.draw(canvas, self, BOX)


func redraw():
	canvas.queue_redraw()
	await process_frame
	await process_frame


func hit(code: String) -> bool:
	for h in canvas.hits:
		if h[1] == code and canvas.action_at(h[0].get_center()) == code:
			return true
	return false


func check_index():
	expect(book.pages.size() == 12 and book.pages[0].time == 0., "序幕与十一处事件时刻")
	expect(book.pages[-1].time == recording.duration, "终幕")
	var n := 0
	for i in book.pages.size():
		var page = book.pages[i]
		expect(book.current(page.time) == i, "时刻边界")
		if i == 0:
			continue
		expect(book.current(page.time - .01) == i - 1, "事件发生前")
		expect(book.neighbor(page.time, -1) == i - 1, "前一刻")
		expect(book.neighbor(book.pages[i - 1].time, 1) == i, "后一刻")
		for fact in page.facts:
			var event = recording.events[n]
			var d = Clock.EVENTS[event.id]
			expect(event.time == page.time and fact.note == d[0] and fact.room == d[1], "事实顺序或地点不符")
			n += 1
		expect(page.note == "  ·  ".join(page.rows) and page.room == page.facts[-1].room, "原放映与镜头入口")
	expect(n == 17 and n == recording.events.size(), "完整的十七条纪事")
	expect(book.around(4).y == 273900. and book.around(5).x == 273900., "相邻十分钟取中点")


func run():
	check_index()
	root.add_child(canvas)
	canvas.configure()
	canvas.draw.connect(_draw)
	for role in cast.LABELS:
		canvas.take(role)
	journal.open(self)
	await redraw()
	for i in book.pages.size():
		expect(hit("page/" + str(i)), "从开场跳转 %d" % i)
	expect(not hit("journal/before") and canvas.faces == ["host"], "序幕")
	expect("@generator" not in canvas.words and "庄园停电" not in canvas.words, "开场不透露停电")
	journal.act(self, "read/11")
	await redraw()
	expect(canvas.faces == ["host"] and "凶手逃脱" not in canvas.words, "拒绝提前翻阅")
	for i in range(1, book.pages.size()):
		var page = book.pages[i]
		reel.position = page.time
		journal.open(self)
		await redraw()
		expect(canvas.faces == page.roles, "人物必须来自当时记载")
		for j in page.facts.size():
			var fact = page.facts[j]
			expect(fact.note in canvas.words and label(fact.room) in canvas.words, "同刻事件显示")
			expect(hit("journal/place/" + str(j)), "事件地点入口")
			journal.act(self, "place/" + str(j))
			expect(visit == [page.time, "room/" + fact.room], "事件地点跳转")
		journal.act(self, "at")
		expect(visit[1] == "page/" + str(i), "跳到该刻")
		journal.act(self, "before")
		expect(visit[0] < page.time and visit[0] > book.pages[i - 1].time, "回看事前")
		reel.position = page.time
		if page.time < recording.duration:
			journal.act(self, "after")
			expect(visit[0] > page.time and visit[0] < book.pages[i + 1].time, "查看事后")
	expect(not hit("journal/after"), "终幕无下一刻")
	journal.act(self, "role/writer")
	expect(visit == [recording.duration - 1200., "writer"], "离场前的位置")
	journal.act(self, "read/6")
	await redraw()
	expect(reel.position == recording.duration and canvas.faces == ["writer", "detective"], "翻阅不改变当前时间")
	journal.act(self, "role/detective")
	expect(visit == [288000., "detective"], "查看同刻另一人物")
	reel.position = 287999.99
	await redraw()
	expect("作家袭击侦探" not in canvas.words and "writer" not in canvas.faces, "时间回退后移除事件")
	expect(not hit("journal/read/6") and not hit("journal/role/writer"), "时间回退后移除入口")
	canvas.free()
	if failures == 0:
		print("Chronicle OK | 12 moments, 17 events")
	quit(0 if failures == 0 else 1)
