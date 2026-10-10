extends Control
## Minimal playback controls; detail content is strictly the actual state object.
var world: Node3D
var state_text: Label
var object_list: VBoxContainer
var detail_title: Label
var detail_note: Label
var object_title: Label
var playback_title: Label
var operation_text: Label
var play_button: Button
var back_button: Button
var list_button: Button
var unplaced_button: Button
var slider: HSlider
var round_selector: OptionButton
var region_selector: OptionButton
const INK = Color("d6dfdc")
const MUTED = Color("99acae")
const ACCENT = Color("e0c38d")

func _ready():
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var base = Theme.new()
	var font = SystemFont.new()
	font.font_names = PackedStringArray(["PingFang SC","Noto Sans CJK SC","sans-serif"])
	base.default_font = font
	base.default_font_size = 15
	theme = base
	_build_header()
	_build_detail()
	_build_footer()

func _label(text: String, size: int, color: Color = INK) -> Label:
	var node = Label.new()
	node.text = text
	node.add_theme_font_size_override("font_size",size)
	node.add_theme_color_override("font_color",color)
	node.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return node

func _style(color: Color, border: Color = Color.TRANSPARENT) -> StyleBoxFlat:
	var style = StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = border
	style.set_border_width_all(1)
	style.set_content_margin_all(16)
	return style

func _panel() -> PanelContainer:
	var panel = PanelContainer.new()
	panel.add_theme_stylebox_override("panel",_style(Color(0.045,0.065,0.079,0.91),Color(0.45,0.56,0.59,0.25)))
	return panel

func _button(text: String, callback: Callable) -> Button:
	var b = Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_color_override("font_color",INK)
	b.add_theme_stylebox_override("normal",_style(Color(0.15,0.2,0.22,0.92),Color("455456")))
	b.add_theme_stylebox_override("hover",_style(Color("33474a"),ACCENT))
	b.add_theme_stylebox_override("pressed",_style(Color("4a544e"),ACCENT))
	b.pressed.connect(callback)
	return b


func _build_header():
	var margin = MarginContainer.new()
	add_child(margin)
	margin.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	margin.offset_left = 28
	margin.offset_right = -28
	margin.offset_top = 22
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var row = HBoxContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin.add_child(row)
	var title = VBoxContainer.new()
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(title)
	title.add_child(_label("W O R L D A G E N T   /   S T A T I C   R E P L A Y",12,ACCENT))
	title.add_child(_label(world.replay.presentation.title,30))
	title.add_child(_label(world.replay.meta.run_id+"  /  "+world.replay.meta.difficulty,13,MUTED))
	var right = VBoxContainer.new()
	row.add_child(right)
	var notice = _label("只读回放 · 真实 Engine 日志",14,ACCENT)
	notice.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	right.add_child(notice)
	var tools = HBoxContainer.new()
	tools.add_theme_constant_override("separation",8)
	right.add_child(tools)
	region_selector = OptionButton.new()
	region_selector.custom_minimum_size.x = 195
	region_selector.fit_to_longest_item = false
	region_selector.add_item("全部区块")
	region_selector.set_item_metadata(0,"")
	region_selector.item_selected.connect(func(i): world.focus_region(str(region_selector.get_item_metadata(i))))
	tools.add_child(region_selector)
	tools.add_child(_button("俯视 T",world.toggle_top))
	tools.add_child(_button("归位 R",world.reset_camera))
	unplaced_button = _button("未定位",world.expand_cell.bind(""))
	tools.add_child(unplaced_button)

func _build_detail():
	var panel = _panel()
	add_child(panel)
	panel.set_anchors_and_offsets_preset(Control.PRESET_RIGHT_WIDE)
	panel.offset_left = -300
	panel.offset_right = -28
	panel.offset_top = 160
	panel.offset_bottom = -192
	var scroll = ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(scroll)
	var column = VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation",10)
	scroll.add_child(column)
	detail_title = _label("",21,ACCENT)
	detail_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(detail_title)
	detail_note = _label("",12,MUTED)
	detail_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(detail_note)
	back_button = _button("返回地图  Esc",world.close_detail)
	column.add_child(back_button)
	list_button = _button("返回对象列表",world.choose_object.bind(""))
	column.add_child(list_button)
	object_list = VBoxContainer.new()
	column.add_child(object_list)
	column.add_child(HSeparator.new())
	object_title = _label("",16,ACCENT)
	object_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(object_title)
	state_text = _label("",14)
	state_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	state_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_child(state_text)

