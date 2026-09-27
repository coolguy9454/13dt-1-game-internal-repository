extends Area2D

# Variables and constants
@onready var spikes_warning_text: Node = $SpikesWarningText
@onready var player_1: Node = $/root/Levels/Player1
@onready var player_2: Node = $/root/Levels/Player2

var player_num: int = 0

const ZERO_PLAYER: int = 0
const PLAYER_COUNT: int = 1


# Display text when there are players near
func _process(delta: float) -> void:
	if player_num != ZERO_PLAYER:
		spikes_warning_text.show()
	else:
		spikes_warning_text.hide()
		

# Detect how many players are in range
func _on_body_entered(body: CharacterBody2D) -> void:
	player_num += PLAYER_COUNT
	

# Detect how many players have left the area
func _on_body_exited(body: CharacterBody2D) -> void:
	player_num -= PLAYER_COUNT
