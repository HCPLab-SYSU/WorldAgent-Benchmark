extends RefCounted
## 共用庄园人物。立绘与站位分离，正反两面始终朝对话框内侧看。
const Lang = preload("res://locale/language.gd")
const Carry = preload("res://cinema/blocking/carry.gd")
const BOX_WIDTH := 1190.
const MAX_PORTRAITS := 12
var streaming := false
var portraits := {}
var _available := {}
var _pending: Array[String] = []
var _at := -2
var reactions := preload("res://cinema/titles/reactions.gd").new()
var _last_layout := []
var _rows := PackedStringArray()


func prepare(data: Dictionary):
	if _available.is_empty():
		portrait_list(data)
	if not streaming:
		for id in _available:
			if not portraits.has(id):
				prepare_portrait(id)


func portrait_list(data: Dictionary) -> Array:
	reactions.prepare(data)
	var ids: Array = data.cast.keys()
	for actor in data.cast:
		if actor in ["butler", "maid"]:
			ids.append("free/" + actor)
		for kind in ["warm", "worried", "free/warm", "free/worried"]:
			var key: String = kind + "/" + actor
			if FileAccess.file_exists("res://cinema/portraits/%s.png" % key):
				ids.append(key)
	for id in ids:
		_available[id] = true
	return ids


func prepare_portrait(id: String):
	var source := "res://cinema/portraits/%s.png" % id
	var image := Image.new()
	if image.load_png_from_buffer(FileAccess.get_file_as_bytes(source)) != OK or image.is_empty():
		push_error("找不到立绘 " + source)
		return
	if image.get_height() > 960:
		image.resize(640, 960, Image.INTERPOLATE_BILINEAR)
	image.generate_mipmaps()
	portraits[id] = ImageTexture.create_from_image(image)


func _key(id: String, feeling: String, empty: bool) -> String:
	var base := "free/" if empty and _available.has("free/" + id) else ""
	var variant := base + feeling + "/" + id
	return variant if _available.has(variant) else base + id


func _ensure(key: String):
	if not _available.has(key):
		return
	if portraits.has(key):
		# Dictionary order doubles as a small LRU. Touch only at a shot change.
		var keep: Texture2D = portraits[key]
		portraits.erase(key)
		portraits[key] = keep
		return
	if portraits.size() >= MAX_PORTRAITS:
		portraits.erase(portraits.keys()[0])
	prepare_portrait(key)


func anticipate(cuts: Array, start: int):
	if not streaming:
		return
	if start != _at:
		_at = start
		_pending.clear()
		# The visible pair is needed this frame, even after a seek. Queue the
		# following three cuts and decode at most one extra image per frame.
		for i in range(start, mini(start + 4, cuts.size())):
			var cut: Dictionary = cuts[i]
			if not reactions.pairs.has(cut.id):
				continue
			var pair: Dictionary = reactions.pairs[cut.id]
			for side in ["left", "right"]:
				var actor: String = pair[side]
				var key := _key(actor, pair.a if side == "left" else pair.b, Carry.empty_handed(actor, cut))
				if i == start:
					_ensure(key)
				elif key not in _pending:
					_pending.append(key)
		return
	if not _pending.is_empty():
		_ensure(_pending.pop_front())


func release():
	if streaming:
		_at = -2
		_pending.clear()
		portraits.clear()


func _portrait(g, id: String, feeling: String, empty: bool, right: bool, speaking: bool, k: float):
	var key := _key(id, feeling, empty)
	if streaming and not portraits.has(key):
		_ensure(key)
	if not portraits.has(key):
		return
	var texture: Texture2D = portraits[key]
	# 头像紧靠对白两侧，把中景里演员的手和道具留出来。
	var h := 382. * k
	var w := h * texture.get_width() / texture.get_height()
	var offset := (BOX_WIDTH * .5 + 27.) * k + w
	var corner := Vector2(g.w * .5 + (offset if right else -offset), g.h - h)
	g.draw_set_transform(corner, 0., Vector2(-1. if right else 1., 1.))
	var rect := Rect2(Vector2.ZERO, Vector2(w, h))
	g.draw_texture_rect(texture, Rect2(Vector2(5., 4.) * k, rect.size), false, Color("080f166e"))
	g.draw_texture_rect(texture, rect, false, Color.WHITE if speaking else Color(.47, .49, .55, .96))
	g.draw_set_transform(Vector2.ZERO)


