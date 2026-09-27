extends Node2D

# Variables and constants
@onready var player_1: Node = $Player1
@onready var player_2: Node = $Player2
@onready var l1_entry: Node = $L1Entry
@onready var l2_entry: Node = $L2Entry
@onready var respawn_timer: Node = $L1Entry/Timer
@onready var death_count: Node = $CanvasLayer/DeathCount
@onready var trajectory_line_1: Node = $Player1/TrajectoryLine1
@onready var trajectory_line_2: Node = $Player2/TrajectoryLine2
@onready var background_music: Node = $CanvasLayer/BackgroundMusic

var pl_in_range: bool = false
var p1_pick_p2: bool = false
var p2_pick_p1: bool = false
var throw_power: float = 0.0
var min_throw_power: float = 0.0
var max_throw_power: float = 1000.0
var charge_throw_power: float = 1000.0
var aim_angle: float = deg_to_rad(45.0)
var min_angle: float = deg_to_rad(45.0)
var max_angle: float = deg_to_rad(90.0)
var throw_cool_down: float = 0.0

const P1_PICKED_PLAYER: String = "p1_pick_up"
const P2_PICKED_PLAYER: String = "p2_pick_up"
const MAX_THROW_COOLDOWN: float = 0.6
const MIN_THROW_COOLDOWN: float = 0.0
const PL_COOLDOWN: float = 0.5
const PL_OFFSET: float = 80.0
const NO_VELOCITY: float = 0.0
const COLLISION_LAYER_1: int = 1
const COLLISION_LAYER_2: int = 2
const TL_Y_OFFSET: float = -60.0
const TL_X_OFFSET: float = 0.0
const P1_INCREASE_THROW: String = "ui_right"
const P1_DECREASE_THROW: String = "ui_left"
const P2_INCREASE_THROW: String = "right"
const P2_DECREASE_THROW: String = "left"
const AIM_OFFSET: float = 1.5
const P1_THROW_ACTION: String = "p1_throw"
const P2_THROW_ACTION: String = "p2_throw"
const MIN_THROW_POWER: float = 0.0
const LV_1: int = 1
const LV_2: int = 2
const GRAVITY_SETTING: String = "physics/2d/default_gravity"
const TL_LENGTH: int = 30
const TP_MULTIPLIER: float = 1.8


# Called when the node enters the scene tree for the first time
func _ready() -> void:
	# Always respawn player to the orginal spot when starting the gameplay
	respawn_players()
	
	# Play background music when enabled
	if GameData.audio:
		background_music.play()


# Called every frame
# Throwing mechanic
func _process(delta: float) -> void:
	# Throwing mechanic basic setting
	throw_cool_down += delta
	aim_angle = clamp(aim_angle, min_angle, max_angle)
	
	# Multiple checks performed when player 1 try to pick up player 2
	if Input.is_action_just_pressed(P1_PICKED_PLAYER):
		# Check for cooldown
		if throw_cool_down >= MAX_THROW_COOLDOWN:
			# Check is anyone being picked up
			if not p1_pick_p2 and not p2_pick_p1:
				# Check are both players in range
				if pl_in_range:
					# Player 1 is now picking up player 2
					p1_pick_p2 = true
					# Set up for when player 1 is picking player 2 up
					player_2.set_collision_layer(COLLISION_LAYER_2)
					player_2.global_position.x = player_1.global_position.x
					player_2.global_position.y = player_1.global_position.y - PL_OFFSET
					# Make sure both players cannot move
					GameData.p1_can_move = false
					GameData.p2_can_move = false
					GameData.p2_can_jump = false
					player_1.velocity.x = NO_VELOCITY
					player_2.velocity.x = NO_VELOCITY
				
	# Multiple checks performed when player 2 try to pick up player 1
	if Input.is_action_just_pressed(P2_PICKED_PLAYER):
		# Check for cooldown
		if throw_cool_down >= MAX_THROW_COOLDOWN:
			# Check is anyone being picked up
			if not p2_pick_p1 and not p1_pick_p2:
				# Check are both players in range
				if pl_in_range:
					# Player 2 is now picking up player 1
					p2_pick_p1 = true
					# Set up for when player 2 is picking player 1 up
					player_1.set_collision_layer(COLLISION_LAYER_2)
					player_1.global_position.x = player_2.global_position.x
					player_1.global_position.y = player_2.global_position.y - PL_OFFSET
					# Make sure both players cannot move
					GameData.p1_can_move = false
					GameData.p2_can_move = false
					GameData.p1_can_jump = false
					player_1.velocity.x = NO_VELOCITY
					player_2.velocity.x = NO_VELOCITY
	
	# Perform throwing mechanic when player 1 is picking up player 2
	if p1_pick_p2:
		# Set the starting point of trajectory line to player 1
		var p1_trajectory_line: Vector2 = global_position + Vector2(TL_X_OFFSET, TL_Y_OFFSET)
		
		# Increase throw power and aim distance drawn by the trajectory line when received input
		if Input.is_action_pressed(P1_INCREASE_THROW):
			throw_power = min(throw_power + charge_throw_power * delta, max_throw_power)
			aim_angle = max(aim_angle - AIM_OFFSET * delta, min_angle)
			draw_trajectory(p1_trajectory_line, aim_dir() * throw_power)
		
		# Decrease throw power and aim distance drawn by the trajectory line when received input
		if Input.is_action_pressed(P1_DECREASE_THROW):
			throw_power = max(min_throw_power, throw_power - charge_throw_power * delta)
			aim_angle = min(aim_angle + AIM_OFFSET * delta, max_angle)
			draw_trajectory(p1_trajectory_line, aim_dir() * throw_power)
		
		# Perform throw action when received input and reset back to orginal state
		if Input.is_action_just_pressed(P1_THROW_ACTION):
			throw_cool_down = MIN_THROW_COOLDOWN
			p1_pick_p2 = false
			throw_player()
			trajectory_line_1.clear_points()
			throw_power = MIN_THROW_POWER
			player_2.set_collision_layer(COLLISION_LAYER_1)
			GameData.p1_can_move = true
	
	# Perform throwing mechanic when player 2 is picking up player 1
	if p2_pick_p1:
		# Set the starting point of trajectory line to player 2
		var p2_trajectory_line: Vector2 = global_position + Vector2(TL_X_OFFSET, TL_Y_OFFSET)
		
		# Increase throw power and aim distance drawn by the trajectory line when received input
		if Input.is_action_pressed(P2_INCREASE_THROW):
			throw_power = min(throw_power + charge_throw_power * delta, max_throw_power)
			aim_angle = max(aim_angle - AIM_OFFSET * delta, min_angle)
			draw_trajectory(p2_trajectory_line, aim_dir() * throw_power)
		
		# Decrease throw power and aim distance drawn by the trajectory line when received input
		if Input.is_action_pressed(P2_DECREASE_THROW):
			throw_power = max(min_throw_power, throw_power - charge_throw_power * delta)
			aim_angle = min(aim_angle + AIM_OFFSET * delta, max_angle)
			draw_trajectory(p2_trajectory_line, aim_dir() * throw_power)
		
		# Perform throw action when received input and reset back to orginal state
		if Input.is_action_just_pressed(P2_THROW_ACTION):
			throw_cool_down = MIN_THROW_COOLDOWN
			p2_pick_p1 = false
			throw_player()
			trajectory_line_2.clear_points()
			throw_power = MIN_THROW_POWER
			player_1.set_collision_layer(COLLISION_LAYER_1)
			GameData.p2_can_move = true
	
	# Enable Player 2 movement after landing from a throw
	if player_2.is_on_floor():
		if not p1_pick_p2 and not p2_pick_p1:
			if throw_cool_down >= PL_COOLDOWN:
				GameData.p2_can_jump = true
				GameData.p2_can_move = true
		
	# Enable Player 1 movement after landing from a throw
	if player_1.is_on_floor():
		if not p1_pick_p2 and not p2_pick_p1:
			if throw_cool_down >= PL_COOLDOWN:
				GameData.p1_can_jump = true
				GameData.p1_can_move = true
	

