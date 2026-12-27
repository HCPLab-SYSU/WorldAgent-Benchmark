extends SceneTree

const Timeline = preload("res://world/timeline.gd")
const Floorplan = preload("res://checks/floorplan.gd")
const Routes = preload("res://world/routes.gd")
const EPSILON := 0.01
const STEP_SECONDS := 10

var film := Timeline.new()
var story: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/story.json"))
var plan := Floorplan.new()
var failures := 0
var closest_pair := INF
var largest_turn := 0.0
var segments := 0
var samples := 0


func _init() -> void:
	check_tape()
	check_ticks()
	check_momentum()
	check_seek()
	check_geometry()
	if failures > 0:
		push_error("Timeline errors: %s" % failures)
		quit(1)
		return
	print("Replay OK | %d poses, %d segments, %d ordered events, %d door crossings" %
		[samples, segments, film.events.size(), plan.crossings])
	print("Minimum portal margin %.3fm; minimum pair distance %.3fm; largest turn %.2f degrees per %ds" %
		[plan.least_clearance, closest_pair, rad_to_deg(largest_turn), STEP_SECONDS])
	quit()


func expect(ok: bool, cause: String) -> void:
	if not ok:
		failures += 1
		if failures < 10:
			push_error(cause)


func check_tape() -> void:
	expect(film.duration == 554400 and film.tick == 600, "Unexpected endpoint or sampling clock")
	expect(film.order == story.order and film.tracks == story.tracks, "Motion staging mutated the recording")
	expect(film.at(-1) == film.at(0) and film.at(INF) == film.at(film.duration), "Boundary clamp")
	expect(film.at(NAN) == film.at(0), "NaN guard")
	expect(film.event_time("missing") == -1, "Missing event sentinel")
	expect(film.events.size() == story.events.size(), "Missing or invented event")
	var seq := -1
	for i in film.events.size():
		var e := film.events[i]
		var raw: Array = story.events[i]
		expect(e.time == raw[0] and e.seq == raw[1] and e.id == raw[2] and e.seq > seq, "Event order")
		seq = e.seq
	for who in film.order:
		var location: String = story.people[who]
		var end := 0.0
		var home: Dictionary = film.at(0).poses[who]
		expect(Vector2(home.x, home.z).is_equal_approx(Routes.standing(who, location)), "Home mark " + who)
		var legs: Array = film.tracks[who]
		for j in legs.size():
			var row: Array = legs[j]
			var finish: float = row[1]
			expect(row[0] >= end and finish > row[0] and row[2] == location, "Disconnected track " + who)
			expect(story.edges.has([location, row[3]]) or story.edges.has([row[3], location]), "Unknown edge")
			end = finish
			location = row[3]
			segments += 1
			if finish > film.duration:
				continue
			var a: Dictionary = film.at(finish-EPSILON).poses[who]
			var b: Dictionary = film.at(finish).poses[who]
			var stopping: bool = j+1 == legs.size() or legs[j+1][4] != row[4]
			var spot: Vector2 = Routes.standing(who, location) if stopping else Routes.ANCHORS[location]
			expect(Vector2(b.x,b.z).distance_to(spot) < 0.001, "Missed mark " + who)
			expect((b.walk == 0.0) == stopping, "Stop at an intermediate point " + who)
			expect(a.cell == row[2] and b.cell == row[3], "Late cell switch at %s" % finish)
			expect(absf(a.phase - b.phase) < 0.005, "Foot phase reset at %s" % finish)
			expect(Vector2(a.x,a.z).distance_to(Vector2(b.x,b.z)) < 0.001, "Jump at %s" % finish)


func check_ticks() -> void:
	# Independent left-to-right fold over the recording. No presentation
	# geometry is consulted to decide a person's world location.
	var state_index := 0
	for time in range(0, int(film.duration)+1, int(film.tick)):
		if state_index+1 < story.states.size() and time >= story.states[state_index+1][0]:
			state_index += 1
		var state: Array = story.states[state_index]
		var frame := film.at(time)
		expect(frame.time == time and frame.fuel == state[1] and frame.powered == state[2] and
			frame.storm == state[3] and frame.outcome == state[4], "Wrong environment at %s" % time)
		for i in story.order.size():
			var who: String = story.order[i]
			var location: String = story.people[who]
			for row in story.tracks[who]:
				if time < row[1]:
					break
				location = row[3]
			var p: Dictionary = frame.poses[who]
			expect(p.cell == location and p.status == state[5][i][0] and p.hp == state[5][i][1],
				"Wrong state at %s for %s" % [time,who])
			samples += 1


