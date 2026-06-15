extends DropTemplate

class_name CustomTemplate

@export var spawn_scene: PackedScene:
	set(val):
		spawn_scene = val
		scene = spawn_scene
