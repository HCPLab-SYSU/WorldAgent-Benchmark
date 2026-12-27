extends Button
## A bound case volume. All text and the figure belong to a single hit target.
const Art = preload("res://ui/frontispiece.gd")
var _face: Texture2D
var _active := false
var _u
var _roman := ""
var _paper := Color("132b32")
var _emphasis := 0.

func setup(u,entry:Array,order:int,chosen:bool,portrait:Texture2D):
	_u=u
	_face=portrait
	_active=chosen
	_roman=["I","II","III"][order]
	_paper=[Color("184447"),Color("302b3e"),Color("42282b")][order]
	mouse_default_cursor_shape=Control.CURSOR_POINTING_HAND
	custom_minimum_size=Vector2(0,245)
	size_flags_horizontal=Control.SIZE_EXPAND_FILL
	accessibility_name=entry[0]
	var blank=StyleBoxEmpty.new()
	for st in ["normal","hover","pressed","hover_pressed","focus","disabled"]:
		add_theme_stylebox_override(st,blank)
	var words = u.col(self,6)
	words.mouse_filter=Control.MOUSE_FILTER_IGNORE
	words.set_anchors_preset(Control.PRESET_FULL_RECT)
	words.offset_left=27.
	words.offset_top=66.
	words.offset_right=-161.
	words.offset_bottom=-24.
	u.heading(words,entry[0],32,Art.BONE)
	u.label(words,entry[1],17,Art.BRIGHT,false)
	u.spacer(words)
	u.label(words,entry[2],17,Color("e6e0d3"))
	words.add_theme_constant_override("separation",6)
	mouse_entered.connect(queue_redraw)
	mouse_exited.connect(queue_redraw)
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)

func _process(dt):
	var a = move_toward(_emphasis,1. if is_hovered() or has_focus() else 0.,dt*6.)
	if _emphasis!=a:
		_emphasis=a
		queue_redraw()

func _draw():
	if _u==null:
		return
	var paper = _paper.lerp(Color("635332"),.21*_emphasis)
	var ink = Art.BRIGHT if _active else Art.GOLD if is_hovered() or has_focus() else Color("917451")
	draw_rect(Rect2(Vector2.ZERO,size), paper)
	draw_rect(Rect2(Vector2.ZERO,size), Color("05101a",.1 if _active else .38))
	var center=Vector2(size.x-118,121)
	for r in [85,93,111]:
		draw_arc(center,r,PI*.58,TAU*1.15,99,Color(ink,.25),1.,true)
	for i in 60:
		var v=Vector2.UP.rotated(i*TAU/60)
		draw_line(center+v*92,center+v*(84. if i%5==0 else 89.),Color(ink,.55),1.,true)
	var p=Vector2(40,32)
	draw_arc(p,16,0,TAU,48,ink,1.3,true)
	draw_string(_u.roman,p+Vector2(-16,6),_roman,HORIZONTAL_ALIGNMENT_CENTER,32,17,ink)
	draw_line(p+Vector2(23,0),p+Vector2(115,0),Color(ink,.65))
	draw_circle(p+Vector2(118,0),2.4,ink)
	if _face:
		var h=208.+6.*_emphasis
		var w=h*_face.get_width()/_face.get_height()
		var rect=Rect2(size.x-10-w,size.y-h-3,w,h)
		draw_texture_rect(_face,rect,false,Color.WHITE if _active else Color("d5d1cd").lerp(Color.WHITE,_emphasis))
	draw_rect(Rect2(Vector2.ONE*1.5,size-Vector2.ONE*3),ink,false,2. if _active else 1.,true)
	draw_rect(Rect2(Vector2.ONE*7,size-Vector2.ONE*14),Color(ink,.5),false,1.)
	var x=Vector2(size.x-30,28)
	draw_circle(x,12,Color("0a191d"),true,-1,true)
	draw_circle(x,12,ink,false,1.3,true)
	if _active:
		draw_polyline(PackedVector2Array([x+Vector2(-6,0),x+Vector2(-1,5),x+Vector2(7,-5)]),Art.BRIGHT,2.4,true)

