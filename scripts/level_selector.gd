extends Control

@onready var level_2_button: Node = $Level2Button
@onready var lv1_stars: Node = $L1Stars
@onready var levels: Node = $/root/Levels



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_2_button.disabled = true
	
	if GameData.level_2_unlocked:
		level_2_button.text = "2"
		level_2_button.disabled = false
	
	if GameData.best_stars_count == 1:
		lv1_stars.text = "⭐"
	elif GameData.best_stars_count == 2:
		lv1_stars.text = "⭐⭐"
	elif GameData.best_stars_count == 3:
		lv1_stars.text = "⭐⭐⭐"
	else:
		lv1_stars.text = ""
				

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels.tscn")
	GameData.lv_count = 1
	

func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels.tscn")
	GameData.lv_count = 2
