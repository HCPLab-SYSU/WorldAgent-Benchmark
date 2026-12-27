extends RefCounted
## 两次现场试音共用的是同一段 78 帧拟音，门口回忆不使用这套动作。
const Grip = preload("res://cinema/episodes/spill/grip.gd")
const DURATION := 78./30.
const HITS := [.040,.480]
const GOLD_CUP := 1
var spoon: Node3D
var contacts := PackedVector3Array()
var liquids: Array[MeshInstance3D] = []
var waves: Array[ShaderMaterial] = []
var still_water: Material
var whole: Node3D
var chipped: Node3D
var fill: OmniLight3D
var hands: Node3D


func mount(w, root: Node3D, cup: Node3D, body: MeshInstance3D, foot: MeshInstance3D, tea: MeshInstance3D):
	var second := contacts.size() == GOLD_CUP
	var radial := Vector3(-.65 if second else .65,0.,.76).normalized()
	contacts.append(cup.position + radial*.479 + Vector3.UP*.739)
	liquids.append(tea)
	still_water = tea.material_override
	var wave := ShaderMaterial.new()
	wave.shader = _water() if waves.is_empty() else waves[0].shader
	var local := radial.rotated(Vector3.UP,-cup.rotation.y)
	wave.set_shader_parameter("origin",Vector2(local.x,local.z)*.417)
	wave.set_shader_parameter("tone",still_water.albedo_color)
	waves.append(wave)
	if not second:
		return
	whole = w.group(cup,"Whole")
	body.reparent(whole,false)
	foot.reparent(whole,false)
	chipped = w.group(cup,"Chip")
	_fracture(w,body,foot,-cup.rotation.y)
	chipped.hide()
	_hands(w,root)
	spoon = w.group(root,"Teaspoon")
	# 勺尖为局部原点，薄壁凹面朝向镜头。长柄上端始终伸出画外。
	var bowl: Node3D = w.turn(spoon,"steel",[Vector2(0.,0.),Vector2(.074,.004),
		Vector2(.141,.017),Vector2(.187,.039),Vector2(.2,.052),Vector2(.197,.058),
		Vector2(.182,.05),Vector2(.14,.027),Vector2(.075,.014),Vector2(0.,.01)])
	bowl.rotation.x = PI*.5
	bowl.scale.x = .655
	bowl.position = Vector3(0,.2,-.052)
	var stem: Node3D = w.group(spoon,"Stem",Vector3(0,.376,0))
	stem.rotation.z = -.165
	var handle: Node3D = w.turn(stem,"steel",[Vector2(0.,0.),Vector2(.046,.012),
		Vector2(.029,.124),Vector2(.036,.642),Vector2(.074,.981),Vector2(.083,1.05),
		Vector2(.066,1.088),Vector2(0.,1.133)])
	handle.scale.z = .39
	w.line(stem,"gold",Vector3(0,.025,.016),Vector3(0,.537,.014),.004)
	for y in [.076,.092,.133]:
		w.ring(stem,"brass",Vector3(0,y,0),.035,.006).scale.z = .52
	spoon.hide()
	fill = OmniLight3D.new()
	root.add_child(fill)
	fill.position = cup.position + Vector3(.294,.267,.819)
	fill.light_color = Color("ffd09b")
	fill.light_specular = .18
	fill.omni_range = 1.24
	fill.light_energy = 0.
	fill.hide()


# 手套沿用马丁托盘手的仰掌轮廓，指腹压平至盘底。摄影台以分米计。
func _hands(w, root: Node3D):
	hands = w.group(root,"Gloves")
	hands.hide()
	var linen: StandardMaterial3D = w._mats.paper.duplicate()
	linen.albedo_color = Color("e6ddc9")
	linen.roughness = .77
	w._mats.glove = linen
	for side in [-1.,1.]:
		var palm: Node3D = w.group(hands,"Right" if side < 0. else "Left",Vector3(.79*side,0,0))
		palm.basis = Basis(Vector3.BACK,Vector3.RIGHT,Vector3.UP)
		Grip._loft(w,palm,"ink",[
			[-3.65,side*.54,-2.55,.51,.49],[-2.15,side*.29,-1.22,.474,.448],
			[-1.65,side*.18,-.86,.456,.431],
			[-1.32,side*.134,-.78,.421,.402],[-1.34,side*.134,-.78,.39,.366]])
		Grip._loft(w,palm,"glove",[
			[-1.48,side*.15,-.79,.38,.348],[-1.17,side*.08,-.696,.386,.341],
			[-.86,side*.05,-.54,.406,.376],[-.61,0.,-.406,.448,.368],
			[-.39,0.,-.328,.467,.328],[-.12,0.,-.259,.448,.251],
			[.062,0.,-.226,.407,.192],[.174,0.,-.18,.258,.021]])
		for i in 4:
			var x: float = side * (.315 - .209*i)
			var l: float = [.815,.911,.83,.661][i]
			var r: float = [.106,.109,.103,.095][i]
			Grip._loft(w,palm,"glove",[
				[-.114,x,-.201,r,.131],[.18*l,x,-.193,r,.147],
				[.41*l,x*1.06,-.174,r*.94,.143],[.52*l,x*1.08,-.156,r,.137],
				[.67*l,x*1.1,-.132,r*.83,.121],[.8*l,x*1.14,-.109,r*.87,.109],
				[.9*l,x*1.16,-.1,r*.81,.1],[.97*l,x*1.17,-.098,r*.55,.066],
				[l,x*1.18,-.092,.004,.004]])
		Grip._loft(w,palm,"glove",[
			[-.947,.18*side,-.498,.084,.163],[-.692,.361*side,-.383,.213,.287],
			[-.44,.489*side,-.288,.19,.208],[-.283,.603*side,-.192,.144,.152],
			[-.127,.683*side,-.126,.126,.122],[.021,.711*side,-.112,.118,.112],
			[.108,.718*side,-.113,.081,.078],[.15,.718*side,-.116,.006,.009]])