func draw(g, f: Dictionary, k: float, controls: bool):
	var offscreen: bool = f.narrator or f.get("observation", false) or f.role == Lang.text("门后的声音")
	if not offscreen:
		g.fade(Rect2(0, g.h - 446. * k, g.w, 446. * k), Color("040a12bc"), Vector2(0, 1), Vector2(0, 0), .18)
		_portrait(g, f.left, f.left_mood, f.get("left_free", false), false, f.left == f.actor, k)
		_portrait(g, f.right, f.right_mood, f.get("right_free", false), true, f.right == f.actor, k)
	if not f.captions:
		if f.waiting and not f.clean:
			_continue_hint(g, k)
		return
	if offscreen:
		_subtitle(g, f, k, controls)
		return
	var body_width := BOX_WIDTH * k
	var center: float = g.w * .5
	var bottom: float = g.h - (136. if controls else 66.) * k
	var left := center - body_width * .5
	var header := 43. * k
	var factor := float(f.get("text_size", 100)) * .01
	var size := roundi(31. * k * factor)
	var rows := _lines(f.subtitle, g.sans, size, body_width - 110. * k)
	var leading := 42. * k * factor
	var top := bottom - header - maxf(143. * k, leading * rows.size() + 22. * k)
	var box := Rect2(left, top, body_width, bottom - top)
	if not f.clean:
		g.register(box, "story/nextline")
	var label := Color("f1e6cd")
	var ink := Color("15212a")
	var shadow := box.grow(2. * k)
	shadow.position.y += 6. * k
	g.draw_rect(shadow, Color("02070a54"))
	g.draw_rect(box, Color("10171de6"))
	g.draw_rect(Rect2(box.position, Vector2(body_width, header)), label)
	g.draw_rect(Rect2(left, top, 10. * k, header), Color("a66c36"))
	g.edge(Vector2(left, bottom), Vector2(left + body_width, bottom), Color("b08d5b99"), 1.25 * k)
	var y := top + header * .5
	var x := left + 47. * k
	var name_size := roundi(28. * k)
	g.word(f.speaker, x, y, name_size, ink, g.song)
	var role_x: float = x + g.song.get_string_size(f.speaker, HORIZONTAL_ALIGNMENT_LEFT, -1., name_size).x
	if not f.role.is_empty():
		g.rhombus(Vector2(role_x + 23. * k, y), 3. * k, Color("92643e"))
		g.word(f.role, role_x + 42. * k, y, roundi(21. * k), Color("735236"), g.sans)
	var indicator := Vector2(left + body_width - 34. * k, y)
	if not f.clean:
		var toggle_width := (152. if Lang.en else 126.) * k
		var toggle := Rect2(left + body_width - toggle_width, top, toggle_width, header)
		var hot: bool = g.register(toggle, "story/mode")
		if hot:
			g.draw_rect(toggle, Color("ae84413d"))
		g.word("逐句" if f.manual else "自动", indicator.x - 20. * k, y, roundi(19. * k), ink if hot else Color("6b5b47"), g.sans, 2)
		g.rhombus(indicator, 5. * k, Color("946739"), not f.waiting)
	var start := top + (header + box.size.y) * .5 - .5 * leading * (rows.size() - 1)
	for i in rows.size():
		g.word(rows[i], x, start + i * leading, size, Color("fff6e6"), g.sans)
	if not f.clean and (f.manual or (controls and not f.end)):
		var p := box.end - Vector2(36., 31.) * k
		g.edge(p + Vector2(-6., -8.) * k, p, g.GOLD, 2. * k)
		g.edge(p + Vector2(-6., 8.) * k, p, g.GOLD, 2. * k)


# 关闭字幕时也要分清剧情停顿和逐句等候。鼠标唤出底栏时，按钮留在原处。
func _continue_hint(g, k: float):
	var width := (206. if Lang.en else 154.) * k
	var box := Rect2((g.w - width) * .5, g.h - 184. * k, width, 56. * k)
	var hot: bool = g.register(box, "story/nextline")
	var key := Rect2(box.position + Vector2(14., 12.) * k, Vector2(75. if Lang.en else 57., 32.) * k)
	g.cartouche(box, g.BG, g.GOLD if hot else g.RULE, 5. * k)
	g.cartouche(key, g.GOLD if hot else g.GLOW, g.GOLD, 3. * k)
	g.mid("空格", key.get_center(), roundi(17. * k), g.INK if hot else g.GOLD)
	g.mid("继续", Vector2((key.end.x + box.end.x) * .5, box.get_center().y), roundi(21. * k),
		g.GOLD if hot else g.PAPER)


