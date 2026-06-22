extends Control

@onready var level_2_button: Node = $Level2Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_2_button.disabled = true
	
	var property = GameData.get_property_list()
	
	for p in property:
		if p.name == "level_2_unlocked":
			if GameData.level_2_unlocked:
				level_2_button.text = "2"
				level_2_button.disabled = false
				

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")
