class_name WorkshopDevice
extends Area2D

signal selection_requested(device: WorkshopDevice)

@export var display_name := "Siphon"
@export var is_siphon := true
@export_range(0.0, 100.0, 5.0) var flow_percent := 50.0
@export var gate_is_open := false

var _selected := false


func _ready() -> void:
	input_event.connect(_on_input_event)
	input_pickable = true
	queue_redraw()


func set_selected(value: bool) -> void:
	if _selected == value:
		return
	_selected = value
	queue_redraw()


func set_flow_percent(value: float) -> void:
	flow_percent = snappedf(clampf(value, 0.0, 100.0), 5.0)
	queue_redraw()


func adjust_flow(amount: float) -> void:
	set_flow_percent(flow_percent + amount)


func toggle_gate() -> void:
	gate_is_open = not gate_is_open
	queue_redraw()


func _on_input_event(_viewport: Viewport, event: InputEvent, _shape_index: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		selection_requested.emit(self)
		get_viewport().set_input_as_handled()


func _draw() -> void:
	if is_siphon:
		_draw_siphon()
	else:
		_draw_gate()

	if _selected:
		draw_rect(Rect2(Vector2(-44.0, -52.0), Vector2(88.0, 104.0)), Color(1.0, 0.82, 0.34), false, 3.0)


func _draw_siphon() -> void:
	draw_rect(Rect2(Vector2(-20.0, -33.0), Vector2(40.0, 66.0)), Color(0.16, 0.25, 0.34))
	draw_rect(Rect2(Vector2(-12.0, -26.0), Vector2(24.0, 52.0)), Color(0.06, 0.12, 0.19))
	var water_height := 44.0 * flow_percent / 100.0
	draw_rect(
		Rect2(Vector2(-8.0, 19.0 - water_height), Vector2(16.0, water_height)),
		Color(0.23, 0.72, 0.91)
	)
	draw_rect(Rect2(Vector2(-24.0, -36.0), Vector2(48.0, 8.0)), Color(0.56, 0.67, 0.74))
	draw_rect(Rect2(Vector2(-24.0, 28.0), Vector2(48.0, 8.0)), Color(0.56, 0.67, 0.74))


func _draw_gate() -> void:
	var frame_color := Color(0.56, 0.67, 0.74)
	var gate_color := Color(0.88, 0.67, 0.3)
	draw_rect(Rect2(Vector2(-36.0, -38.0), Vector2(9.0, 76.0)), frame_color)
	draw_rect(Rect2(Vector2(27.0, -38.0), Vector2(9.0, 76.0)), frame_color)
	draw_rect(Rect2(Vector2(-36.0, 30.0), Vector2(72.0, 8.0)), frame_color)
	if gate_is_open:
		draw_rect(Rect2(Vector2(14.0, -29.0), Vector2(10.0, 59.0)), gate_color)
	else:
		draw_rect(Rect2(Vector2(-27.0, -7.0), Vector2(54.0, 13.0)), gate_color)
