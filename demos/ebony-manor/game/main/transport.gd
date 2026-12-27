extends RefCounted

const Director = preload("res://camera/director.gd")
const SPEEDS = [.125, .25, .5, 1., 2., 4., 8., 16.]
const NORMAL = 450.
var director = Director.new()
var running := false
var direction := 1
var position := 0.
var speed := 3
var film := false
var limit: float
var _queued := false


func _init(duration: float):
	limit = duration


func seek(at: float):
	position = clampf(at, 0., limit)
	director.select(position)
	_queued = true


func cinema(now: bool):
	if now != film:
		film = now
		director.select(position)
		_queued = true


func toggle():
	if not running and (position >= limit and direction == 1 or position <= 0. and direction == -1):
		seek(0. if direction == 1 else limit)
	running = not running


func rate() -> float:
	return direction * SPEEDS[speed] * (director.rate() if film else NORMAL)


func tick(dt: float) -> bool:
	if _queued:
		_queued = false
		return true
	if not running:
		return false
	var current = position
	if film:
		position = director.advance(dt * direction * SPEEDS[speed])
	else:
		position = clampf(position + dt * rate(), 0., limit)
	if (position >= limit and direction == 1) or (position <= 0. and direction == -1):
		running = false
	return absf(position - current) > absf(dt * rate()) * 1.7 + .15
