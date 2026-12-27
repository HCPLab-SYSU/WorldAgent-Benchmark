extends RefCounted
## Read-only join. Lines point into the screenplay. The clock, conditions and
## movements below use the observation export and never infer unused branches.
const Threads = preload("threads.gd")
const Lang = preload("res://locale/language.gd")
const CLOCK = preload("res://manor/clockwork.gd")
# At minimum zoom the canvas can straddle three chapters, each with up to
# eight illustrated nodes. Keep one bounded cache shared by all four views.
const MAX_PLATES := 24
const TAGS = {
	"gen_burn":["燃料消耗","Fuel consumed"],"lights_off":["照明中断","Power lost"],
	"merchant_retire":["商人离席","Fenn retires"],"merchant_retire_go":["抵达卧房","At the bedroom"],
	"merchant_retired":["商人安顿","Fenn settles in"],"hunt_on":["追逐开始","Pursuit begins"],
	"writer_attack":["大厅遇袭","Attack in the hall"],"writer_hunt":["抵达商人房","At Fenn’s door"],
	"merchant_death_unseen":["商人身亡","Fenn dies"],"writer_covering":["离开现场","Leaving the scene"],
	"writer_covering_arrived":["回到大厅","Return to the hall"],"storm_off":["风雪停歇","Snow subsides"],
	"writer_flee_on_storm":["准备出逃","Flight begins"],"writer_flee":["抵达大门","At the gate"],
	"killer_escaped":["逃离庄园","Escape"],"outcome_killer_escaped":["原案终止","Final state"]
}
var chapter := 0
var board := []
var rows := []
var start := 0.
var end := 0.
var before := {}
var after := {}
var movements := {}
var parties := []
var cues := 0
var plates := {}
var comparison := []
var _times := []
var _bounds := []
var _traces := {}

static func loc(zh:String,en:String) -> String:
	return en if Lang.en else zh

static func stamp(t:float) -> String:
	return "%02d:%02d" % [floori(t/60.),floori(t)%60]

static func date(t:float) -> String:
	var absolute = int(CLOCK.START+t)
	return loc("第%d天  %02d:%02d","Day %d  %02d:%02d") % [1+absolute/86400,(absolute/3600)%24,(absolute/60)%60]

func setup(f):
	for row in f.data.chapters:
		_bounds.append(float(row.start))
		_times.append(0.)
	_bounds.append(f.duration)
	for s in f.data.scenes:
		var n = int(f.data.cuts[int(s.index)].chapter)
		_times[n] = maxf(_times[n],float(s.time))

func boundary(i:int) -> float:
	return _bounds[i+1]

func completed(t:float) -> int:
	for i in range(7,-1,-1):
		if t>=boundary(i)-.000001:
			return i
	return -1

static func webp(path: String) -> Texture2D:
	# The native pack contains the original WebP bytes, not editor imports.
	var image := Image.new()
	if image.load_webp_from_buffer(FileAccess.get_file_as_bytes(path)) != OK or image.is_empty():
		return null
	image.generate_mipmaps()
	return ImageTexture.create_from_image(image)

func photo(i:int) -> Texture2D:
	# Never mutate the cache while painting an already visible frame.
	if not plates.has(i):
		if plates.size() >= MAX_PLATES:
			plates.erase(plates.keys()[0])
		plates[i] = webp("res://cinema/atlas/stills/%03d.webp" % i)
	return plates[i]

func choose(f,n:int):
	chapter = n
	_traces.clear()
	board = Threads.CHAPTERS[n]
	comparison.clear()
	for index in Threads.ECHOES[n][0]:
		for ch in range(n+1):
			for item in Threads.CHAPTERS[ch]:
				if item[0] == index:
					comparison.append(item)
		for item in Threads.ADDITIONAL:
			if item[0]==index and f.data.cuts[index].chapter<=n:
				comparison.append(item)
	start = _times[n-1] if n else 0.
	end = _times[n]
	var timeline = f.get_parent().recording
	before = timeline.at(start)
	after = timeline.at(end)
	rows.clear()
	movements.clear()
	parties.clear()
	cues = 0
	for line in f.data.cuts:
		if int(line.chapter)==n and not line.id.is_empty():
			cues+=1
			if line.speaker not in parties and not line.speaker.is_empty() and not line.record:
				parties.append(line.speaker)
	# Do not identify the perpetrator from the recording before the confession.
	for e in timeline.events:
		if e.time>start and e.time<=end:
			if n<7 and e.id in ["writer_hunt","writer_covering","writer_covering_arrived"]:
				continue
			rows.append(e)
	for role in timeline.order:
		if role not in parties or (role=="writer" and n<7):
			continue
		var legs = []
		for leg in timeline.tracks[role]:
			if leg[1]>start and leg[1]<=end:
				legs.append(leg)
		if legs.size():
			movements[role] = legs

func quote(f,i:int,echo:=false) -> String:
	var c = f.data.cuts[(comparison if echo else board)[i][0]]
	return Lang.line(c.id,c.text)

func speaker(f,i:int,echo:=false) -> String:
	var c = f.data.cuts[(comparison if echo else board)[i][0]]
	if c.record:
		return loc("门后的人声","The voice") if not int(c.chapter) else loc("录音","Recording")
	return Lang.text(f.data.cast[c.speaker].name) if f.data.cast.has(c.speaker) else loc("旁白","Narrator")

func elapsed(f,i:int) -> String:
	return stamp(f.data.cuts[board[i][0]].start/30.)

func state_label(s:Dictionary) -> String:
	return loc("余油 %d    ·    %s    ·    %s","Fuel %d    ·    %s    ·    %s") % [s.fuel,
		loc("有电","Power on") if s.powered else loc("停电","Power off"),
		loc("暴雪","Storm") if s.storm else loc("雪停","Clear")]

func trace(f,i:int) -> String:
	# Each time sample includes all actors. The selected line remains unchanged
	# while the diagram redraws, even as the decorative snow keeps moving.
	var key := 2*i + int(Lang.en)
	if _traces.has(key):return _traces[key]
	var event = rows[i]
	var world = f.get_parent().recording
	var old = world.at(event.time-0.01)
	var new_state = world.at(event.time)
	var text = date(event.time)+"    /    "+TAGS[event.id][int(Lang.en)]
	if old.fuel!=new_state.fuel:
		text += loc("    ·    燃料 ","    ·    Fuel ")+"%d → %d"%[old.fuel,new_state.fuel]
	if old.powered != new_state.powered:
		text += loc("    ·    供电 → 停电","    ·    Power on → off")
	if old.storm != new_state.storm:
		text += loc("    ·    暴雪 → 雪停","    ·    Storm → clear")
	if new_state.outcome and not old.outcome:
		text += loc("    ·    终局已确定","    ·    Outcome recorded")
	_traces[key]=text
	return text
