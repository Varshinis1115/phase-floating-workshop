extends CharacterBody2D

const MOVE_SPEED := 300.0
const ACCELERATION := 1800.0
const FRICTION := 2200.0
const JUMP_SPEED := 560.0


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	direction += float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A))
	direction = clampf(direction, -1.0, 1.0)

	var horizontal_acceleration := ACCELERATION if direction != 0.0 else FRICTION
	velocity.x = move_toward(velocity.x, direction * MOVE_SPEED, horizontal_acceleration * delta)

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = -JUMP_SPEED

	velocity += get_gravity() * delta
	move_and_slide()
