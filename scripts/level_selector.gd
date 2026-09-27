extends Control

# Variables and constants
@onready var level_2_button: Node = $Level2Button
@onready var lv1_stars: Node = $L1Stars
@onready var lv2_stars: Node = $L2Stars
@onready var levels: Node = $/root/Levels

const LV_TWO_SYMBOL: String = "2"
const ONE_STAR: int = 1
const TWO_STAR: int = 2
const THREE_STAR: int = 3
const ZERO_STAR_SYMBOL: String = ""
const ONE_STAR_SYMBOL: String = "⭐"
const TWO_STAR_SYMBOL: String = "⭐⭐"
const THREE_STAR_SYMBOL: String = "⭐⭐⭐"
const LEVEL_SCENE: String = "res://scenes/levels.tscn"
const LV_1: int = 1
const LV_2: int = 2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Only unlock level 2 when users completed level 1
	level_2_button.disabled = true
	
	if GameData.level_2_unlocked:
		level_2_button.text = LV_TWO_SYMBOL
		level_2_button.disabled = false
	
	# Display the max stars that users achieved for level 1
	if GameData.most_stars_l1 == ONE_STAR:
		lv1_stars.text = ONE_STAR_SYMBOL
	elif GameData.most_stars_l1 == TWO_STAR:
		lv1_stars.text = TWO_STAR_SYMBOL
	elif GameData.most_stars_l1 == THREE_STAR:
		lv1_stars.text = THREE_STAR_SYMBOL
	else:
		lv1_stars.text = ZERO_STAR_SYMBOL
	
	if GameData.most_stars_l2 == ONE_STAR:
		lv2_stars.text = ONE_STAR_SYMBOL
	elif GameData.most_stars_l2 == TWO_STAR:
		lv2_stars.text = TWO_STAR_SYMBOL
	elif GameData.most_stars_l2 == THREE_STAR:
		lv2_stars.text = THREE_STAR_SYMBOL
	else:
		lv2_stars.text = ZERO_STAR_SYMBOL
	

# Change to level scene and spawn players in level 1
func _on_level_1_button_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_SCENE)
	GameData.lv_count = LV_1


# Change to level scene and spawn players in level 2
func _on_level_2_button_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_SCENE)
	GameData.lv_count = LV_2
