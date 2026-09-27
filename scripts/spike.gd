extends Area2D

# Variables
@onready var level_1: Node = $/root/Levels


# Respawn players when players made contact with spikes
func _on_body_entered(body: CharacterBody2D) -> void:
	level_1.respawn_players()
