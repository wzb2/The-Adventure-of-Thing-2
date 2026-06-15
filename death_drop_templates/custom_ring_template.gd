extends CustomTemplate

class_name CustomRingTemplate

@export var radius: float = 8
@export var amount: int = 5

func activate(caller: Node2D) -> void:
	for i: int in amount:
		var node: Node2D = spawn_item(caller)
		node.global_position += Vector2(radius, 0).rotated(i * TAU/amount)
