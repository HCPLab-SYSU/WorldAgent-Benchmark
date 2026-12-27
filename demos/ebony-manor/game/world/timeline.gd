extends RefCounted

## Pure observer API. This object has no clock and never submits actions.
## tracks[actor] holds raw [start, end, from_cell, to_cell, movement_id]
## rows. Display-only staging is private to the motion sampler.
const Motion = preload("res://world/motion.gd")
const SOURCE := "res://data/story.json"

var duration: float
var tick: float
var events: Array[Dictionary] = []
var tracks: Dictionary
var order: Array
var people: Dictionary

var _samples: Array
var _times := PackedFloat64Array()
var _actors: Array[Motion] = []


func _init() -> void:
	var recording: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(SOURCE))
	duration = recording.duration
	tick = recording.tick
	tracks = recording.tracks
	order = recording.order
	people = recording.people
	_samples = recording.states
	for state in _samples:
		_times.append(state[0])
	for row in recording.events:
		events.append({"time": float(row[0]), "seq": int(row[1]), "id": String(row[2])})
	events.sort_custom(_event_before)
	var attack := event_time("writer_attack")
	for id in order:
		_actors.append(Motion.new(id, people[id], tracks[id], attack))


static func _event_before(a: Dictionary, b: Dictionary) -> bool:
	return a.seq < b.seq if a.time == b.time else a.time < b.time


## First occurrence of a recorded event. Missing events return -1.
func event_time(id: String) -> float:
	for event in events:
		if event.id == id:
			return event.time
	return -1.0


func at(seconds: float) -> Dictionary:
	var time := clampf(seconds, 0.0, duration) if not is_nan(seconds) else 0.0
	# Recorded snapshots already contain every committed effect of the instant.
	var sample: Array = _samples[_times.bsearch(time, false) - 1]
	var poses := {}
	for i in order.size():
		poses[order[i]] = _actors[i].at(time, sample[5][i])
	return {"time": time, "fuel": int(sample[1]), "powered": sample[2],
		"storm": sample[3], "outcome": sample[4], "poses": poses}

