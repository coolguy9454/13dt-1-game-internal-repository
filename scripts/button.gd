extends Area2D

# Variables and constants
@onready var player_1: Node = $/root/Level/Player1
@onready var player_2: Node = $/root/Level/Player2
@onready var button_animation: Node = $ButtonAnimation

@export var bridge: Node

var player_num: int = 0
var button_pressed: bool = false

const NO_PLAYER: int = 0
const COLLISION_LAYER_2: int = 2
const COLLISION_LAYER_1: int = 1
const PLAYER_COUNT: int = 1
const button_ani_pressed: String = "pressed"
const button_ani_released: String = "not pressed"


# Called every frame
func _process(delta: float) -> void:
	# Check if button is being pressed
	if player_num != NO_PLAYER:
		# Activate bridge and animation
		button_animation.play(button_ani_pressed)
		bridge.show()
		bridge.set_collision_layer(COLLISION_LAYER_1)
	else:
		# Deactivate bridge and animation
		button_animation.play(button_ani_released)
		bridge.hide()
		bridge.set_collision_layer(COLLISION_LAYER_2)
	

# If player in area, add player count
func _on_body_entered(body: CharacterBody2D) -> void:
	player_num += PLAYER_COUNT


# If player exit area, minus player count
func _on_body_exited(body: CharacterBody2D) -> void:
	player_num -= PLAYER_COUNT
