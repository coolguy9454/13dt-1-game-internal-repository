extends Area2D

@onready var player_1: Node = $/root/Levels/Player1
@onready var player_2: Node = $/root/Levels/Player2
@onready var level_1: Node = $/root/Levels
@onready var level_completed_menu: Node = $/root/Levels/CanvasLayer/LevelCompletedMenu

var player_num: int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_num == 2:
		get_tree().paused = !get_tree().paused
		if GameData.lv_count == 1:
			GameData.level_2_unlocked = true
			level_completed_menu.show_results()
		elif GameData.lv_count == 2:
			level_completed_menu.show_results()


func _on_body_entered(body: Node2D) -> void:
	if body == player_1 or player_2:
		player_num += 1


func _on_body_exited(body: Node2D) -> void:
	if body == player_1 or player_2:
		player_num -= 1
