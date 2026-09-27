extends Node

# Variables
var level_2_unlocked: bool = false
var most_stars_l1: int = 0
var most_stars_l2: int = 0
var p1_can_move: bool = true
var p2_can_move: bool = true
var p1_can_jump: bool = true
var p2_can_jump: bool = true
var lv_count: int = 1
var audio: bool = true
var save_path: String = "user://game_save.dat"


# Save game prograss to local file
func save_data():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(level_2_unlocked)
	file.store_var(most_stars_l1)
	file.store_var(most_stars_l2)
	file.store_var(lv_count)
	file.store_var(audio)
	file.close()
	

# Load game prograss from local file
func load_data():
	# Check if file exist
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		level_2_unlocked = file.get_var()
		most_stars_l1 = file.get_var()
		most_stars_l2 = file.get_var()
		lv_count = file.get_var()
		audio = file.get_var()
		file.close()
