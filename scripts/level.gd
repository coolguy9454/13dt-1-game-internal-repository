extends Node2D

@onready var player_1: Node = $Player1
@onready var player_2: Node = $Player2
@onready var l1_entry: Node = $L1Entry
@onready var l2_entry: Node = $L2Entry
@onready var respawn_timer: Node = $L1Entry/Timer
@onready var death_count: Node = $CanvasLayer/DeathCount
@onready var trajectory_line_1: Node = $Player1/TrajectoryLine1
@onready var trajectory_line_2: Node = $Player2/TrajectoryLine2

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


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	respawn_players()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	throw_cool_down += delta
	
	aim_angle = clamp(aim_angle, min_angle, max_angle)
	
	if Input.is_action_just_pressed("p1_pick_up"):
		if throw_cool_down >= 0.6:
			if not p1_pick_p2 and not p2_pick_p1:
				if pl_in_range:
					p1_pick_p2 = true
					
					player_2.set_collision_layer(2)
					player_2.global_position.x = player_1.global_position.x
					player_2.global_position.y = player_1.global_position.y - 80
					
					GameData.p1_can_move = false
					GameData.p2_can_move = false
					GameData.p2_can_jump = false
					player_1.velocity.x = 0
					player_2.velocity.x = 0
				
				
	if Input.is_action_just_pressed("p2_pick_up"):
		if throw_cool_down >= 0.6:
			if not p2_pick_p1 and not p1_pick_p2:
				if pl_in_range:
					p2_pick_p1 = true
					
					player_1.set_collision_layer(2)
					player_1.global_position.x = player_2.global_position.x
					player_1.global_position.y = player_2.global_position.y - 80
					
					
					GameData.p1_can_move = false
					GameData.p2_can_move = false
					GameData.p1_can_jump = false
					player_1.velocity.x = 0
					player_2.velocity.x = 0
					
			
	
	if p1_pick_p2:
		player_2.velocity.x = 0
		var p1_trajectory_line: Vector2 = global_position + Vector2(0, -60)
		if Input.is_action_pressed("ui_right"):
			throw_power = min(throw_power + charge_throw_power * delta, max_throw_power)
			aim_angle = max(aim_angle - 1.5 * delta, min_angle)
			draw_trajectory(p1_trajectory_line, aim_dir() * throw_power)
		
		if Input.is_action_pressed("ui_left"):
			throw_power = max(min_throw_power, throw_power - charge_throw_power * delta)
			aim_angle = min(aim_angle + 1.5 * delta, max_angle)
			draw_trajectory(p1_trajectory_line, aim_dir() * throw_power)
		
		if Input.is_action_just_pressed("p1_throw"):
			throw_cool_down = 0.0
			p1_pick_p2 = false
			throw_player()
			trajectory_line_1.clear_points()
			throw_power = 0.0
			
			player_2.set_collision_layer(1)
			GameData.p1_can_move = true
	
	
	if p2_pick_p1:
		player_1.velocity.x = 0
		var p2_trajectory_line: Vector2 = global_position + Vector2(0, -60)
		if Input.is_action_pressed("right"):
			throw_power = min(throw_power + charge_throw_power * delta, max_throw_power)
			aim_angle = max(aim_angle - 1.5 * delta, min_angle)
			draw_trajectory(p2_trajectory_line, aim_dir() * throw_power)
		
		if Input.is_action_pressed("left"):
			throw_power = max(min_throw_power, throw_power - charge_throw_power * delta)
			aim_angle = min(aim_angle + 1.5 * delta, max_angle)
			draw_trajectory(p2_trajectory_line, aim_dir() * throw_power)
		
		if Input.is_action_just_pressed("p2_throw"):
			throw_cool_down = 0.0
			p2_pick_p1 = false
			throw_player()
			trajectory_line_2.clear_points()
			throw_power = 0.0
		
			player_1.set_collision_layer(1)
			GameData.p2_can_move = true
	
	
	if player_2.is_on_floor() and not p1_pick_p2 and not p2_pick_p1 and throw_cool_down >= 0.5:
		GameData.p2_can_jump = true
		GameData.p2_can_move = true
		
		
	if player_1.is_on_floor() and not p2_pick_p1 and not p1_pick_p2 and throw_cool_down >= 0.5:
		GameData.p1_can_jump = true
		GameData.p1_can_move = true
		
	

func respawn_players():
	if GameData.lv_count == 1:
		player_1.global_position = l1_entry.global_position
		respawn_timer.start()
		death_count.count_death()
	elif GameData.lv_count == 2:
		player_1.global_position = l2_entry.global_position
		respawn_timer.start()
		death_count.count_death()
	

func _on_timer_timeout() -> void:
	if GameData.lv_count == 1:
		player_2.global_position = l1_entry.global_position
	elif GameData.lv_count == 2:
		player_2.global_position = l2_entry.global_position


func _on_area_2d_body_entered(body: Node2D) -> void:
	respawn_players()


func _on_in_range_dect_body_entered(body: CharacterBody2D) -> void:
	pl_in_range = true
	print(pl_in_range)


func _on_in_range_dect_body_exited(body: CharacterBody2D) -> void:
	pl_in_range = false
	print(pl_in_range)
	
	
func draw_trajectory(start_pos: Vector2, velocity: Vector2):
	var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
	var points: Array[Vector2] = []
	var t: float = 0.0

	for i in range(30):
		var position := start_pos + velocity * t + Vector2(0, gravity) * t * t * 0.5
		points.append(position)
		t += 0.05
		
	if p1_pick_p2:
		trajectory_line_1.points = points
	elif p2_pick_p1:
		trajectory_line_2.points = points
	

func throw_player():
	if GameData.p1_can_jump:
		player_2.velocity = aim_dir() * throw_power * 1.8
	elif GameData.p2_can_jump:
		player_1.velocity = aim_dir() * throw_power * 1.8
	

func aim_dir() -> Vector2:
	return Vector2(cos(aim_angle), -sin(aim_angle))


func _on_l_2_void_body_entered(body: Node2D) -> void:
	respawn_players()
