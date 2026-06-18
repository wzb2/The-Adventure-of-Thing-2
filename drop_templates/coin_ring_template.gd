extends CoinTemplate

class_name CoinRingTemplate

@export var radius: float = 7
@export var amount: int = 5

func activate(caller: Node2D) -> void:
	rand = randf()
	for i: int in amount:
		var coin: Coin = spawn_item(caller)
		coin.global_position += Vector2(radius, 0).rotated(i * TAU/amount)
