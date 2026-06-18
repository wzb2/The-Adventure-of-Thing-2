extends Area2D

class_name Coin

enum Type {SILVER, SMALL_GOLD, BIG_GOLD, MAGIC}

@export var type: Type = Type.SILVER:
	set(val):
		type = val
		update_sprite()

var value: int:
	get():
		return (type + 1)**2

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	update_sprite()
	

func update_sprite() -> void:
	if sprite:
		sprite.frame = 12 + type
