extends Node2D

class_name Level

@export var tilemap: TileMapLayer

func _ready() -> void:
	FadeTransition.fade_in()
