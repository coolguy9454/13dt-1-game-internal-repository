extends Camera2D

@export var player_1: Node2D
@export var player_2: Node2D

var players_min_dist: float = 800.0
var max_zoom: float = 1.0
var min_zoom: float = 0.5
var clamp_min_limit: float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var midpoint = (player_1.global_position + player_2.global_position)/2
	global_position = midpoint
	
	var player_dist = player_1.global_position.distance_to(player_2.global_position)
	var target_zoom = 1.0
	
	if player_dist > players_min_dist:
		var zoom_dist = clamp((player_dist - players_min_dist) / players_min_dist, clamp_min_limit, max_zoom)
		target_zoom = lerp(max_zoom, min_zoom, zoom_dist)
	
	zoom = Vector2(target_zoom, target_zoom)
	
	
	
