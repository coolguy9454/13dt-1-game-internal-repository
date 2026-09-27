extends Area2D

# Variables and constants
@onready var player_1: Node = $/root/Levels/Player1
@onready var player_2: Node = $/root/Levels/Player2
@onready var level_1: Node = $/root/Levels
@onready var level_completed_menu: Node = $/root/Levels/CanvasLayer/LevelCompletedMenu

var player_num: int = 0

const MIN_PLAYERS: int = 2
const FIRST_LEVEL: int = 1
const SECOND_LEVEL: int = 2
const PL_DETECTED_QUANTITY: int = 1


# Called every frame
func _process(delta: float) -> void:
	# Check is both players in the 'finish' door
	if player_num == MIN_PLAYERS:
		# Pause game
		get_tree().paused = !get_tree().paused
		# Show performance result and prepare next level
		if GameData.lv_count == FIRST_LEVEL:
			GameData.level_2_unlocked = true
			level_completed_menu.show_results()
			GameData.save_data()
		elif GameData.lv_count == SECOND_LEVEL:
			level_completed_menu.show_results()
			GameData.save_data()


# Detect how many players enetered the 'finish' door
func _on_body_entered(body: Node2D) -> void:
	if body == player_1 or player_2:
		player_num += PL_DETECTED_QUANTITY


# Detect how many players exited the 'finish' door
func _on_body_exited(body: Node2D) -> void:
	if body == player_1 or player_2:
		player_num -= PL_DETECTED_QUANTITY
