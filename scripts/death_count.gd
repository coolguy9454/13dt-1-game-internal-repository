extends Label

# Variables and constants
var death_count: int = 0
var timer: float = 0.5

const MIN_TIME: float = 0.0
const DEATH_QUANTITY: int = 1


# Called every frame
func _process(delta: float) -> void:
	timer -= delta
	# Always display death count on screen
	text = str("💀: ", int(death_count))


# Add death count
func count_death():
	# Aviod adding uncounted death when starting the game
	if timer <= MIN_TIME:
		death_count += DEATH_QUANTITY