func sample(index: int, u: float) -> float:
	var active := index == 52 or index == 333
	hands.visible = index in [11,384]
	var t := clampf(u,0.,1.) * DURATION if active else 0.
	# 供述时先完整听过两声，再从按住托盘的双手推到同一只金边杯的缺口。
	var focus := smoothstep(.74,2.19,t) if index == 333 else 0.
	if index == 384:
		focus = smoothstep(.65,1.87,u * 2.3)
	# 四段都拍同一套杯碟，缺口始终存在。早期镜头由盘沿或杯肚遮住圈足。
	chipped.visible = active or hands.visible
	whole.visible = not chipped.visible
	fill.visible = focus > 0.
	fill.light_energy = .217 * focus
	spoon.visible = active and t < 1.12
	var slide := smoothstep(HITS[0],HITS[1],t)
	var flight := clampf(inverse_lerp(HITS[0],HITS[1],t),0.,1.)
	var withdraw := smoothstep(HITS[1],1.12,t)
	var rise := .122 * (1.-smoothstep(0.,HITS[0],t)) + .291 * pow(maxf(0.,sin(PI*flight)),1.63)
	rise += .17 * smoothstep(HITS[1],.608,t) + 1.43 * withdraw
	spoon.position = contacts[0].lerp(contacts[1],slide) + Vector3(.355*withdraw,rise,.018*sin(PI*flight))
	spoon.rotation.z = .134 * sin(TAU*flight) - .218 * withdraw
	for i in 2:
		var age: float = t-HITS[i]
		# 第二只杯音尾较短。以固有相位采样涟漪，跳播时不会补打一遍。
		var strength := exp(-maxf(0.,age) * (9.4 if i == GOLD_CUP else 3.2))
		var visible := active and age >= 0. and strength > .016
		waves[i].set_shader_parameter("age",age if visible else 0.)
		waves[i].set_shader_parameter("strength",strength if visible else 0.)
		liquids[i].material_override = waves[i] if visible else still_water
	return focus


# 敲击点位于茶面外缘。三道波峰从该处传到对岸，明暗与镜面反射共用法线。
func _water() -> Shader:
	var shader := Shader.new()
	shader.code = """
shader_type spatial;
uniform vec4 tone : source_color;
uniform vec2 origin;
uniform float age;
uniform float strength;
varying vec2 plane;
void vertex() { plane = VERTEX.xz; }
void fragment() {
	vec2 off = plane-origin;
	float d = length(off);
	float path = age*1.72-d;
	float packet = smoothstep(-.046,.01,path)*(1.-smoothstep(.23,.51,path));
	float slope = sin(path*48.0)*packet*strength*(1.-smoothstep(.391,.428,length(plane)));
	vec2 tilt = slope*off/max(d,.0001);
	vec3 delta = mat3(VIEW_MATRIX)*mat3(MODEL_MATRIX)*vec3(tilt.x,0.,tilt.y);
	NORMAL = normalize(NORMAL+.28*delta);
	ALBEDO = tone.rgb * (1.+.37*slope) + vec3(.152,.081,.022) * max(0.,slope);
	METALLIC = .04;
	ROUGHNESS = .135;
}
"""
	return shader


# 只从右杯的圈足向内削去一角，杯肚和杯内壁保持原形。缺口两边的金线随断面截断。
func _fracture(w, body: MeshInstance3D, foot: MeshInstance3D, front: float):
	var arrays := body.mesh.surface_get_arrays(0)
	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var colors := PackedColorArray()
	for i in verts.size():
		var p := verts[i]
		var tint := Color.WHITE
		if p.y < .13 and p.length_squared() > .04:
			var angle := wrapf(atan2(p.x,p.z)-front,-PI,PI)
			var distance := absf(angle+.035)
			var amount := (1.-smoothstep(.107,.432,distance))*(.926+.074*sin(angle*35.))
			if amount > 0.:
				var bottom := p.y < .08
				var inward := Vector3(p.x,0,p.z).normalized()
				verts[i] = p + amount*(Vector3.UP*(.084 if bottom else .045)-inward*(.072 if bottom else .039))
				tint = Color.WHITE.lerp(Color(.51,.291,.143),amount)
		colors.append(tint)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_COLOR] = colors
	var skin := ArrayMesh.new()
	skin.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
	var porcelain: MeshInstance3D = w.mesh(chipped,skin,"ivory")
	var glaze: StandardMaterial3D = body.material_override.duplicate()
	glaze.vertex_color_use_as_albedo = true
	porcelain.material_override = glaze
	var trim := foot.mesh.surface_get_arrays(0)
	var ring: PackedVector3Array = trim[Mesh.ARRAY_VERTEX]
	var indices: PackedInt32Array = trim[Mesh.ARRAY_INDEX]
	var keep := PackedInt32Array()
	for i in range(0,indices.size(),3):
		var p := ring[indices[i]] + ring[indices[i+1]] + ring[indices[i+2]]
		if absf(wrapf(atan2(p.x,p.z)-front+.035,-PI,PI)) > .385:
			keep.append_array(indices.slice(i,i+3))
	trim[Mesh.ARRAY_INDEX] = keep
	var broken := ArrayMesh.new()
	broken.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,trim)
	w.mesh(chipped,broken,"brass",foot.position)
