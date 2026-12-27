extends RefCounted
## A room diagram follows the authored travel graph, not the world-space camera.
const Folio = preload("res://detective/notebook/folio.gd")
const Brief = preload("res://detective/short/brief.gd")
const Sources = preload("res://detective/route_sources.gd")
const LINKS = ["HS","HB","HR","HM","HG","HD","HC","BK","KD","RY","YW","WG","CI","CA","CT","CM"]
const SPOTS = {
	"K":Vector2(98,86), "D":Vector2(297,86), "S":Vector2(485,86),
	"B":Vector2(98,243), "H":Vector2(380,246), "C":Vector2(641,246),
	"R":Vector2(230,391), "Y":Vector2(98,509), "W":Vector2(284,531),
	"G":Vector2(470,490), "I":Vector2(688,82), "A":Vector2(829,160),
	"T":Vector2(829,368), "M":Vector2(648,440)
}
const SIX = {
	"H":Vector2(460,300),"B":Vector2(180,240),"R":Vector2(242,471),
	"M":Vector2(672,471),"G":Vector2(754,240),"S":Vector2(454,102)
}
const SCALE = Vector2(930,620)
var chosen = ""
var _target: Dictionary = {}

class Draft extends Control:
	var markers = {}
	var trail = []
	var labels = []
	var face
	func _draw():
		var ink = Color("4b4640")
		var faint = Color("9f815936")
		var scale_xy = size/SCALE
		draw_rect(Rect2(Vector2.ZERO,size),Color("eddbb7"))
		for i in range(0,int(size.x),30):
			draw_line(Vector2(i,0),Vector2(i,size.y),faint)
		for i in range(0,int(size.y),30):
			draw_line(Vector2(0,i),Vector2(size.x,i),faint)
		for inset in [7.,11.]:
			draw_rect(Rect2(Vector2.ZERO,size).grow(-inset),Color("998052"),false,1.)
		for key in LINKS:
			if not markers.has(key[1]) or not markers.has(key[0]):
				continue
			var a = markers[key[0]]*scale_xy
			var b = markers[key[1]]*scale_xy
			draw_line(a,b,Color("b4a581"),8.,true)
			draw_line(a,b,Color("f8edd0"),5.,true)
			draw_dashed_line(a,b,ink,1,6.,true,true)
		for i in range(1,trail.size()):
			var a = markers[trail[i-1]]*scale_xy
			var b = markers[trail[i]]*scale_xy
			draw_line(a,b,Color("ac5637"),3.,true)
			var side = (b-a).normalized()
			var mid = a.lerp(b,.5)
			var v = side.orthogonal()*7.
			draw_colored_polygon(PackedVector2Array([mid+side*10.,mid-side*5.+v,mid-side*5.-v]), Color("984025"))
		for i in markers.size():
			var p = markers.values()[i]*scale_xy
			var button = labels[i]
			button.position = (p - button.size*.5).round()

func _route(start: String, end: String, markers: Dictionary) -> Array:
	if not markers.has(start) or not markers.has(end):
		return []
	var queue = [[start]]
	var seen = [start]
	while queue:
		var path = queue.pop_front()
		var at = path.back()
		if at == end:
			return path
		for edge in LINKS:
			if not edge.contains(at):
				continue
			var other = edge.replace(at,"")
			if other in seen or not markers.has(other):
				continue
			queue.append(path+[other])
			seen.append(other)
	return []

func _select(d,code: String):
	d.arg.room = code
	d.redraw()

func clear_route():
	_target.clear()

func cancel(d):
	if not Folio.writable(d):
		return
	clear_route()
	d.redraw()

# Never cache an offer or a route. A detour, power change or timed event can
# invalidate the next step. Short cases may change chapter while travelling.
func tracking(d) -> Array:
	if _target.is_empty() or d.review or d.frame.get("reviewing", false):
		return []
	var f = d.frame
	if not Folio.writable(d) or _target.run != f.run_id or _target.chapter != _chapter(f):
		clear_route()
		return []
	var path = _route(f.room, _target.room, SPOTS if f.full else SIX)
	if path.size() < 2:
		clear_route()
		if not path.is_empty():
			d.toast("已抵达" + d.room_name(f.room) + "，路线已结束。")
		return []
	return path

func _chapter(f: Dictionary) -> int:
	return int(f.chapter) if f.get("campaign", false) else 0

func next_offer(f: Dictionary, path: Array) -> Dictionary:
	if path.size() < 2 or path[0] != f.room:
		return {}
	var code = "move:" + path[1]
	for offer in f.actions:
		if offer.id == code:
			return offer
	return {}

func advance_route(d):
	if d.busy or not Folio.writable(d):
		return
	var offer = next_offer(d.frame, tracking(d))
	if not offer.is_empty():
		# Both campaigns keep their own confirmation and warnings.
		d.pick_action(offer.id)

func _track(d, room: String, preview_step: bool):
	if d.busy or not Folio.writable(d):
		return
	var f = d.frame
	var path = _route(f.room, room, SPOTS if f.full else SIX)
	if next_offer(f, path).is_empty():
		return
	_target = {"run": f.run_id, "room": room, "chapter": _chapter(f)}
	if preview_step:
		advance_route(d)
	else:
		d.go("field")

# Only rank visible, unfinished leads. Ties keep the visible room
# order. A shortcut changes the preview, never the location or the clock.
func _nearby(d, foot, points: Dictionary, known: Dictionary):
	var nearest = {}
	for room in known:
		if not points.has(room):
			continue
		var route = _route(d.frame.room, room, points)
		if route.is_empty():
			continue
		for clue in known[room]:
			var kind = "optional" if clue.optional else "required"
			if not nearest.has(kind) or route.size() < nearest[kind].size():
				nearest[kind] = route
	for kind in ["required", "optional"]:
		if not nearest.has(kind):
			continue
		var route = nearest[kind]
		var room = route.back()
		var name = "最近必查" if kind == "required" else "最近选查"
		var distance = "此处" if route.size() == 1 else "%d 段" % (route.size()-1)
		var text = "%s · %s  /  %s" % [name, d.room_name(room), distance]
		var style = "selected" if chosen == room else "line"
		d.ui.btn(foot, text, _select.bind(d, room), style, "map:nearest:"+kind)

