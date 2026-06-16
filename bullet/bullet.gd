extends CharacterBody2D

class_name Bullet

enum Type {RED, PURPLE}

@export var speed: float = 1
@export var damage: float = 1
@export var direction: Vector2 = Vector2.RIGHT

@export var type: Type = Type.RED:
	set(val):
		type = val
		update_sprite()

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	update_sprite()
	

func update_sprite() -> void:
	if sprite:
		match type:
			Type.RED:
				sprite.frame = 39
			Type.PURPLE:
				sprite.frame = 58
				

func _physics_process(_delta: float) -> void:
	var collision: KinematicCollision2D = move_and_collide(direction.normalized() * speed)
	if collision:
		var collider: Object = collision.get_collider()
		if collider:
			if collider is Player:
				collider.damage(damage)
		queue_free()
