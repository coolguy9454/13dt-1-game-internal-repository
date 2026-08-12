extends Area2D

@onready var throw_instruc: Node = $ThrowInstruc
@onready var player_1: Node = $/root/Level/Player1
@onready var player_2: Node = $/root/Levels/Player2

var player_num: int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_num != 0:
		throw_instruc.show()
	else: 
		throw_instruc.hide()


func _on_body_entered(body: CharacterBody2D) -> void:
	player_num += 1


func _on_body_exited(body: CharacterBody2D) -> void:
	player_num -= 1
