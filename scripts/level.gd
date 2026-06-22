extends Node2D

@onready var player_1: Node = $Player_1
@onready var player_2: Node = $Player_2
@onready var respawn_area: Node = $RespawnArea
@onready var respawn_timer: Node = $RespawnArea/Timer
@onready var l1_timer_display: Node = $CanvasLayer/L1TimerDisplay
@onready var death_count: Node = $CanvasLayer/DeathCount


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func respawn_players():
	player_1.global_position = respawn_area.global_position
	respawn_timer.start()
	l1_timer_display.reset_level_timer()
	death_count.count_death()
	

func _on_timer_timeout() -> void:
	player_2.global_position = respawn_area.global_position


func _on_area_2d_body_entered(body: Node2D) -> void:
	respawn_players()
