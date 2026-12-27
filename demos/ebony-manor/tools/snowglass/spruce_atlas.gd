extends SceneTree
## Offline artwork for the native glass shader. No downloaded tree cut-outs.
## Run with --headless --path <scratch> --script <this-file> -- <output.webp>.
## Draw the boughs and their uneven caps of snow from the bottom to the tip.

const NEEDLES := ["233748", "26445b", "203a51", "18364b", "294862", "31546b"]
const MANTLE := ["bfd3e1", "dee7ed", "9eb9d0", "accbde", "d2e0eb"]
var strokes := PackedStringArray()
var rng := RandomNumberGenerator.new()

func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 1:
		push_error("Please specify the atlas path after --")
		quit(2)
		return
	rng.seed = 0x5aa1a011
	strokes.append('<svg xmlns="http://www.w3.org/2000/svg" width="1536" height="768">')
	for tree in 4:
		_spruce(192 + tree * 384)
	strokes.append('</svg>')
	var atlas := Image.new()
	var err := atlas.load_svg_from_string("".join(strokes))
	if err == OK:
		atlas.fix_alpha_edges()
		err = atlas.save_webp(args[0], false)
	if err != OK:
		push_error("Atlas generation failed: " + error_string(err))
	quit(err)

func _span(a: float, b: float) -> float:
	return rng.randf_range(a, b)

func _stroke(points: Array, color: String) -> void:
	var profile := PackedStringArray()
	for p: Vector2 in points:
		profile.append("%.2f,%.2f" % [p.x, p.y])
	strokes.append('<polygon points="%s" fill="#%s"/>' % [" ".join(profile), color])

func _spruce(x: float) -> void:
	var height := _span(632., 680.)
	var breadth := _span(136., 155.)
	var bend := _span(-11., 11.)
	_stroke([Vector2(x-9., 768.), Vector2(x+bend, 4.), Vector2(x+9., 768.)], "233444")
	for j in range(48, 0, -1):
		var t := float(j) / 48.
		var mid := x + bend*(1.-t)
		var y := 10. + height*t
		var w := 4. + breadth * pow(t, .79)
		var size := 2.1 + 13.6 * sqrt(t)
		var snow := _span(.52, 1.22)
		for sign_x in [-1., 1.]:
			var length := w * _span(.47, .977)
			_bough(Vector2(mid, y+_span(-5., 5.)), length, sign_x, length*_span(.35,.73), size, snow)
		var side := 1. if rng.randf() > .5 else -1.
		_bough(Vector2(mid,y-4.), w*_span(.06,.34), side, w*_span(.17,.4), size*1.12, snow)

func _bough(p: Vector2, length: float, side: float, drop: float, size: float, snow: float) -> void:
	var n := 4 + roundi(length / 12.)
	var a := _span(.82, 1.11)
	var b := _span(.64, 1.06)
	var skeleton := PackedVector2Array()
	for i in n+1:
		var t := float(i) / n
		var fall := drop * (a*t + b*t*(1.-t)*.65) - pow(t, 5.) * size * .4
		skeleton.append(p + Vector2(length * side * t, fall))
	_stroke([p, skeleton[n-1], skeleton[n/2]+Vector2(0,size), p + Vector2(0,size*.75)], "1f374c")
	for j in range(n-1, -1, -1):
		var root := skeleton[j]
		var width := size * _span(.64, 1.38) * (1.-.72*float(j)/n)
		var points := [root - Vector2(.56*width*side, 0)]
		for k in 7:
			points.append(root+Vector2((k*.3-.12)*side,_span(.42,1.83)-.1*k)*width)
		points.append(root + Vector2(width*.93*side,-width*.16))
		_stroke(points, NEEDLES[rng.randi_range(0, NEEDLES.size()-1)])
	for j in range(n-1, -1, -1):
		if rng.randf()<.043: continue
		var root := skeleton[j]
		var end := skeleton[j+1]
		var r := size * snow * _span(.66,1.05) * (1.-.64*float(j)/n)
		var pts := [
			root + Vector2(-side*r*.44, .16*r),
			root + Vector2(.01, -.31)*r,
			root.lerp(end, .32) + Vector2(0, -.54*r),
			end + Vector2(side*r*.39, -.21*r),
			end + Vector2(side*r*.54, .18*r),
			end + Vector2(0, r*.38),
			root.lerp(end,.34) + Vector2(0, r*.13)
		]
		_stroke(pts, MANTLE[rng.randi_range(0,MANTLE.size()-1)])

