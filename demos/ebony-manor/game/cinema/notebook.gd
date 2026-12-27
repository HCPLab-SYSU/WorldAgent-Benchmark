extends RefCounted
## 当前片位是唯一的解锁依据。选人、翻页和查看原话完全在手记内进行。
const Entries = preload("res://cinema/notes/entries.gd")
const Page = preload("res://cinema/notes/page.gd")
const PER_PAGE := 7

var _entries: Array = []
var _cast := {}
var _view := Page.new()
var _index := "thread"
var _filter := ""
var _page := 0
var _selected := 0
var _last_count := -1
var _fps := 30.


func prepare(data: Dictionary):
	_entries.clear()
	_cast.clear()
	_last_count = -1
	var lines := {}
	var by_name := {}
	var fps := float(data.get("fps", 0.))
	if fps <= 0.:
		return
	_fps = fps
	for key in data.cast:
		var person: Dictionary = data.cast[key]
		_cast[key] = {"name": person.name, "role": person.role, "portrait_at": INF}
		by_name[person.name] = key
	for cut in data.cuts:
		if cut.id == "" or not _cast.has(cut.speaker):
			continue
		# 同时检查声音和镜头的结束帧。单独跳到一句话中间不能提前看到全文。
		var finish: float = cut.start + maxf(cut.duration, cut.lead + cut.length)
		if cut.get("intro", "") == cut.speaker:
			_cast[cut.speaker].portrait_at = finish / fps
		lines[cut.id] = {
			"id": cut.id, "speaker": cut.speaker, "name": _cast[cut.speaker].name,
			"behind_door": cut.chapter == 0 and cut.get("record", false),
			"text": cut.text, "chapter": int(cut.chapter), "start": cut.start / fps,
			"end": finish / fps,
		}
	for row in Entries.ROWS:
		var sources := []
		for id in row[0].split(" "):
			if not lines.has(id):
				sources.clear()
				break
			sources.append(lines[id])
		if sources.is_empty():
			continue
		var people := []
		for person in row[5].split(" "):
			if by_name.has(person):
				people.append(by_name[person])
		sources.sort_custom(func(a, b): return a.end < b.end)
		var last: Dictionary = sources.back()
		_entries.append({
			"id": last.id, "at": last.end, "chapter": last.chapter,
			"kind": row[1], "thread": row[2], "title": row[3], "body": row[4],
			"people": people, "sources": sources, "links": Entries.LINKS.get(last.id, {}),
		})
	_entries.sort_custom(func(a, b): return a.at < b.at)


func _frame_time(seconds: float) -> float:
	# 与 Player._project 采用同一帧边界。逐帧累加的秒数会比直接定位少约一纳秒。
	return floorf(seconds * _fps + .00001) / _fps


func known(seconds: float) -> Array:
	var visible := []
	if is_nan(seconds):
		return visible
	var at := _frame_time(seconds)
	for entry in _entries:
		if entry.at > at:
			break
		visible.append(entry)
	return visible


func action(code: String):
	if not code.begins_with("story/page/"):
		return
	var parts := code.trim_prefix("story/page/").split("/", true, 1)
	match parts[0]:
		"latest", "thread", "people":
			_index = "people" if parts[0] == "people" else "thread"
			_filter = parts[1] if parts.size() == 2 else ""
			_page = 0
			_selected = 0
		"older", "newer":
			_page += 1 if parts[0] == "older" else -1
			_selected = 0
		"select":
			if parts.size() == 2:
				_selected = parts[1].to_int()


func draw(g, seconds: float):
	var notes := known(seconds)
	# 切章、拖动或重播时，丢弃来自不同片位的所有筛选条件。
	if notes.size() != _last_count:
		action("story/page/latest")
		_last_count = notes.size()
	var groups := {}
	var links := {}
	for note in notes:
		links.merge(note.links, true)
		var keys: Array = note.people if _index == "people" else [note.thread]
		for key in keys:
			if not groups.has(key):
				groups[key] = []
			groups[key].append(note)
	if not groups.has(_filter):
		_filter = ""
	var rows: Array = groups.get(_filter, notes)
	rows.reverse()
	var pages := maxi(1, ceili(float(rows.size()) / PER_PAGE))
	_page = clampi(_page, 0, pages - 1)
	var first := _page * PER_PAGE
	var shown := rows.slice(first, first + PER_PAGE)
	_selected = clampi(_selected, 0, maxi(0, shown.size() - 1))
	_view.draw(g, {
		"seconds": _frame_time(seconds), "cast": _cast, "index": _index, "filter": _filter,
		"groups": groups, "links": links, "count": notes.size(), "page": _page, "pages": pages,
		"rows": shown, "selected": _selected,
	})
