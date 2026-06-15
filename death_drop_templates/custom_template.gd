extends DeathDropTemplate

class_name CustomTemplate

@export var spawn_scene: PackedScene

func _init() -> void:
	scene = spawn_scene
