extends CustomTemplate

class_name StackTemplate

@export var amount: int = 20

func activate(caller: Node2D) -> void:
	for i in amount:
		super.spawn_item(caller)
