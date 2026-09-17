extends Control

@onready var level: Node = $/root/Levels
@onready var final_time: Node = $FinalTime
@onready var timer_display: Node = $/root/Levels/CanvasLayer/TimerDisplay
@onready var death_count: Node = $/root/Levels/CanvasLayer/DeathCount
@onready var final_death_count: Node = $FinalDeathCount
@onready var star_require_1: Node = $RequirementsBackground/StarRequirement1
@onready var star_require_2: Node = $RequirementsBackground/StarRequirement2
@onready var star_require_3: Node = $RequirementsBackground/StarRequirement3
@onready var left_star: Node = $LeftBrightStar
@onready var middle_star: Node = $MiddleBrightStar
@onready var right_star: Node = $RightBrightStar
@onready var player_1: Node = $/root/Levels/Player1
@onready var player_2: Node = $/root/Levels/Player2
@onready var l2_entry: Node = $/root/Levels/L2Entry
@onready var camera: Node = $/root/Levels/Camera2D

var star_count: int = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	left_star.hide()
	middle_star.hide()
	right_star.hide()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func show_results():
	show()
	final_time.text = timer_display.text
	final_death_count.text = death_count.text
	
	if GameData.lv_count == 1:
		if float(final_time.text) <= 10.00:
			star_require_2.text = "Complete level within 10s: ✅"
			star_count += 1
		else:
			star_require_2.text = "Complete level within 10s: ❌"
			
		if int(final_death_count.text) == 0:
			star_require_3.text = "Complete with no death: ✅"
			star_count += 1
		else:
			star_require_3.text = "Complete with no death: ❌"
			
	elif GameData.lv_count == 2:
		if float(final_time.text) <= 60.00:
			star_require_2.text = "Complete level within 60s: ✅"
			star_count += 1
		else:
			star_require_2.text = "Complete level within 60s: ❌"
		if int(final_death_count.text) == 0:
			star_require_3.text = "Complete with no death: ✅"
			star_count += 1
		else:
			star_require_3.text = "Complete with no death: ❌"
		
	if star_count >= 1:
		left_star.show()
		if GameData.best_stars_count == 0:
			GameData.best_stars_count = 1
		
		if star_count >= 2:
			middle_star.show()
			if GameData.best_stars_count < 2:
				GameData.best_stars_count = 2
			
			if star_count == 3:
				right_star.show()
				if GameData.best_stars_count < 3:
					GameData.best_stars_count = 3


func _on_next_button_pressed() -> void:
	GameData.lv_count += 1
	get_tree().paused = false
	hide()
	get_tree().reload_current_scene()
	

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	


func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/level_selector.tscn")
	
