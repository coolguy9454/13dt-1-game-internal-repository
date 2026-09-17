extends Control

@onready var pause_screen: Node = $PauseScreen
@onready var level: Node = $/root/Levels

var paused: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_screen.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	
	if not paused:
		paused = true
		pause_screen.show()
	elif paused:
		paused = false
		pause_screen.hide()


func _on_to_homepage_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	get_tree().change_scene_to_file("res://scenes/game_menu.tscn")


func _on_to_level_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	get_tree().change_scene_to_file("res://scenes/level_selector.tscn")


func _on_restart_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	get_tree().reload_current_scene()
	
