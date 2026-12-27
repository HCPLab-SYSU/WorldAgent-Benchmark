extends SceneTree
## The same clock and snow crystal motif as the winter menu.
const MARK = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256" width="256" height="256">
<defs><linearGradient id="rim" x1="0" y1="0" x2=".65" y2="1"><stop stop-color="#f1d395"/><stop offset=".47" stop-color="#a67842"/><stop offset="1" stop-color="#ecc992"/></linearGradient>
<radialGradient id="v"><stop stop-color="#1c4149"/><stop offset="1" stop-color="#071821"/></radialGradient></defs>
<rect x="14" y="14" width="228" height="228" rx="52" fill="url(#v)" stroke="#091924" stroke-width="12"/>
<rect x="16" y="16" width="224" height="224" rx="50" fill="none" stroke="url(#rim)" stroke-width="5"/>
<circle cx="128" cy="128" r="82" stroke="#ae8751" stroke-width="3" fill="none"/>
<circle cx="128" cy="128" r="76" stroke="#8d7043" stroke-width="1.5" fill="none"/>
<g transform="translate(128 128)">"""


func _initialize():
	var svg = MARK
	for n in 8:
		var size = "1" if n % 2 == 0 else ".72"
		svg += (
			'<g transform="rotate(%d) scale(%s)"><path d="M0 25 V92 M-14 66 L0 50 L14 66 M-9 45 L0 32 L9 45" fill="none" stroke="#edca84" stroke-width="5" stroke-linejoin="round"/><path d="M0 104 L-8 92 L0 80 L8 92Z" fill="#f3d49b"/></g>'
			% [45 * n, size]
		)
	svg += '<path d="M0 29 L-29 0 L0 -29 L29 0 Z" stroke="#f5d18e" stroke-width="5" fill="#162f3a"/><path d="M0 -16 L11 0 L0 16 L-11 0 Z" fill="#f5d18e"/></g></svg>'
	var file = Image.new()
	if file.load_svg_from_string(svg, 3.) != OK:
		quit(1)
		return
	file.resize(256, 256, Image.INTERPOLATE_LANCZOS)
	quit(file.save_png("res://art/seal.png"))
