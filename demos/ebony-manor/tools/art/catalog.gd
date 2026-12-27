extends SceneTree
## Build menu thumbnails from native in-game captures. No image enters the scene as a billboard.
const Marks = preload("res://camera/marks.gd")


func _initialize():
	var dir = OS.get_environment("EBONY_WORK")
	for key in Marks.ITEMS:
		var image = Image.load_from_file(dir + "/museum-" + key + ".png")
		if image == null or image.is_empty():
			quit(1)
			return
		image.resize(576, 324, Image.INTERPOLATE_LANCZOS)
		if image.save_webp("res://portraits/" + key + ".webp", true, .896) != OK:
			quit(2)
			return
	quit(0)
