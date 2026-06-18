extends Node2D

class_name Level

@export var tilemap: TileMapLayer
@export var player: Player

func _ready() -> void:
	FadeTransition.fade_in()
