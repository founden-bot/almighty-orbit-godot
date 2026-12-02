extends Node3D
## Plays the animations stored in orbit.glb.
##
## Drag with the left mouse button to turn the character. Press 1, 2, ... or
## click a button to switch clips. To use your own character, replace
## orbit.glb (or instance your GLB under this node) and keep the path to its
## AnimationPlayer in sync below.

@onready var orbit: Node3D = $Orbit
@onready var camera: Camera3D = $Camera3D
@onready var player: AnimationPlayer = $Orbit/AnimationPlayer

var clips: Array[StringName] = []
var status := Label.new()

func _ready() -> void:
	_set_up_environment()
	_collect_clips()
	_frame_camera()
	_build_hud()
	if not clips.is_empty():
		_play(clips[0])

func _collect_clips() -> void:
	for clip_name in player.get_animation_list():
		if clip_name == &"RESET":
			continue
		# glTF clips import as one-shot animations. Loop them for a demo.
		player.get_animation(clip_name).loop_mode = Animation.LOOP_LINEAR
		clips.append(clip_name)
	print("Animations in orbit.glb: ", clips)

func _play(clip_name: StringName) -> void:
	player.play(clip_name)
	status.text = "Playing: %s  (%.1f s)" % [clip_name, player.current_animation_length]

func _set_up_environment() -> void:
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.93, 0.94, 0.95)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(1, 1, 1)
	environment.ambient_light_energy = 0.55
	var world := WorldEnvironment.new()
	world.environment = environment
	add_child(world)

func _frame_camera() -> void:
	# Aim the camera at the character whatever its size. glTF models face +Z,
	# so the camera sits on the +Z side.
	var bounds := _mesh_bounds(orbit)
	var center := bounds.get_center()
	var height := maxf(bounds.size.y, bounds.size.x)
	var distance := height * 0.5 / tan(deg_to_rad(camera.fov) * 0.5) * 1.35
	camera.position = center + Vector3(0, 0, distance)
	camera.look_at(center)

func _mesh_bounds(root: Node) -> AABB:
	var bounds := AABB()
	var first := true
	for node in root.find_children("*", "MeshInstance3D", true, false):
		var mesh_node := node as MeshInstance3D
		var box := mesh_node.global_transform * mesh_node.get_aabb()
		bounds = box if first else bounds.merge(box)
		first = false
	return bounds

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 16)
	layer.add_child(panel)
	var box := VBoxContainer.new()
	panel.add_child(box)
	box.add_child(status)
	var row := HBoxContainer.new()
	box.add_child(row)
	for clip_name in clips:
		var button := Button.new()
		button.text = str(clip_name)
		button.pressed.connect(_play.bind(clip_name))
		row.add_child(button)
	var hint := Label.new()
	hint.text = "Drag to turn Orbit. Keys 1-%d switch clips." % clips.size()
	box.add_child(hint)

func _unhandled_input(event: InputEvent) -> void:
	var motion := event as InputEventMouseMotion
	if motion and motion.button_mask & MOUSE_BUTTON_MASK_LEFT:
		orbit.rotate_y(motion.relative.x * 0.01)
		return
	var key := event as InputEventKey
	if key and key.pressed and not key.echo:
		var index: int = key.keycode - KEY_1
		if index >= 0 and index < clips.size():
			_play(clips[index])
