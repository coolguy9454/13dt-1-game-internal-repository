extends CharacterBody2D

# Variables and constants
@onready var player_animation : Node = $PlayerAnimation

const SPEED = 500.0
const JUMP_HEIGHT = -800.0
const JUMP_VELOCITY = 3
const JUMP_ANIMATION: String = "jump"
const WALK_ANIMATION: String = "walk"
const IDLE_ANIMATION: String = "idle"
const JUMP_ACTION: String = "ui_up"
const LEFT_MOVEMENT: String = "ui_left"
const RIGHT_MOVEMENT: String = "ui_right"
const ZERO_X_VELOCITY: float = 0.0
const ZERO_Y_VELOCITY: float = 0.0


func _physics_process(delta: float) -> void:
	# Gravity act on player
	if not is_on_floor():
		velocity += get_gravity() * delta * JUMP_VELOCITY
		player_animation.play(JUMP_ANIMATION)
	
	# Check can player 1 jump or not
	# Unable to jump can be caused by being thrown into the air, picked up by player 2
	if GameData.p1_can_jump:
		# Handle jump
		if Input.is_action_pressed(JUMP_ACTION) and is_on_floor():
			velocity.y = JUMP_HEIGHT
			
	move_and_slide()
	
	# Check whether player 1 can move or not
	# Unable to move can be caused by being thrown into the air, picked up by or picked up player 2 
	if GameData.p1_can_move:
		# Get the input direction and handle the movements
		var direction: = Input.get_axis(LEFT_MOVEMENT, RIGHT_MOVEMENT)
		if direction:
			velocity.x = direction * SPEED
			# Play walk animation when on floor
			if is_on_floor():
				player_animation.play(WALK_ANIMATION)
			
			# Sprite face the direction they are walking towards
			if velocity.x < ZERO_X_VELOCITY:
				player_animation.flip_h = true
			elif velocity.x > ZERO_X_VELOCITY:
				player_animation.flip_h = false
				
		else:
			# No velocity on players
			velocity.x = move_toward(velocity.x, ZERO_Y_VELOCITY, SPEED)
			# Play idle animation when not moving
			if is_on_floor():
				player_animation.play(IDLE_ANIMATION)
	
	else:
		# Play jump animation when being picked up
		player_animation.play(JUMP_ANIMATION)
	