# Respawn players
func respawn_players():
	# Respawn players in level 1 if they are playing in level 1
	if GameData.lv_count == LV_1:
		player_1.global_position = l1_entry.global_position
		# Give time different between both players spawning time
		respawn_timer.start()
		# Add to death count
		death_count.count_death()
	# Respawn players in level 2 if they are playing in level 2
	elif GameData.lv_count == LV_2:
		player_1.global_position = l2_entry.global_position
		# Give time different between both players spawning time
		respawn_timer.start()
		# Add to death count
		death_count.count_death()
	
	
# Prevent both players spawning into each other by having player 2 spawn in after player 1
func _on_timer_timeout() -> void:
	if GameData.lv_count == LV_1:
		player_2.global_position = l1_entry.global_position
	elif GameData.lv_count == LV_2:
		player_2.global_position = l2_entry.global_position


# Detect when players are in range and eligiable to pick up each other
func _on_in_range_dect_body_entered(body: CharacterBody2D) -> void:
	pl_in_range = true


# Detect when players are not in range and uneligiable to pick up each other
func _on_in_range_dect_body_exited(body: CharacterBody2D) -> void:
	pl_in_range = false
	

# Draw trajectory path for the throwing player mechanic
func draw_trajectory(start_pos: Vector2, velocity: Vector2):
	var gravity: float = ProjectSettings.get_setting(GRAVITY_SETTING)
	var points: Array[Vector2] = []
	var tile: float = 0.0
	
	const TL_SECTION_LENGTH: float = 0.05
	const TL_MULTIPLIER: float = 0.5
	
	# Calculate the tracjectory path
	for i in range(TL_LENGTH):
		var position: = start_pos + velocity * tile + Vector2(0, gravity) * tile * tile * TL_MULTIPLIER
		points.append(position)
		tile += TL_SECTION_LENGTH
		
		# Tracjectory line is drawn from the player who is throwing the other player
		if p1_pick_p2:
			trajectory_line_1.points = points
		elif p2_pick_p1:
			trajectory_line_2.points = points
	

# Perform throw action
func throw_player():
	if GameData.p1_can_jump:
		player_2.velocity = aim_dir() * throw_power * TP_MULTIPLIER
	elif GameData.p2_can_jump:
		player_1.velocity = aim_dir() * throw_power * TP_MULTIPLIER
	

# Determines aim angle
func aim_dir() -> Vector2:
	return Vector2(cos(aim_angle), -sin(aim_angle))


# Respawn players when died by lv2 void
func _on_l_2_void_body_entered(body: Node2D) -> void:
	respawn_players()
	

# Respawn players when died by lv1 void
func _on_l_1_void_body_entered(body: Node2D) -> void:
	respawn_players()
