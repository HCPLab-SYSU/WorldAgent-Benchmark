extends RefCounted
## Keep the whole Button list available to focus navigation and accessibility.
## Only shape and draw the rows in and just beyond the scrolling viewport.

const MARGIN := 160.0
var pane: ScrollContainer
var buttons: Array = []
var first := 0
var stop := 0
var ribbon


func _init(scroll: ScrollContainer, column: VBoxContainer, strand = null):
	pane = scroll
	ribbon = strand
	column.sort_children.connect(_update)
	pane.resized.connect(_update)
	pane.get_v_scroll_bar().value_changed.connect(_update)


func replace(ordered: Array):
	for i in range(first, stop):
		buttons[i].set_paint(false)
	buttons = ordered.duplicate()
	first = 0
	stop = 0
	# A new filter can produce a different order before layout has settled.
	# The column's sort signal will repeat this calculation at final positions.
	_update()


func _update(_offset := 0.0):
	if not is_instance_valid(pane) or not pane.is_inside_tree():
		return
	if buttons.size() > 1 and buttons.back().position.y <= 0:
		return
	var top = pane.scroll_vertical - MARGIN
	var bottom = pane.scroll_vertical + pane.size.y + MARGIN
	var lo := 0
	var hi := buttons.size()
	while lo < hi:
		var mid := (lo + hi) >> 1
		if buttons[mid].position.y + buttons[mid].size.y < top:
			lo = mid + 1
		else:
			hi = mid
	var end = lo
	while end < buttons.size() and buttons[end].position.y <= bottom:
		end += 1
	if first == lo and stop == end:
		return
	for i in range(first, stop):
		if i < lo or i >= end:
			buttons[i].set_paint(false)
	for i in range(lo, end):
		if i < first or i >= stop:
			buttons[i].set_paint(true)
	first = lo
	stop = end
	if is_instance_valid(ribbon):
		ribbon.first = first
		ribbon.stop = stop
		ribbon.queue_redraw()
