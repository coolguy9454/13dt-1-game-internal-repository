extends Control

# Variables and constants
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
@onready var next_button: Node = $NextButton

var star_count: int = 1

const TIME_REQUIREMENT_1: float = 10.00
const TIME_REQUIREMENT_2: float = 60.00
const DEATH_REQUIREMENT: int = 0
const LV_1: int = 1
const LV_2: int = 2
const ADD_LV: int = 1
const ADD_STAR: int = 1
const ZERO_STAR: int = 0
const ONE_STAR: int = 1
const TWO_STAR: int = 2
const THREE_STAR: int = 3
const COMPLETED_MESSAGE_1: String = "Complete level within 10s: ✅"
const INCOMPLETED_MESSAGE_1: String = "Complete level within 10s: ❌"
const COMPLETED_MESSAGE_2: String = "Complete with no death: ✅"
const INCOMPLETED_MESSAGE_2: String = "Complete with no death: ❌"
const COMPLETED_MESSAGE_3: String = "Complete level within 60s: ✅"
const INCOMPLETED_MESSAGE_3: String = "Complete level within 60s: ❌"
const COMPLETED_MESSAGE_4: String = "Complete with no death: ✅"
const INCOMPLETED_MESSAGE_4: String = "Complete with no death: ❌"
const LV_SELECTOR_SCENE: String = "res://scenes/level_selector.tscn"


# Hide stars from displaying
func _ready() -> void:
	left_star.hide()
	middle_star.hide()
	right_star.hide()


# Show results of players' performance
func show_results():
	show()
	final_time.text = timer_display.text
	final_death_count.text = death_count.text
	
	# Calculate amount of stars gained in level 1 if played
	if GameData.lv_count == LV_1:
		# Able to go to level 2
		next_button.show()
		# Check did players meet time requirement
		if float(final_time.text) <= TIME_REQUIREMENT_1:
			star_require_2.text = COMPLETED_MESSAGE_1
			star_count += ADD_STAR
		else:
			star_require_2.text = INCOMPLETED_MESSAGE_1
		
		# Check did players meet zero death requirement
		if int(final_death_count.text) == DEATH_REQUIREMENT:
			star_require_3.text = COMPLETED_MESSAGE_2
			star_count += ADD_STAR
		else:
			star_require_3.text = INCOMPLETED_MESSAGE_2
	
	# Calculate amount of stars gained in level 2 if played
	elif GameData.lv_count == LV_2:
		# Hide the 'next' option as there are no further levels after level 2
		next_button.hide()
		# Check did players meet time requirement
		if float(final_time.text) <= TIME_REQUIREMENT_2:
			star_require_2.text = COMPLETED_MESSAGE_3
			star_count += ADD_STAR
		else:
			star_require_2.text = INCOMPLETED_MESSAGE_3
			
		# Check did players meet zero death requirement
		if int(final_death_count.text) == DEATH_REQUIREMENT:
			star_require_3.text = COMPLETED_MESSAGE_4
			star_count += ADD_STAR
		else:
			star_require_3.text = INCOMPLETED_MESSAGE_4
		
	# Display the amount of stars based on how many requirements were met
	if star_count >= ONE_STAR:
		left_star.show()
		if GameData.lv_count == LV_1:
			if GameData.most_stars_l1 == ZERO_STAR:
				GameData.most_stars_l1 = ONE_STAR
			
			if star_count >= TWO_STAR:
				middle_star.show()
				if GameData.most_stars_l1 < TWO_STAR:
					GameData.most_stars_l1 = TWO_STAR
				
				if star_count == THREE_STAR:
					right_star.show()
					if GameData.most_stars_l1 < THREE_STAR:
						GameData.most_stars_l1 = THREE_STAR
		
		elif GameData.lv_count == LV_2:
			if GameData.most_stars_l2 == ZERO_STAR:
				GameData.most_stars_l2 = ONE_STAR
			
			if star_count >= TWO_STAR:
				middle_star.show()
				if GameData.most_stars_l2 < TWO_STAR:
					GameData.most_stars_l2 = TWO_STAR
				
				if star_count == THREE_STAR:
					right_star.show()
					if GameData.most_stars_l2 < THREE_STAR:
						GameData.most_stars_l2 = THREE_STAR
			

# Hide menu and teleport players to level 2
func _on_next_button_pressed() -> void:
	GameData.lv_count += ADD_LV
	get_tree().paused = false
	hide()
	get_tree().reload_current_scene()
	

# Hide menu and restart level
func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	

# Exit to level selector
func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(LV_SELECTOR_SCENE)
	
