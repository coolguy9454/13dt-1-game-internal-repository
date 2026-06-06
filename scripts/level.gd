extends Node2D

@onready var player_1: Node = $Player_1
@onready var player_2: Node = $Player_2
@onready var respawn_area: Node = $RespawnArea
@onready var timer: Node = $RespawnArea/Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func respawn_players():
	player_1.global_position = respawn_area.global_position
	timer.start()
	

func _on_timer_timeout() -> void:
	player_2.global_position = respawn_area.global_position


func _on_area_2d_body_entered(body: Node2D) -> void:
	respawn_players()
