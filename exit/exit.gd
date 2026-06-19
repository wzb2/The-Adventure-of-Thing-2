extends Area2D

class_name Exit

@onready var world: World = get_tree().current_scene

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		world.end_screen.end_game(true)