func build(d,root):
	var u = d.ui
	var f = d.frame
	var v = u.page(root,"庄园地图","行进路线    /    "+d.format_time(f.time),1490,840)
	var wrap = u.row(v,20)
	u.expand(wrap)
	var points = SPOTS if f.full else SIX
	var active = tracking(d)
	chosen = d.arg.get("room",active.back() if active else f.room)
	if not points.has(chosen):
		chosen = f.room
	var path = _route(f.room,chosen,points)
	var map = Draft.new()
	map.markers = points
	map.trail = path
	map.face = u.serif
	wrap.add_child(map)
	u.expand(map)
	var known = {}
	if f.get("campaign"):
		for lead in f.chronicle.leads:
			if not lead.done:
				if not known.has(lead.room):
					known[lead.room] = []
				known[lead.room].append(lead)
	for room in points:
		var here = f.room == room
		var selected = room == chosen
		var style = "selected" if here else "danger" if selected else "paper"
		if not here and not selected and room in path:
			style = "gold"
		var label = d.room_name(room)
		if here:
			label = "● "+label
		if room in known:
			label += " · "+str(known[room].size())
		var b = u.btn(map,label,_select.bind(d,room),style,"map:"+room)
		b.add_theme_font_override("font",u.serif)
		b.custom_minimum_size = Vector2(120,54)
		b.reset_size()
		map.labels.append(b)
	var side = u.box(wrap,"ink",20)
	side.get_parent().custom_minimum_size.x = 459
	side.get_parent().size_flags_vertical = Control.SIZE_EXPAND_FILL
	u.label(side,"当前所在     /     "+d.room_name(f.room),17,u.MUTED)
	u.heading(side,d.room_name(chosen),31,u.PAPER)
	u.line(side)
	var list = u.scroll(side)
	if path.size() > 1:
		var labels = PackedStringArray()
		for room in path:
			labels.append(d.room_name(room))
		u.label(list,"  →  ".join(labels),19,u.GOLD)
		u.label(list,"共 %d 段路，每次只确认下一段。" % (path.size()-1),17,u.MUTED)
		if path.size() > 2:
			u.label(list, "金色标出途经地点。", 17, u.GOLD)
	elif f.actors:
		var people = PackedStringArray()
		for actor in f.actors:
			people.append(d.person_name(actor))
		u.label(list,"在场    /    "+"、".join(people),18,u.MUTED)
	if f.get("campaign",false):
		if not known.has(chosen):
			u.label(list,"目前没有标注在这里的待查线索。",18,u.MUTED)
		for clue in known.get(chosen,[]):
			u.line(list)
			u.label(list,("选查   " if clue.optional else "必查   ")+clue.name,21,u.TEXT)
			u.label(list,clue.hint,17,u.MUTED)
			var cmd = "visit:"+clue.id.trim_prefix("visit:")
			if Folio.writable(d) and chosen == f.room and Folio.present(f, cmd):
				u.btn(list,"查看调查事项",d.pick_action.bind(cmd),"line","map:lead:"+clue.id)
		_room_files(d, list)
	else:
		u.label(list,"走路会推进案件时间，后续路段到站后再确认。",19,u.MUTED)
	if active:
		u.btn(side, "取消追踪    /    " + d.room_name(active.back()), cancel.bind(d), "line", "map:cancel")
	if path.size()>1 and Folio.writable(d):
		var action = next_offer(f, path)
		if not action.is_empty():
			if not f.get("campaign",false) and action.has("minutes"):
				var minutes = int(action.minutes)
				var end = int(f.time)+minutes
				var eta = "预计 %s 到达" % d.format_time(end) if end < 360 else "将到调查时限"
				u.label(side,"下一段需 %d 分钟    /    %s" % [minutes,eta],18,u.GOLD)
				Brief.show_alerts(u, list, Brief.warnings(d, end, path[1], action.id))
			if not active or active.back() != chosen:
				var label = "改为追踪" if active else "追踪"
				u.btn(side,label+d.room_name(chosen)+"，返回现场",_track.bind(d,chosen,false),"line","map:track")
			u.btn(side,"追踪并查看下一站    "+d.room_name(path[1]),_track.bind(d,chosen,true),"gold","map:go")
		else:
			u.label(side,"请先完成当前行动。",18,u.GOLD)
	var foot = u.row(v)
	u.btn(foot,"返回",d.back,"line","map:close")
	if known:
		_nearby(d, foot, points, known)
	u.spacer(foot)
	u.label(foot,"●  你的位置       数字为待查线索数" if f.get("campaign",false) else "●  你的位置       选择房间查看路线",17,u.MUTED,false)

# Match the public visit to its chapter-specific filed material. A pending
# visit with no visible evidence must never yield a title, source or control.
func _room_files(d, list):
	var first = true
	for source in Sources.index(d.frame).values():
		if source.visit.get("room") != chosen:
			continue
		var file = source.file
		if first:
			d.ui.line(list)
			d.ui.heading(list, "在此查访过的材料", 20, d.ui.GOLD)
			first = false
		d.ui.label(list, Folio.chapter_tag(file) + file.source, 17, d.ui.MUTED)
		var button = d.ui.btn(list, Folio.title(file), Folio.evidence.bind(d,file.id), "line", "map:file:"+file.id)
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
