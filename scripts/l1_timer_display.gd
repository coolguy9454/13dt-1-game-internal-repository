extends Label

@onready var level_1: Node = $/root/Levels

var level_timer: float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	level_timer += delta
	
	text = str(level_timer).pad_decimals(2)
	

func reset():
	level_timer = 0
	
