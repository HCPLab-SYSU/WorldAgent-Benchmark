extends RefCounted
## Detective edition desk. All mutable investigation state belongs to the local kernel.
const NewCase = preload("res://detective/desk/new_case.gd")
const Profile = preload("res://detective/desk/connection.gd")
const Registry = preload("res://detective/desk/registry.gd")
const Pause = preload("res://detective/desk/pause.gd")
const Foyer = preload("res://detective/desk/foyer.gd")
var foyer

var draft = NewCase.new()

func build(d, root: Control) -> void:
	match d.page:
		"home":
			home(d, root)
		"setup":
			draft.build(d, root)
		"config":
			Profile.build(d, root)
		"saves":
			Registry.build(d, root)
		"pause":
			Pause.build(d, root)

func key(d, event: InputEventKey) -> bool:
	if not event.pressed or event.echo:
		return false
	if d.page == "home" and is_instance_valid(foyer) and foyer.handle(event):
		return true
	if event.keycode == KEY_ESCAPE:
		if d.page == "home":
			if not d.busy:
				d.to_menu()
			return true
		if d.page == "pause" and d.arg.has("alert"):
			d.arg.erase("alert")
			d.redraw()
			return true
	return false

func _new(d) -> void:
	if d.review or d.busy:
		return
	draft = NewCase.new()
	d.push("setup")

func _start_offline(d) -> void:
	# Discard the previous setup draft, including optional stories and API mode.
	draft = NewCase.new()
	draft._begin(d)

func home(d, root: Control) -> void:
	foyer = Foyer.new()
	root.add_child(foyer)
	foyer.bind(d, _new.bind(d), _start_offline.bind(d))
