extends Enemy

class_name ContactMeleeEnemy

@export var attack_area: Area2D

@export var damage_chance: float = 0.2
@export var damage_amount: float = 1

func _physics_process(_delta: float) -> void:
	super._physics_process(_delta)
	
	for i: Node2D in attack_area.get_overlapping_bodies():
		if i is Player:
			if randf() < damage_chance:
				i.damage(damage_amount)
