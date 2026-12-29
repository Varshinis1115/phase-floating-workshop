extends Control

@onready var start_button: Button = $Center/Menu/StartButton
@onready var quit_button: Button = $Center/Menu/QuitButton


func _ready() -> void:
	start_button.pressed.connect(_start_game)
	quit_button.pressed.connect(_quit_game)
	start_button.grab_focus()


func _start_game() -> void:
	get_tree().change_scene_to_file("res://Scenes/Workshop.tscn")


func _quit_game() -> void:
	get_tree().quit()
