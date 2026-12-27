extends RefCounted
## Real playing time is optional. Sentence position and game time are independent.
var _client := Crypto.new().generate_random_bytes(16).hex_encode()
var _seq := 0
var _next := 0
var _cursor := -2
var _last_input := 0
var _ms := {}
var _total := 0
var _changed := false

func start():
	_next = Time.get_ticks_msec()+6500
	_last_input = Time.get_ticks_msec()
	_cursor = -2
	_ms.clear()
	_total = 0
	_changed = false

func attended():
	_last_input = Time.get_ticks_msec()

func mark(index: int):
	if index > _cursor:
		_cursor = index
		_changed = true
		_next = mini(_next,Time.get_ticks_msec()+650)

func tick(d,dt: float):
	var now = Time.get_ticks_msec()
	if d.frame.get("timing_enabled",false) and now-_last_input < 60000 and not d.frame.get("ending"):
		var area: String
		match d.page:
			"film":
				var cat = d.film.timing_category() if d.film.has_method("timing_category") else "scene"
				if cat == "scene" and not d.arg.get("reread",false):
					area = "scene"
				elif cat == "review":
					area = "reading"
			"journal","history","notes","leads","material","interval":
				area = "reading"
			"lab","artifact","trial":
				area = "puzzle"
			"field","map","actions","confirm":
				area = "exploration"
		var ms = roundi(dt*1000.)
		if area and ms > 0:
			_ms[area] = _ms.get(area,0)+ms
			_total += ms
	if now >= _next or _total >= 20000:
		flush(d)

func flush(d):
	_next = Time.get_ticks_msec()+6500
	if not d.frame.get("campaign") or not d.frame.get("run_id") or d.review:
		return
	if not _changed and not _total:
		return
	var body = {"run_id":d.frame.run_id,"revision":d.frame.revision}
	if _changed:
		body.reading_index = _cursor
		_changed = false
	if _total and d.frame.get("timing_enabled"):
		_seq += 1
		body.client = _client
		body.seq = _seq
		body.durations = _ms.duplicate()
	_total = 0
	_ms.clear()
	if not body.has("reading_index") and not body.has("durations"):
		return
	d.bridge.send("timing",body,func(reply):
		if not is_instance_valid(d) or not d.active:
			return
		if not reply.ok:
			d.toast("本次阅读位置未能保存，请检查案卷。")
			return
		if body.run_id == d.frame.get("run_id") and body.revision == d.frame.get("revision") and not d.review:
			d.frame.merge(reply.data,true)
	)
