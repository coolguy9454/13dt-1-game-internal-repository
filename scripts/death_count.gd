extends Label

var death_count: int = 0
var timer: float = 0.5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not timer <= 0:
		timer -= delta
	else:
		timer = 0
		text = str("💀: ", int(death_count))


func count_death():
	print("run")
	death_count += 1
