extends Area2D

# Variables and constants
@onready var player_1: Node = $/root/Level/Player1
@onready var player_2: Node = $/root/Levels/Player2
@onready var button_instruc: Node = $ButtonInstruc

var player_num: int = 0

const ZERO_PLAYER: int = 0
const PLAYER_COUNT: int = 1


# Display text when there are players near
func _process(delta: float) -> void:
	if player_num != ZERO_PLAYER:
		button_instruc.show()
	else: 
		button_instruc.hide()


# Detect how many players are in range
func _on_body_entered(body: CharacterBody2D) -> void:
	player_num += PLAYER_COUNT


# Detect how many players have left the area
func _on_body_exited(body: CharacterBody2D) -> void:
	player_num -= PLAYER_COUNT
