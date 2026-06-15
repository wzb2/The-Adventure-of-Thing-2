extends Enemy

class_name ContactMeleeEnemy

@export var attack_area: Area2D

@export var damage_chance: float = 0.2
@export var damage_amount: float = 1

@export var knockback: float = 0.1

func _ready() -> void:
	super._ready()
	attack_area.collision_layer = 0
	attack_area.collision_mask = 2

func _physics_process(_delta: float) -> void:
	super._physics_process(_delta)
	
	for i: Node2D in attack_area.get_overlapping_bodies():
		if i is Player:
			player.move_and_collide(velocity * _delta)
			if randf() < damage_chance:
				player.velocity_without_floor += velocity * knockback
				i.damage(damage_amount)
