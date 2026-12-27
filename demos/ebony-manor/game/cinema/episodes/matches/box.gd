extends Node3D
## 盒面为 Y=0，擦纸在朝向镜头的长边。所有尺寸均用摄影台的分米。
const FACE := .219
const RADIUS := .025
const OFFER := Vector3(-.172, RADIUS, .108)
# 药头沿木梗方向的半轴为 .041，侧划时斜向纸面的投影半径为 .034。
const CONTACT := Vector3(-.207, -.083, FACE + .034)
const TRAVEL := .456
const GRIP := .615
var _flecks: Array[MeshInstance3D] = []
var _paper: ShaderMaterial


func build(w):
	# 象牙色套纸、窄边压金线、露出一点的木质内抽。
	w.block(self, "paper", Vector3(0., -.089, 0.), Vector3(.650, .178, .434))
	w.block(self, "green", Vector3(0., .0005, 0.), Vector3(.649, .001, .399))
	w.block(self, "ink", Vector3(.326, -.089, 0.), Vector3(.002, .157, .409))
	w.block(self, "folio", Vector3(.338, -.089, 0.), Vector3(.025, .145, .394))
	for side in [-1., 1.]:
		w.block(self, "gold", Vector3(.302 * side, .0015, 0.), Vector3(.005, .001, .355))
		w.block(self, "gold", Vector3(0., .0015, .175 * side), Vector3(.603, .001, .005))
	var stamp: Node3D = w.group(self, "Compass", Vector3(.166, .002, -.007))
	w.disk(stamp, "label", Vector3.ZERO, .127, .001)
	w.ring(stamp, "gold", Vector3.ZERO, .124, .003)
	w.ring(stamp, "folio", Vector3.ZERO, .107, .0015)
	var rays := PackedVector2Array()
	for i in 16:
		var length := .097 if i % 4 == 0 else (.062 if i % 2 == 0 else .024)
		rays.append(Vector2.RIGHT.rotated(i * TAU / 16.) * length)
	w.cut(stamp, "paper", rays, .001, .001)
	# 交错的细菱格。红色药头只擦出一道粉痕。
	var strip: MeshInstance3D = w.block(self, "ink", Vector3(0., -.089, FACE - .001),
		Vector3(.602, .118, .002))
	_paper = ShaderMaterial.new()
	_paper.shader = Shader.new()
	_paper.shader.code = """
shader_type spatial;
uniform float travel;
varying vec2 pos;
void vertex() { pos = VERTEX.xy; }
void fragment() {
	vec2 cell = (pos.xx + vec2(1., -1.) * pos.yy) * 45.;
	vec2 line = abs(fract(cell) - .5);
	float grain = smoothstep(.31, .46, max(line.x, line.y));
	float stroke = (1. - smoothstep(.002, .006, abs(pos.y - .006))) *
		step(-.207, pos.x) * (1. - smoothstep(travel - .008, travel, pos.x));
	ALBEDO = mix(vec3(.069,.023,.019), vec3(.37,.158,.073), grain)
		+ stroke * vec3(.19,.067,.023);
	ROUGHNESS = .91;
}
"""
	strip.material_override = _paper
	for i in 9:
		var piece: MeshInstance3D = w.block(self, "fracture" if i % 3 == 0 else "folio",
			Vector3.ZERO, Vector3(.012, .006, .006) * (1. - .04 * i))
		piece.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_flecks.append(piece)


static func stick(w, parent: Node3D) -> Node3D:
	var wood: Node3D = w.group(parent, "Match")
	w.block(wood, "paper", Vector3(.350, 0., 0.), Vector3(.700, .028, .028))
	w.block(wood, "folio", Vector3(.364, .014, -.004), Vector3(.652, .0006, .003))
	w.ball(wood, "fracture", Vector3.ZERO, Vector3(.082, RADIUS * 2., RADIUS * 2.)).name = "Head"
	return wood


func scrape(age: float, fraction: float):
	_paper.set_shader_parameter("travel", CONTACT.x + TRAVEL * fraction)
	# 不用粒子系统，倒带时每一粒粉屑都能回到原来脱落的位置。
	for i in _flecks.size():
		var fleck := _flecks[i]
		var t := age - .017 * i
		fleck.visible = t >= 0. and t < .16
		t = clampf(t, 0., .16)
		var speed := Vector3(.71 + .26 * (i % 4), .43 * sin(3.73 * i) - .26, .44 + .09 * i)
		fleck.position = CONTACT + Vector3.RIGHT * (TRAVEL * smoothstep(0., .167, .017 * i))
		fleck.position += speed * t + Vector3.DOWN * (49. * t * t)
		fleck.rotation = Vector3(i * .3, t * 13., i * 1.7 + t * 29.)
