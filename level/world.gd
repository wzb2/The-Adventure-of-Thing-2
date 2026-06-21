extends Node2D

class_name World

@export var player: Player
@export var end_screen: EndScreen

var level: Level

func _ready() -> void:
	get_tree().paused = false