# 逐段检查启停。经过一个中间格时，不能产生多余的收步或点头。
func check_momentum() -> void:
	var left := 0
	var right := 0
	for who in film.order:
		var rows: Array = film.tracks[who]
		for j in rows.size():
			var row: Array = rows[j]
			var half := minf(95., (row[1] - row[0]) * .075)
			var start: bool = j == 0 or rows[j-1][4] != row[4]
			var stop: bool = j == rows.size()-1 or rows[j+1][4] != row[4]
			if row[0] + half <= film.duration:
				var launch: Dictionary = film.at(row[0]+half).poses[who]
				expect(is_equal_approx(launch.accel, float(start)), "Wrong departure " + who)
			if row[1] - half <= film.duration:
				var brake: Dictionary = film.at(row[1]-half).poses[who]
				expect(is_equal_approx(brake.accel, -float(stop)), "Wrong arrival " + who)
			var t := float(row[0])
			if t < 60. or t > film.duration-60.:
				continue
			var pose: Dictionary = film.at(t).poses[who]
			if pose.status in ["dead", "out"]:
				continue
			var a: float = film.at(t-60.).poses[who].yaw
			var b: float = film.at(t+60.).poses[who].yaw
			var turn := angle_difference(a, pose.yaw) + angle_difference(pose.yaw, b)
			expect(is_equal_approx(pose.turn, clampf(turn, -1.8, 1.8)), "Reversed corner " + who)
			left += int(turn < -.1)
			right += int(turn > .1)
	expect(left > 0 and right > 0, "Missing left or right turns")


func check_seek() -> void:
	var samples_at := {}
	for event in film.events:
		for dt in [-0.125, 0.0, 0.125]:
			var t: float = event.time + dt
			samples_at[t] = film.at(t)
	for who in film.order:
		for row in film.tracks[who]:
			var middle: float = (row[0]+row[1])*0.5
			if middle <= film.duration:
				samples_at[middle] = film.at(middle)
	var sample_times := samples_at.keys()
	sample_times.reverse()
	for t in sample_times:
		expect(samples_at[t] == film.at(t), "Reverse seek diverged at %s" % t)
	var outage := film.event_time("lights_off")
	expect(film.at(outage-EPSILON).powered and not film.at(outage).powered, "Power cutoff")
	var attack := film.event_time("writer_attack")
	var at_attack: Dictionary = film.at(attack).poses
	var a: Dictionary = at_attack.writer
	var b: Dictionary = at_attack.detective
	var offset := Vector2(b.x - a.x, b.z - a.z)
	expect(a.cell == b.cell and absf(offset.length() - 0.98) < 0.001, "Encounter staging")
	expect(Vector2(sin(a.yaw),cos(a.yaw)).dot(offset.normalized()) > 0.999, "Attack orientation")
	expect(b.hp < film.at(attack-EPSILON).poses.detective.hp, "Attack before damage")
	var death := film.event_time("merchant_death_unseen")
	expect(film.at(death-EPSILON).poses.merchant.status != "dead" and
		film.at(death).poses.merchant.status == "dead", "Merchant death timing")
	var final := film.at(film.duration)
	var gardener: Dictionary = final.poses.gardener
	expect(final.outcome == "killer_escaped" and final.poses.writer.status == "out", "Terminal state")
	expect(gardener.cell == "c2_0" and gardener.walk > 0 and is_equal_approx(gardener.x, -11.25),
		"An unfinished final movement must not be discarded or completed")
	final.poses.gardener.x = 0
	expect(film.at(film.duration).poses.gardener.x != 0, "Pose leaks between reads")


func check_geometry() -> void:
	var previous: Dictionary = film.at(0).poses
	for t in range(STEP_SECONDS, int(film.duration)+1, STEP_SECONDS):
		var now: Dictionary = film.at(t).poses
		for i in film.order.size():
			var who: String = film.order[i]
			var a: Dictionary = previous[who]
			var b: Dictionary = now[who]
			if a.walk == 0 and b.walk == 0:
				if a.x != b.x or a.z != b.z or absf(angle_difference(a.yaw, b.yaw)) > 0.4:
					expect(false, "Stationary jump %s at %s" % [who,t])
				continue
			var p := Vector2(a.x, a.z)
			var q := Vector2(b.x, b.z)
			var angle := absf(angle_difference(a.yaw,b.yaw))
			largest_turn = maxf(largest_turn,angle)
			if not (p.is_finite() and q.is_finite() and is_finite(b.yaw) and is_finite(b.phase) and
					b.walk >= 0 and b.walk <= 1 and angle < 0.4 and p.distance_to(q) <= 0.09):
				expect(false, "Discontinuous movement %s at %s" % [who,t])
			if not plan.allows(p,q):
				expect(false, "Wall collision %s at %s" % [who,t])
			var path_length: float = (b.phase-a.phase)*Routes.GAIT[who].y/TAU
			if absf(path_length-p.distance_to(q)) > 0.001:
				expect(false, "Foot sliding %s at %s" % [who,t])
			for other in film.order:
				if other == who:
					continue
				var center: Dictionary = now[other]
				closest_pair = minf(closest_pair, q.distance_to(Vector2(center.x,center.z)))
		previous = now
	expect(closest_pair > 0.55, "Walkers intersect")
	expect(plan.crossings == 231, "Missing or excess door crossings")
