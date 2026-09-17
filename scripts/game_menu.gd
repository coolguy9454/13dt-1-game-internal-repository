extends Control

@onready var play_button: Node = $PlayButton
@onready var music_switch: Node = $MusicSwitch
@onready var sound_effect_switch: Node = $SoundEffectSwitch
@onready var exit_button: Node = $ExitButton
@onready var homepage_animation: Node = $HomepageAnimation


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	homepage_animation.play("starter_animation")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if homepage_animation.frame == 3:
		buttons_show()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_selector.tscn")


func _on_exit_button_pressed() -> void:
	get_tree().free()
	
func buttons_show():
	music_switch.show()
	sound_effect_switch.show()
	play_button.show()
	exit_button.show()
	
