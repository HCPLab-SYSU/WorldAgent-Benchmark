extends RefCounted
## 仅由英文字幕层调用。按当前剪辑帧取纸面译文，回看、暂停和切换语言都不延续上一帧。
const Lang = preload("res://locale/language.gd")


static func draw(g, index: int, local: float, duration: float):
	if not Lang.en or local < 0. or local >= duration:
		return
	var frame := floori(local * 30. + .00001)
	match index:
		24:
			# 先是钥匙，抬镜后左边的称呼先入画。整句留给读信镜头。
			if frame >= 124 and duration - local <= .5:
				_tag(g, "Roy,", .5, .54, Vector2.UP)
		25:
			_tag(g, Lang.line("01_012", ""), .5, .54, Vector2.UP)
		33:
			_tag(g, "Winter Garden  ·  Cole", .186, .50, Vector2.RIGHT)
		81:
			# 袖口刚抽开时墨迹尚被衣料盖着。切回人物后，逐句停留也要收起。
			if frame >= 92 and frame < 140:
				_tag(g, "Vera", .72, .46, Vector2.LEFT)
		97:
			# 挂钟后的蜡印上有 XIII，灰桶里的残蜡没有编号。
			_tag(g, "No. 13", .705, .46, Vector2.LEFT)
		111:
			_tag(g, "Bookshop", .133, .56, Vector2.RIGHT)
		112:
			_tag(g, "Winter Garden", .867, .432, Vector2.LEFT)
		114:
			_tag(g, Lang.line("03_017", ""), .5, .735, Vector2.UP)
		120:
			# 圈记先入画，拉开后才露出完整的手写批注。
			var pull := smoothstep(48., 84., frame)
			# 推镜时编号从下沿进入，红字标题在宽银幕上会短暂出画。
			var heading := "Register  ·  No. 13"
			if frame < 24:
				heading = "Register" if g.w / g.h <= 1.78 else ""
			elif frame < 60:
				heading = "No. 13"
			_tag(g, heading, .846 - .16 * pull, .27 - .09 * pull, Vector2.LEFT)
			if frame >= 84:
				_tag(g, "Returned to owner", .702, .765 if g.w / g.h > 1.9 else .744, Vector2.UP)
		125:
			_tag(g, "Original manuscript", .18, .255, Vector2.RIGHT)
			_tag(g, "Winter Garden  ·  Vera", .18, .525, Vector2.RIGHT)
		193, 367, 397, 398:
			# 剪刀还在近景时看不到菜单。页脚随后从下沿出画，宽银幕更早裁掉。
			if index == 193 and frame < 38:
				return
			_tag(g, "Dinner Menu", .211, .265, Vector2.RIGHT)
			var foot := frame < 69 if index == 193 else local < .54 * duration
			if foot and index != 398 and g.w / g.h <= 1.78:
				_tag(g, "Ebony Manor", .235, .838, Vector2.RIGHT)
		412:
			_tag(g, "Winter Garden  ·  By Vera", .141, .47, Vector2.RIGHT)
		415:
			_tag(g, "Last line by Cole", .5, .616, Vector2.UP)


static func _tag(g, words: String, x: float, y: float, toward: Vector2):
	if words.is_empty():
		return
	var k := minf(g.w / 2112., g.h / 1188.)
	var size := roundi(28. * k)
	var width: float = g.roman.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1., size).x
	var center := Vector2(x * g.w, y * g.h).round()
	var half := Vector2(width * .5 + 20. * k, 24. * k)
	var start := center + half * toward
	var end := start + toward * (17. if g.w / g.h > 1.9 else 35.) * k
	# 暗色细边保证浅纸面上的金线与端点仍可辨认。
	g.edge(start, end, g.INK, 3. * k)
	g.edge(start, end, g.GOLD, 1.4 * k)
	g.rhombus(end, 5. * k, g.INK)
	g.rhombus(end, 3.3 * k, g.GOLD)
	g.cartouche(Rect2(center - half, 2. * half), Color("10191fe8"), g.RULE, 5. * k)
	g.word(words, center.x, center.y, size, g.PAPER, g.roman, 1)
