extends Node2D

@onready var selected_label: Label = $HUD/ControlPanel/SelectedLabel
@onready var flow_slider: HSlider = $HUD/ControlPanel/FlowRow/FlowSlider
@onready var flow_value: Label = $HUD/ControlPanel/FlowRow/FlowValue
@onready var gate_button: Button = $HUD/ControlPanel/GateButton

var devices: Array[WorkshopDevice] = []
var selected_device: WorkshopDevice


func _ready() -> void:
	for child in $Devices.get_children():
		var device := child as WorkshopDevice
		if device:
			devices.append(device)
			device.selection_requested.connect(_select_device)

	flow_slider.value_changed.connect(_on_flow_changed)
	gate_button.pressed.connect(_toggle_selected_gate)
	if not devices.is_empty():
		_select_device(devices[0])


func _input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return

	match event.physical_keycode:
		KEY_Q:
			_cycle_device(-1)
		KEY_E:
			_cycle_device(1)
		KEY_UP:
			_adjust_selected_flow(5.0)
		KEY_DOWN:
			_adjust_selected_flow(-5.0)
		KEY_ENTER:
			_toggle_selected_gate()
		_:
			return
	get_viewport().set_input_as_handled()


func _select_device(device: WorkshopDevice) -> void:
	if selected_device:
		selected_device.set_selected(false)
	selected_device = device
	selected_device.set_selected(true)
	_refresh_controls()


func _cycle_device(direction: int) -> void:
	if devices.is_empty():
		return
	var current_index := devices.find(selected_device)
	var next_index := posmod(current_index + direction, devices.size())
	_select_device(devices[next_index])


func _adjust_selected_flow(amount: float) -> void:
	if not selected_device or not selected_device.is_siphon:
		return
	selected_device.adjust_flow(amount)
	_refresh_controls()


func _on_flow_changed(value: float) -> void:
	if not selected_device or not selected_device.is_siphon:
		return
	selected_device.set_flow_percent(value)
	_refresh_controls()


func _toggle_selected_gate() -> void:
	if not selected_device or selected_device.is_siphon:
		return
	selected_device.toggle_gate()
	_refresh_controls()


func _refresh_controls() -> void:
	if not selected_device:
		selected_label.text = "Selected: none"
		flow_slider.editable = false
		gate_button.disabled = true
		return

	if selected_device.is_siphon:
		selected_label.text = "Selected: %s | Siphon" % selected_device.display_name
		flow_slider.editable = true
		flow_slider.set_value_no_signal(selected_device.flow_percent)
		flow_value.text = "%d%%" % roundi(selected_device.flow_percent)
		gate_button.disabled = true
	else:
		var gate_state := "Open" if selected_device.gate_is_open else "Closed"
		selected_label.text = "Selected: %s | Gate %s" % [selected_device.display_name, gate_state]
		flow_slider.editable = false
		flow_value.text = "--"
		gate_button.disabled = false
		gate_button.text = "Close gate" if selected_device.gate_is_open else "Open gate"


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
