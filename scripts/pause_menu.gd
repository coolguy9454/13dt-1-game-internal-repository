extends Control

# Variables and constants
@onready var pause_screen: Node = $PauseScreen
@onready var level: Node = $/root/Levels
@onready var background_music: Node = $/root/Levels/CanvasLayer/BackgroundMusic
@onready var music_button: Node = $PauseScreen/MusicButton
@onready var pause_symbol: Node = $PauseControl/PauseButton/PauseSymbol1
@onready var resume_symbol: Node = $PauseControl/PauseButton/ResumeSymbol

var paused: bool = false

const GAME_MENU_SCENE: String = "res://scenes/game_menu.tscn"
const LV_SELECTOR_SCENE: String = "res://scenes/level_selector.tscn"


# Hide pause screen
func _ready() -> void:
	pause_screen.hide()


# Change scene to homepage when the button pressed
func _on_to_homepage_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	get_tree().change_scene_to_file(GAME_MENU_SCENE)


# Change scene to level selector when the button pressed
func _on_to_level_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	get_tree().change_scene_to_file(LV_SELECTOR_SCENE)


# Restart the game when button pressed
func _on_restart_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	get_tree().reload_current_scene()
	

# Turn on and off background music base on the the toggle
func _on_music_button_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		# background music off
		GameData.audio = false
		background_music.playing = false
	else:
		# Background music on
		background_music.playing = true
		GameData.audio = true
	
	# Save setting changes
	GameData.save_data()
	

# Pause or resume the game when pause button pressed
func _on_pause_button_pressed() -> void:
	get_tree().paused = !get_tree().paused
	
	if not paused:
		# Show pause screen options
		paused = true
		pause_screen.show()
		# change pause button's symbol to resume symbol
		pause_symbol.hide()
		resume_symbol.show()
	elif paused:
		# Hide pause screen options
		paused = false
		pause_screen.hide()
		# change pause button's symbol to pause symbol
		pause_symbol.show()
		resume_symbol.hide()
		
	# Show the background music setting in sync with the game menu setting
	if GameData.audio:
		music_button.button_pressed = true
	else:
		music_button.button_pressed = false
		