# 门后的话、侦探回述和正在观察的物件共用小字幕，留出手势与证物。
func _subtitle(g, f: Dictionary, k: float, controls: bool):
	var factor := float(f.get("text_size", 100)) * .01
	var size := roundi(33. * k * factor)
	var leading := 45. * k * factor
	var rows := _lines(f.subtitle, g.sans, size, 1110. * k)
	var cx: float = g.w * .5
	var y: float = g.h - (175. if controls else 86.) * k
	var top := y - leading * (rows.size() - 1)
	var shade := Rect2(0., top - 179. * k, g.w, g.h - top + 179. * k)
	g.fade(shade, Color("030911dc"), Vector2(0., .88), Vector2.ZERO, .45)
	var name: String = f.speaker
	if f.role == Lang.text("门后的声音"):
		name = f.role
	elif f.role == Lang.text("留声机录音"):
		name += (" · " if Lang.en else "　·　") + String(f.role)
	var width: float = g.sans.get_string_size(name, HORIZONTAL_ALIGNMENT_LEFT, -1., roundi(22. * k)).x
	g.word(name, cx, top - 49. * k, roundi(22. * k), Color("f1d9a5"), g.sans, 1, -1., true)
	for side in [-1., 1.]:
		var p := Vector2(cx + side * (.5 * width + 22. * k), top - 49. * k)
		g.edge(p, p + Vector2.RIGHT * side * 49. * k, Color("dfbf88ba"), 1.4 * k)
		g.rhombus(p, 3. * k, g.GOLD)
	for n in rows.size():
		g.word(rows[n], cx, top + n * leading, size, Color("fffaed"), g.sans, 1, -1., true)
	if not f.clean:
		g.register(Rect2(cx - 555. * k, top - 74. * k, 1110. * k, y - top + 111. * k), "story/nextline")
		if f.waiting:
			g.rhombus(Vector2(cx, y + 32. * k), 5. * k, g.GOLD, false)


# 优先按句读换行，避免右引号、句末标点落到下一行，或从数字中间断开。
func _lines(text: String, face: Font, size: int, width: float) -> PackedStringArray:
	var key := [text, Lang.en, face, size, width]
	if _last_layout == key:
		return _rows
	_last_layout = key
	var raw := text.strip_edges().replace("\r", "")
	if Lang.en:
		_rows = _english(" ".join(raw.split("\n", false)), face, size, width)
	else:
		_rows = _chinese(raw, face, size, width)
	return _rows


func _chinese(raw: String, face: Font, size: int, width: float) -> PackedStringArray:
	var manual := raw.split("\n", false)
	if manual.size() == 2 and face.get_string_size(manual[0], HORIZONTAL_ALIGNMENT_LEFT, -1, size).x <= width \
			and face.get_string_size(manual[1], HORIZONTAL_ALIGNMENT_LEFT, -1, size).x <= width:
		return manual
	raw = raw.replace("\n", "")
	var n := raw.length()
	if n <= 1 or (n <= 29 and face.get_string_size(raw, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x <= width):
		return PackedStringArray([raw])
	var best := roundi(n * .5)
	var cost := INF
	for i in range(maxi(1, floori(n * .32)), mini(n, ceili(n * .68) + 1)):
		var a := raw[i - 1]
		var b := raw[i]
		if "“‘《（【".contains(a) or "。，、；：！？”’》）】…—".contains(b):
			continue
		if a.is_valid_int() and b.is_valid_int():
			continue
		var score := absf(i - n * .5)
		var longer := maxf(face.get_string_size(raw.left(i), HORIZONTAL_ALIGNMENT_LEFT, -1, size).x,
			face.get_string_size(raw.substr(i), HORIZONTAL_ALIGNMENT_LEFT, -1, size).x)
		score += maxf(0., longer - width)
		if "。！？；，：”".contains(a):
			score -= 5.
		if score < cost:
			cost = score
			best = i
	var rows := PackedStringArray()
	for part: String in [raw.left(best).strip_edges(), raw.substr(best).strip_edges()]:
		if face.get_string_size(part, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
			rows.append_array(_chinese(part, face, size, width))
		else:
			rows.append(part)
	return rows


# 英文标点和缩写随上一个单词保留。按实际字宽平衡两行，优先把断点放在句末。
func _english(text: String, face: Font, size: int, width: float) -> PackedStringArray:
	var rows := PackedStringArray()
	while face.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1., size).x > width:
		var best := -1
		var cost := INF
		var i := text.find(" ")
		while i > 0:
			var left := face.get_string_size(text.left(i), HORIZONTAL_ALIGNMENT_LEFT, -1., size).x
			if left > width:
				break
			var right := face.get_string_size(text.substr(i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1., size).x
			var score := absf(left - right)
			if ".?!…".contains(text[i - 1]):
				score -= size * 5.
			elif ",;:".contains(text[i - 1]):
				score -= size * 3.
			if right > width:
				score = width + right
			if score < cost:
				best = i
				cost = score
			i = text.find(" ", i + 1)
		if best < 0:
			break
		rows.append(text.left(best))
		text = text.substr(best + 1)
	rows.append(text)
	return rows
