extends RefCounted
## Shared stationery for the playable case. Independent of the language of the film.
const GOLD = Color("ebc789")
const TEXT = Color("f2ecdc")
const MUTED = Color("b2c5c4")
const INK = Color("102028")
const PAPER = Color("f3dfba")
const RUST = Color("a3543a")
const RULE = Color("907549")
const TEAL = Color("25595b")
const GREEN = Color("a3dfc7")
const RED = Color("f4a28c")
var sans: Font
var serif: Font
var roman: Font
var cue: Callable

class Frame extends Control:
	func _draw():
		var edge = Color("ae925c")
		var rail = Color("796747")
		var s = size
		draw_rect(Rect2(Vector2.ZERO, s), Color("0a191ff9"))
		draw_rect(Rect2(Vector2(1,1),s-Vector2(2,2)), edge, false, 1.0)
		draw_rect(Rect2(Vector2(7,7),s-Vector2(14,14)), Color("5a533d"), false, 1.)
		for x in [-1,1]:
			for y in [-1,1]:
				var c = Vector2(1 if x == 1 else s.x - 1, 1 if y == 1 else s.y - 1)
				var a = Vector2(x, 0)
				var b = Vector2(0, y)
				draw_line(c+a*24, c+b*24, edge,1.0,true)
				draw_line(c+a*64+b*7, c+(a+b)*7, edge,1.0,true)
				draw_line(c+b*64+a*7, c+(a+b)*7, edge,1.0,true)
		for y in [7.,s.y-7.]:
			var c = Vector2(s.x/2., y)
			for offset in [-16,0,16]:
				var v = c+Vector2(offset,0)
				var r = 5. if offset==0 else 2.
				draw_colored_polygon(PackedVector2Array([v+Vector2.UP*r, v+Vector2.RIGHT*r, v+Vector2.DOWN*r, v+Vector2.LEFT*r]),edge if offset == 0 else rail)

func _init():
	sans = _font(["Microsoft YaHei UI","Microsoft YaHei","DengXian","SimHei"])
	serif = _font(["STZhongsong","华文中宋","Noto Serif CJK SC","SimSun","Microsoft YaHei UI"],600)
	roman = _font(["Georgia","Cambria","Times New Roman","SimSun"])

func _font(names: PackedStringArray, weight: int = 400) -> SystemFont:
	var face = SystemFont.new()
	face.font_names = names
	face.font_weight = weight
	face.antialiasing = TextServer.FONT_ANTIALIASING_GRAY
	face.hinting = TextServer.HINTING_LIGHT
	return face

func full(node: Control) -> Control:
	node.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	return node

func place(node: Control, bounds: Rect2) -> Control:
	node.position = bounds.position
	node.size = bounds.size
	return node

func expand(node: Control,both: bool=true) -> Control:
	node.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if both:
		node.size_flags_vertical = Control.SIZE_EXPAND_FILL
	return node

func skin(bg: Color,border: Color=Color.TRANSPARENT,pad: int=0,radius: int=5) -> StyleBoxFlat:
	var st = StyleBoxFlat.new()
	st.bg_color = bg
	st.border_color = border
	st.set_border_width_all(0 if border.a == 0. else 1)
	st.set_corner_radius_all(radius)
	st.set_content_margin_all(pad)
	return st

func page(root: Control,title: String,kicker: String="",width: float=1320.,height: float=800.) -> VBoxContainer:
	var shade = ColorRect.new()
	shade.color = Color("020d15b8")
	root.add_child(shade)
	full(shade)
	var edge = Frame.new()
	root.add_child(edge)
	edge.set_anchors_preset(Control.PRESET_CENTER)
	edge.offset_left = -width/2
	edge.offset_top = -height/2
	edge.offset_right = width/2
	edge.offset_bottom = height/2
	var content = col(edge,10)
	full(content)
	content.offset_left = 32
	content.offset_right = -32
	content.offset_top = 24
	content.offset_bottom = -24
	var bar = row(content)
	heading(bar,title,32,TEXT)
	spacer(bar)
	if kicker:
		var l = label(bar,kicker,17,GOLD,false)
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	line(content)
	return content

func box(parent: Control,style: String="panel",pad: int=16) -> VBoxContainer:
	var container = PanelContainer.new()
	var colors = {
		"panel":[Color("132b33f7"),Color("46605b")],
		"ink":[Color("09171eea"),Color("3c5050")],
		"paper":[PAPER,Color("bc9660")],
		"gold":[Color("1c383c"),RULE],
	}
	var pair = colors.get(style,colors.panel)
	container.add_theme_stylebox_override("panel",skin(pair[0],pair[1],pad,5))
	parent.add_child(container)
	return col(container)

func row(parent: Control,gap: int=12) -> HBoxContainer:
	var node = HBoxContainer.new()
	node.add_theme_constant_override("separation",gap)
	parent.add_child(node)
	return node

