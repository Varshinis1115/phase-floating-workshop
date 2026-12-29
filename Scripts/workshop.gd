extends Node2D


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
		get_viewport().set_input_as_handled()


func _draw() -> void:
	var wall_color := Color(0.14, 0.21, 0.32)
	var wall_edge_color := Color(0.29, 0.42, 0.56)
	var floor_color := Color(0.23, 0.31, 0.40)
	var platform_color := Color(0.28, 0.61, 0.68)

	draw_rect(Rect2(Vector2.ZERO, Vector2(1280.0, 720.0)), Color(0.07, 0.11, 0.18))

	# Side walls and floor frame the room within the camera view.
	draw_rect(Rect2(Vector2(0.0, 0.0), Vector2(56.0, 640.0)), wall_color)
	draw_rect(Rect2(Vector2(1224.0, 0.0), Vector2(56.0, 640.0)), wall_color)
	draw_rect(Rect2(Vector2(0.0, 640.0), Vector2(1280.0, 80.0)), floor_color)
	draw_line(Vector2(56.0, 0.0), Vector2(56.0, 640.0), wall_edge_color, 4.0)
	draw_line(Vector2(1224.0, 0.0), Vector2(1224.0, 640.0), wall_edge_color, 4.0)
	draw_line(Vector2(0.0, 640.0), Vector2(1280.0, 640.0), wall_edge_color, 4.0)

	# Simple raised platforms at different heights.
	_draw_platform(Rect2(Vector2(150.0, 510.0), Vector2(250.0, 24.0)), platform_color)
	_draw_platform(Rect2(Vector2(470.0, 425.0), Vector2(220.0, 24.0)), platform_color)
	_draw_platform(Rect2(Vector2(790.0, 340.0), Vector2(220.0, 24.0)), platform_color)
	_draw_platform(Rect2(Vector2(330.0, 270.0), Vector2(180.0, 24.0)), platform_color)


func _draw_platform(platform_rect: Rect2, platform_color: Color) -> void:
	draw_rect(platform_rect, platform_color)
	draw_rect(Rect2(platform_rect.position, Vector2(platform_rect.size.x, 5.0)), Color(0.62, 0.85, 0.84))
