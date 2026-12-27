extends RefCounted
## 发行包直接放入 Ogg，导入器不参与。配乐与房间底声常驻，台词只保留近几句。
const VOICE_CACHE := 8
var _beds := {}
var _lines := {}


func clip(path: String, loop: bool = false, speech: bool = false) -> AudioStreamOggVorbis:
	var cache := _lines if speech else _beds
	if cache.has(path):
		return cache[path]
	if speech and cache.size() >= VOICE_CACHE:
		cache.erase(cache.keys()[0])
	var stream: AudioStreamOggVorbis
	if FileAccess.file_exists(path):
		stream = AudioStreamOggVorbis.load_from_buffer(FileAccess.get_file_as_bytes(path))
	if stream != null and stream.get_length() > 0.0:
		stream.loop = loop
	else:
		push_warning("无法播放电影音频 " + path)
		stream = null
	# 缺失的句子也记一次，保留字幕且不逐帧重试。
	cache[path] = stream
	return stream


static func surface_noise() -> AudioStreamWAV:
	# 78 转唱片四圈。固定种子，孤立的针噪随盘面周期出现，接缝两侧收至零。
	const RATE := 12000
	var count := roundi(RATE * 4.0 * 60.0 / 78.0)
	var pcm := PackedByteArray()
	pcm.resize(count * 2)
	var rng := RandomNumberGenerator.new()
	rng.seed = 7843
	var fleck := 0.0
	for i in count:
		if rng.randf() < 0.0005:
			fleck = rng.randf_range(-0.58, 0.58)
		var fade := smoothstep(0., 85., mini(i, count - i - 1))
		var sample := (rng.randf_range(-0.075, 0.075) + fleck) * fade
		pcm.encode_s16(2 * i, roundi(sample * 32767.0))
		fleck *= 0.82
	var disc := AudioStreamWAV.new()
	disc.format = AudioStreamWAV.FORMAT_16_BITS
	disc.mix_rate = RATE
	disc.data = pcm
	disc.loop_mode = AudioStreamWAV.LOOP_FORWARD
	disc.loop_end = count
	return disc
