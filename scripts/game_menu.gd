extends Control

# Variables and constants
@onready var play_button: Node = $PlayButton
@onready var music_switch: Node = $MusicSwitch
@onready var exit_button: Node = $ExitButton
@onready var homepage_animation: Node = $HomepageAnimation

const ANIMATION: String = "starter animation"
const MAX_FRAME: int = 3
const LEVEL_SELECTOR_SCENE: String = "res://scenes/level_selector.tscn"


# Start homepage animation and load gamme prograss
func _ready() -> void:
	homepage_animation.play(ANIMATION)
	GameData.load_data()


# Called every frame
func _process(delta: float) -> void:
	# Show buttons when the 'starting' animation is finished
	if homepage_animation.frame == MAX_FRAME:
		buttons_show()
	
	# Music toggle is on or off base on whether the background music is on or off
	if GameData.audio:
		music_switch.button_pressed = true
	else:
		music_switch.button_pressed = false


# Change scene to level selector after the 'PLAY' button is pressed
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_SELECTOR_SCENE)


# End the game when the 'Exit' button is pressed
func _on_exit_button_pressed() -> void:
	get_tree().free()


# Show all buttons
func buttons_show():
	music_switch.show()
	play_button.show()
	exit_button.show()


# Turn background music on or off
func _on_music_switch_toggled(toggled_on: bool) -> void:
	if toggled_on:
		GameData.audio = true
	else:
		GameData.audio = false
	
	GameData.save_data()
