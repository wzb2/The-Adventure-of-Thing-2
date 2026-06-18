extends Enemy

class_name ContactMeleeEnemy

@export var damage_chance: float = 0.2
@export var damage_amount: float = 1

@export var knockback: float = 0.1

func interact_with_other_body(body: Node2D, delta: float) -> void:
	super.interact_with_other_body(body, delta)
	if body is Player:
		if not body.attacking:
			body.move_and_collide(velocity * delta)
			if randf() < damage_chance:
				body.velocity_without_floor += velocity * knockback
				body.damage(damage_amount)
