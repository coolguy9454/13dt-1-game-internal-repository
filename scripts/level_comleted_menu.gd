extends Control

@onready var level_1: Node = $/root/Level1
@onready var final_time: Node = $FinalTime
@onready var lv1_timer_display: Node = $/root/Level1/CanvasLayer/L1TimerDisplay
@onready var death_count: Node = $/root/Level1/CanvasLayer/DeathCount
@onready var final_death_count: Node = $FinalDeathCount
@onready var star_require_1: Node = $RequirementsBackground/StarRequirement1
@onready var star_require_2: Node = $RequirementsBackground/StarRequirement2
@onready var star_require_3: Node = $RequirementsBackground/StarRequirement3
@onready var left_star: Node = $LeftBrightStar
@onready var middle_star: Node = $MiddleBrightStar
@onready var right_star: Node = $RightBrightStar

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
	final_time.text = lv1_timer_display.text
	final_death_count.text = death_count.text
	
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
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")
	

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	level_1.get_tree().reload_current_scene()
	
	star_count = 0
	left_star.hide()
	middle_star.hide()
	right_star.hide()


func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/level_selector.tscn")
	
