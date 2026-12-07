extends Node

var global_input : GlobalInput = GlobalInput.new()
var mouse_coords : Vector2 = Vector2.ZERO

@onready var check : bool = OS.has_feature("linux") or OS.has_feature("linuxbsd")


func _process(_delta: float) -> void:
	var screen_pos: Vector2
	var screen_size: Vector2
	var main_marker : Monitor = Global.main.get_node("%Marker")
	
	if is_instance_valid(main_marker):
		screen_pos = main_marker.get_cached_screen_position(main_marker.current_screen)
		screen_size = main_marker.get_screen_size()
	else:
		screen_pos = DisplayServer.screen_get_position(0)
		screen_size = DisplayServer.screen_get_size(0)
	
	mouse_coords = global_input.get_virtual_mouse_position()
	mouse_coords = mouse_coords.clamp(screen_pos, screen_pos + screen_size)

	if is_instance_valid(main_marker):
		var screen_offset : Vector2 = Vector2(main_marker.get_cached_screen_position(main_marker.current_screen))
		mouse_coords = mouse_coords - screen_offset

	global_input.update_virtual_mouse(1.0, screen_pos, screen_size, true)