func col(parent: Control,gap: int=10) -> VBoxContainer:
	var node = VBoxContainer.new()
	node.add_theme_constant_override("separation",gap)
	parent.add_child(node)
	return node

func scroll(parent: Control) -> VBoxContainer:
	var pane = ScrollContainer.new()
	pane.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	pane.follow_focus = true
	pane.add_theme_stylebox_override("panel", skin(Color.TRANSPARENT))
	pane.get_v_scroll_bar().add_theme_stylebox_override("scroll",skin(Color("0a161aba"),Color.TRANSPARENT,5))
	for state in ["grabber","grabber_highlight","grabber_pressed"]:
		pane.get_v_scroll_bar().add_theme_stylebox_override(state,skin(RULE if state=="grabber" else GOLD,Color.TRANSPARENT,5))
	parent.add_child(pane)
	expand(pane)
	var v = col(pane)
	expand(v,false)
	return v

func label(parent: Node,text: String,fs: int=20,color: Color=TEXT,wrap: bool=true) -> Label:
	var l = Label.new()
	l.text = text
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.add_theme_font_override("font",sans)
	l.add_theme_font_size_override("font_size",fs)
	l.add_theme_color_override("font_color",color)
	l.add_theme_constant_override("line_spacing", maxi(3,fs/4))
	if wrap:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		expand(l,false)
	parent.add_child(l)
	return l

func heading(parent: Control,text: String,fs: int=26,color: Color=GOLD) -> Label:
	var title = label(parent,text,fs,color,false)
	title.add_theme_font_override("font",serif)
	return title

func btn(parent: Control,text: String,action: Callable,style: String="line",tag: String="") -> Button:
	var b = Button.new()
	b.text = text
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.custom_minimum_size.y = 46
	b.add_theme_font_override("font",sans)
	b.add_theme_font_size_override("font_size",19)
	var colors = {
		"line":[Color("12272dea"),Color("806e50"),TEXT,Color("274750"),GOLD],
		"gold":[Color("e0bc7d"),GOLD,INK,Color("fbe2ac"),INK],
		"quiet":[Color.TRANSPARENT,Color.TRANSPARENT,MUTED,Color("264047"),TEXT],
		"selected":[TEAL,GOLD,GOLD,Color("346568"),TEXT],
		"danger":[Color("4e2925"),RUST,Color("f8c9b6"),Color("753c32"),PAPER],
		"paper":[PAPER,Color("ae8654"),INK,Color("ffe9c9"),RUST],
	}
	var pair = colors.get(style,colors.line)
	for k in ["normal","hover","pressed","disabled","hover_pressed"]:
		var palette = [pair[0],pair[1],pair[2]]
		if k == "hover":
			palette = [pair[3],GOLD,pair[4]]
		elif k in ["pressed","hover_pressed"]:
			palette = [Color("396769"),GOLD,TEXT]
		elif k == "disabled":
			palette = [Color("16282d"),Color("344445"),Color("758785")]
		var bg = skin(palette[0],palette[1],5,4)
		bg.content_margin_left = 15
		bg.content_margin_right = 15
		b.add_theme_stylebox_override(k,bg)
		b.add_theme_color_override("font_color" if k == "normal" else "font_"+k+"_color",palette[2])
	var focus = skin(Color.TRANSPARENT,GOLD,0,4)
	focus.set_border_width_all(2)
	b.add_theme_stylebox_override("focus",focus)
	if tag:
		b.set_meta("qa",tag)
	if cue.is_valid():
		b.pressed.connect(cue.bind(tag))
	if action.is_valid():
		b.pressed.connect(action)
	else:
		b.disabled = true
	parent.add_child(b)
	return b

func line(parent: Control) -> HSeparator:
	var h = HSeparator.new()
	h.add_theme_constant_override("separation",2)
	h.add_theme_stylebox_override("separator",skin(Color("806d4e92")))
	parent.add_child(h)
	return h

func spacer(parent: Control) -> Control:
	var c = Control.new()
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(c)
	if parent is HBoxContainer:
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	else:
		c.size_flags_vertical = Control.SIZE_EXPAND_FILL
	return c

func texture(parent: Control,tex: Texture2D,minsize: Vector2) -> TextureRect:
	var t = TextureRect.new()
	t.texture = tex
	t.custom_minimum_size = minsize
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(t)
	return t

func edit(parent: Control,placeholder: String,secret: bool=false) -> LineEdit:
	var e = LineEdit.new()
	e.placeholder_text = placeholder
	e.secret = secret
	e.custom_minimum_size.y = 50
	e.add_theme_font_override("font",sans)
	e.add_theme_font_size_override("font_size",19)
	e.add_theme_color_override("font_color",TEXT)
	e.add_theme_color_override("font_placeholder_color",MUTED)
	e.add_theme_stylebox_override("normal",skin(Color("081820"),RULE,10))
	e.add_theme_stylebox_override("focus",skin(Color.TRANSPARENT,GOLD,10))
	expand(e,false)
	parent.add_child(e)
	return e