func _build_footer():
	var panel = _panel()
	add_child(panel)
	panel.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	panel.offset_left = 28
	panel.offset_right = -28
	panel.offset_top = -170
	panel.offset_bottom = -24
	var column = VBoxContainer.new()
	column.add_theme_constant_override("separation",7)
	panel.add_child(column)
	var row = HBoxContainer.new()
	row.add_theme_constant_override("separation",8)
	column.add_child(row)
	row.add_child(_button("上一操作 ←",world.move_frame.bind(-1)))
	play_button = _button("播放",world.toggle_play)
	row.add_child(play_button)
	row.add_child(_button("下一操作 →",world.move_frame.bind(1)))
	round_selector = OptionButton.new()
	round_selector.add_item("运行起点")
	round_selector.set_item_metadata(0,"__initial__")
	for id in world.replay.meta.round_ids:
		round_selector.add_item(id)
		round_selector.set_item_metadata(round_selector.item_count-1,id)
	if world.frames.any(func(frame): return frame.operation_type=="run_end" and frame.round_id==null):
		round_selector.add_item("运行完成")
		round_selector.set_item_metadata(round_selector.item_count-1,"__complete__")
	round_selector.item_selected.connect(func(i): world.jump_scope(round_selector.get_item_metadata(i)))
	row.add_child(round_selector)
	var speed = OptionButton.new()
	for label in ["0.5 秒/操作","1.5 秒/操作","3 秒/操作"]: speed.add_item(label)
	speed.select(1)
	speed.item_selected.connect(func(i): world.interval=[0.5,1.5,3.0][i])
	row.add_child(speed)
	playback_title = _label("",14,ACCENT)
	playback_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	playback_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	row.add_child(playback_title)
	slider = HSlider.new()
	slider.max_value = max(0,world.frames.size()-1)
	slider.step = 1
	slider.value_changed.connect(func(value): world.playing=false; world.set_frame(int(value)))
	column.add_child(slider)
	operation_text = _label("",13,MUTED)
	operation_text.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	column.add_child(operation_text)
	column.add_child(_label("点击地块展开对象 · 左键拖动平移地图 · 右键/中键也可拖动 · 滚轮缩放 · Space 播放/暂停",12,MUTED))

func refresh():
	if not is_instance_valid(play_button): return
	var frame = world.frames[world.frame_index]
	var regions = world.region_ids()
	var listed = []
	for i in range(1,region_selector.item_count): listed.append(region_selector.get_item_metadata(i))
	if listed != regions:
		region_selector.clear()
		region_selector.add_item("全部区块")
		region_selector.set_item_metadata(0,"")
		for id in regions:
			region_selector.add_item(id)
			region_selector.set_item_metadata(region_selector.item_count-1,id)
	for i in range(region_selector.item_count):
		if region_selector.get_item_metadata(i) == world.view_region:
			region_selector.select(i)
			break
	play_button.text = "暂停" if world.playing else "播放"
	var scope = world.current_scope()
	var scope_label = "运行起点" if scope=="__initial__" else ("运行完成" if scope=="__complete__" else scope)
	playback_title.text = "%s  ·  OP %03d  /  STEP %02d  ·  %d / %d" % [scope_label,int(frame.operation_sequence),int(frame.step),world.frame_index+1,world.frames.size()]
	for i in range(round_selector.item_count):
		if round_selector.get_item_metadata(i)==scope:
			round_selector.select(i)
			break
	slider.set_value_no_signal(world.frame_index)
	operation_text.text = frame.summary
	operation_text.add_theme_color_override("font_color",Color("e5a090") if frame.status=="rejected" else MUTED)
	unplaced_button.text = "未定位 %d" % world.objects_in("").size()
	back_button.visible = world.expanded
	for child in object_list.get_children():
		object_list.remove_child(child)
		child.queue_free()
	if world.expanded:
		detail_title.text = "未定位对象" if world.expanded_id.is_empty() else world.cells[world.expanded_id].data.name
		detail_note.text = ("以下原因直接来自 holder 链解析，不猜测位置。" if world.expanded_id.is_empty() else "仅放大展示排列，不产生新位置。")+"\n共 %d 个对象；点击查看 state。" % world.objects_in(world.expanded_id).size()
		for object in world.objects_in(world.expanded_id):
			var label = object.name
			if world.expanded_id.is_empty(): label += " · "+str(object.unplaced_reason)
			var button = _button(label,world.choose_object.bind(object.id))
			button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			object_list.add_child(button)
	else:
		detail_title.text = "观察世界"
		detail_note.text = "地图每格显示一个代表对象和总数。\n点击地块查看全部对象。\n\n素材角标只表达首个匹配状态，不代表全部状态或评测结论。"
	var selected = world.current_object()
	object_list.visible = selected.is_empty()
	list_button.visible = not selected.is_empty()
	object_title.text = selected.get("name","")+" / state" if not selected.is_empty() else ""
	state_text.text = JSON.stringify(selected.state,"  ") if not selected.is_empty() else ""
