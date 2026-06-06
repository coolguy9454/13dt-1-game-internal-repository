extends Area2D

@onready var spikes_warning_text: Node = $SpikesWarningText
@onready var player_1: Node = $/root/Level_1/Player_1
@onready var player_2: Node = $/root/Level_1/Player_2

var player_num: int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_num != 0:
		spikes_warning_text.show()
	else:
		spikes_warning_text.hide()
		

func _on_body_entered(body: Node2D) -> void:
	
	if body == player_1 or player_2:
		player_num += 1
	

func _on_body_exited(body: Node2D) -> void:
	if body == player_1 or player_2:
		player_num -= 1
