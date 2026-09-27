extends Label

# Variables and constants
@onready var level_1: Node = $/root/Levels

var level_timer: float = 0.0

const DEC_POINTS: int = 2
const INITIAL_TIME: int = 0


# Called every frame
func _process(delta: float) -> void:
	# Timer
	level_timer += delta
	text = str(level_timer).pad_decimals(DEC_POINTS)
	

# Reset timer 
func reset():
	level_timer = INITIAL_TIME
	
