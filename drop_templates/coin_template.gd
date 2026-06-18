extends DropTemplate

class_name CoinTemplate

@export var type: Coin.Type = Coin.Type.SILVER

@export var upgrade_chance: float = 0.05
@export var upgrade_type: Coin.Type = Coin.Type.SMALL_GOLD

var rand: float

func _init() -> void:
	scene = preload("res://items/coin.tscn")

func activate(caller: Node2D) -> void:
	rand = randf()
	spawn_item(caller)

func spawn_item(caller: Node2D) -> Node2D:
	var coin: Coin = super.spawn_item(caller)
	coin.type = type if rand > upgrade_chance else upgrade_type
	
	return coin
