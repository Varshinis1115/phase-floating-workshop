extends Node2D

const MOVE_SPEED := 240.0
const START_POSITION := Vector2(640.0, 390.0)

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
	player_position.x = clampf(player_position.x, 32.0, 1248.0)
	player_position.y = clampf(player_position.y, 32.0, 688.0)
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(1280.0, 720.0)), Color(0.035, 0.055, 0.12))

	for i in range(24):
		var star_position := Vector2(float((i * 193 + 61) % 1280), float((i * 107 + 37) % 720))
		draw_circle(star_position, 2.0 if i % 3 == 0 else 1.0, Color(0.63, 0.77, 0.96, 0.55))

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(400.0, 475.0),
			Vector2(515.0, 435.0),
			Vector2(765.0, 435.0),
			Vector2(880.0, 475.0),
			Vector2(825.0, 510.0),
			Vector2(455.0, 510.0),
		]),
		Color(0.24, 0.62, 0.68)
	)
	draw_rect(Rect2(Vector2(505.0, 345.0), Vector2(270.0, 95.0)), Color(0.78, 0.83, 0.91))
	draw_rect(Rect2(Vector2(555.0, 375.0), Vector2(58.0, 55.0)), Color(0.3, 0.67, 0.8))
	draw_rect(Rect2(Vector2(664.0, 375.0), Vector2(72.0, 65.0)), Color(0.28, 0.4, 0.55))
	draw_circle(player_position, 18.0, Color(0.98, 0.76, 0.39))
	draw_circle(player_position + Vector2(6.0, -4.0), 3.0, Color(0.08, 0.12, 0.2))
