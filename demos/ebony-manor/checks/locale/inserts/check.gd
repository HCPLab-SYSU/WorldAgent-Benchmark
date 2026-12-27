extends SceneTree
## --headless --audio-driver Dummy --path game --script ../checks/locale/inserts/check.gd
const Titles = preload("res://cinema/titles/translation.gd")
const Lang = preload("res://locale/language.gd")
var failures := 0


class Capture extends "res://ui/engraving.gd":
	var labels: Array[String] = []
	var boxes: Array[Rect2] = []

	func edge(_from: Vector2, _to: Vector2, _color := RULE, _width := 1.):
		pass

	func rhombus(_p: Vector2, _r: float, _color := BRASS, _full := true):
		pass

	func cartouche(r: Rect2, _background := DARK, _border := RULE, _c := 8.):
		boxes.append(r)

	func word(t: String, _x: float, _y: float, _s := 18, _c := PAPER,
			_face: Font = null, _align := 0, _width := -1., _shadow := false):
		labels.append(t)


func _expect(g: Capture, index: int, frame: int, count: int, key := "", length := 150):
	g.labels.clear()
	g.boxes.clear()
	Titles.draw(g, index, frame / 30., length / 30.)
	var ok := g.labels.size() == count and g.boxes.size() == count
	if key != "":
		ok = ok and " ".join(g.labels).contains(key)
	var safe := Rect2(.035 * g.w, .10 * g.h, .93 * g.w, .79 * g.h)
	for box in g.boxes:
		ok = ok and safe.encloses(box)
	if not ok:
		printerr("FAIL ", index, "/", frame, " ", g.labels, " ", g.boxes)
		failures += 1


func _initialize():
	var g := Capture.new()
	Lang.en = true
	g.choose_fonts()
	for viewport in [Vector2(1600, 900), Vector2(2560, 1440)]:
		g.w = viewport.x
		g.h = viewport.y
		_expect(g, 24, 90, 0)
		_expect(g, 24, 149, 1, "Roy,")
		_expect(g, 25, 0, 1, Lang.line("01_012", ""))
		_expect(g, 24, 90, 0)
		_expect(g, 33, 12, 1, "Cole")
		for mode in [1, 2, 0]:
			Lang.audio_mode = mode
			_expect(g, 81, 91, 0)
			_expect(g, 81, 92, 1, "Vera")
			_expect(g, 81, 139, 1, "Vera")
		# 此段后接东廊空镜。不能继续绘制上个镜头的纸面译文。
		_expect(g, -1, 0, 0)
		_expect(g, -1, 112, 0)
		_expect(g, 81, 140, 0)
		_expect(g, 81, 83, 0)
		_expect(g, 97, 0, 1, "13")
		_expect(g, 344, 20, 0)
		_expect(g, 111, 20, 1, "Bookshop")
		_expect(g, 112, 20, 1, "Winter Garden")
		_expect(g, 113, 104, 0)
		_expect(g, 114, 0, 1, Lang.line("03_017", ""))
		_expect(g, 120, 83, 1, "Register")
		_expect(g, 120, 84, 2, "Returned to owner")
		_expect(g, 120, 24, 1, "No. 13")
		_expect(g, 120, 0, 1, "Register")
		_expect(g, 125, 20, 2, "Vera")
		_expect(g, 192, 128, 0)
		_expect(g, 193, 37, 0)
		_expect(g, 193, 38, 2, "Ebony Manor", 93)
		_expect(g, 193, 80, 1, "Dinner Menu", 93)
		for i in [367, 397]:
			_expect(g, i, 0, 2, "Ebony Manor")
			_expect(g, i, 130, 1, "Dinner Menu")
		_expect(g, 398, 0, 1, "Dinner Menu")
		_expect(g, 412, 0, 1, "By Vera")
		_expect(g, 414, 0, 0)
		_expect(g, 415, 0, 1, "Last line by Cole")
		_expect(g, 412, 35, 1, "By Vera")
		_expect(g, 415, 150, 0)
		Lang.en = false
		_expect(g, 415, 0, 0)
		Lang.en = true
	g.free()
	print("纸面译文时序、倒带与画幅，异常 ", failures)
	quit(int(failures != 0))
