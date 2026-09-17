extends Area2D

@onready var player_1: Node = $/root/Level/Player1
@onready var player_2: Node = $/root/Level/Player2
@onready var button_animation: Node = $ButtonAnimation

@export var bridge: Node

var player_num: int = 0
var button_pressed: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_num != 0:
		button_animation.play("pressed")
		bridge.show()
		bridge.set_collision_layer(1)
	else:
		button_animation.play("not pressed")
		bridge.hide()
		bridge.set_collision_layer(2)
	

func _on_body_entered(body: CharacterBody2D) -> void:
	player_num += 1


func _on_body_exited(body: CharacterBody2D) -> void:
	player_num -= 1
