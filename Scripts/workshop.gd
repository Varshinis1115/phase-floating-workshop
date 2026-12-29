extends Node2D

const MOVE_SPEED := 240.0
const START_POSITION := Vector2(640.0, 622.0)

var player_position := START_POSITION


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
		return

	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	direction.x += float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A))
	direction.y += float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
	direction = direction.normalized()
	player_position += direction * MOVE_SPEED * delta
	player_position.x = clampf(player_position.x, 74.0, 1206.0)
	player_position.y = clampf(player_position.y, 80.0, 622.0)
	queue_redraw()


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

	draw_circle(player_position, 18.0, Color(0.98, 0.76, 0.39))
	draw_circle(player_position + Vector2(6.0, -4.0), 3.0, Color(0.08, 0.12, 0.2))


func _draw_platform(platform_rect: Rect2, platform_color: Color) -> void:
	draw_rect(platform_rect, platform_color)
	draw_rect(Rect2(platform_rect.position, Vector2(platform_rect.size.x, 5.0)), Color(0.62, 0.85, 0.84))
