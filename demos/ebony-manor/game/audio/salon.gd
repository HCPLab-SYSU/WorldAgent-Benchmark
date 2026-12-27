extends RefCounted
## 试演专用的原创小节和近景声。确定性合成，不采样案件事件或脚步时间。
const RATE := 24000


static func _tone(samples: PackedFloat32Array, start: float, hz: float, level: float,
		decay: float, attack: float = .001) -> void:
	var offset := roundi(start * RATE)
	var length := mini(samples.size() - offset, ceili(8.0 * RATE / decay))
	var step := TAU * hz / RATE
	var fade := exp(-decay / RATE)
	var rise := 1.0 / (attack * RATE)
	for i in length:
		samples[offset + i] += sin(i * step) * level * minf(i * rise, 1.0)
		level *= fade


static func _contact(samples: PackedFloat32Array, start: float, level: float,
		decay: float, brightness: float) -> void:
	var offset := roundi(start * RATE)
	var rng := RandomNumberGenerator.new()
	rng.seed = 923 + offset
	var filtered := 0.0
	var fade := exp(-decay / RATE)
	for i in mini(samples.size() - offset, ceili(8.0 * RATE / decay)):
		filtered = lerpf(filtered, rng.randf_range(-1., 1.), brightness)
		samples[offset + i] += filtered * level * minf(i / 18.0, 1.0)
		level *= fade


static func _clip(samples: PackedFloat32Array) -> AudioStreamWAV:
	var peak := .001
	for sample in samples:
		peak = maxf(peak, absf(sample))
	var pcm := PackedByteArray()
	pcm.resize(samples.size() * 2)
	for i in samples.size():
		var release := smoothstep(0., RATE * .09, samples.size() - 1 - i)
		pcm.encode_s16(i * 2, roundi(samples[i] * release * 24576. / peak))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = RATE
	stream.data = pcm
	return stream


static func _key(samples: PackedFloat32Array, start: float, hz: float, level: float) -> void:
	# 弱音毡触弦后，两根略有失谐的弦一起衰减。高次泛音先退去。
	_contact(samples, start, level * .37, 74., .18)
	for n in range(1, 9):
		var partial := hz * n * sqrt(1.0 + .00018 * (n * n - 1))
		var amplitude := level * sin(n * PI / 8.4) / pow(n, 1.54)
		var decay := 3.0 + .51 * n + .001 * partial
		_tone(samples, start + .003, partial, amplitude, decay, .009)
		_tone(samples, start + .004, partial * 1.0013, amplitude * .52, decay, .011)


static func compose() -> Dictionary:
	var sounds := {}
	var tape := PackedFloat32Array()
	tape.resize(roundi(2.13 * RATE))
	# d 小调。重拍落在低音，两个轻拍稍稍拉开，留空等侦探回答。
	_key(tape, .12, 146.832, 1.0)
	_key(tape, .584, 349.228, .71)
	_key(tape, 1.079, 329.628, .60)
	sounds.waltz = _clip(tape)

	tape.resize(roundi(.65 * RATE))
	tape.fill(0.)
	# 木棋子的短促擦碰与棋盘共鸣。
	_contact(tape, .025, .32, 29., .19)
	_contact(tape, .115, .5, 150., .46)
	_tone(tape, .115, 328., .44, 43.)
	_tone(tape, .115, 884., .3, 71.)
	sounds.chess = _clip(tape)
	tape.fill(0.)
	# 箱面皮革受力，搭扣轻颤，不作开锁声。
	_contact(tape, .023, .6, 14., .09)
	_contact(tape, .105, .44, 134., .71)
	_tone(tape, .105, 545., .22, 54.)
	_tone(tape, .105, 1861., .16, 33.)
	_tone(tape, .108, 2978., .09, 42.)
	sounds.case = _clip(tape)
	tape.fill(0.)
	_contact(tape, .071, .68, 21., .34)
	_contact(tape, .16, 1., 162., .85)
	_tone(tape, .16, 264., .35, 97.)
	_contact(tape, .204, .34, 119., .86)
	sounds.fire = _clip(tape)
	tape.fill(0.)
	# 休止后，托盘上一只杯子碰到碟沿。
	_tone(tape, .31, 189., .44, 47., .006)
	_contact(tape, .31, .52, 90., .21)
	_tone(tape, .339, 1418., .15, 22.)
	_tone(tape, .342, 2426., .077, 28.)
	sounds.tray = _clip(tape)
	return sounds
