extends CharacterBody2D


const SPEED = 500.0
const JUMP_HEIGHT = -800.0
const JUMP_VELOCITY = 3

@onready var level = $/root/Level1


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * JUMP_VELOCITY
		
	if GameData.p2_can_jump:
		
		# Handle jump.
		if Input.is_action_pressed("jump") and is_on_floor():
			velocity.y = JUMP_HEIGHT
			
	move_and_slide()
		
	if GameData.p2_can_move:
		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("left", "right")
		
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
	
