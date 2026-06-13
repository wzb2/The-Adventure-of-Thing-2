extends CharacterBody2D

class_name Player

const WALK_ANIMATION_THRESHOLD: float = 2
const WALK_SPEED: float = 8
const DAMPING: float = 0.8

const ATTACK_SPEED: float = 10
const ZOOMY_THRESHOLD: float = 125

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var face_sprite: Sprite2D = $Face
@onready var outline_sprite: Sprite2D = $Outline

var input_vector: Vector2 = Vector2.ZERO
var attacking: bool = false

func _physics_process(_delta: float) -> void:
	input_vector = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("forward", "backward")
	).normalized()
	
	velocity += input_vector * WALK_SPEED * (ATTACK_SPEED if Input.is_action_pressed("attack") else 1.0)
	velocity *= DAMPING
	
	move_and_slide()
	
	attacking = velocity.length() > ZOOMY_THRESHOLD


func _process(_delta: float) -> void:
	if velocity.length() > WALK_ANIMATION_THRESHOLD:
		animation_player.play("walk")
	else:
		animation_player.play("RESET")
	
	if attacking:
		outline_sprite.show()
	else :
		outline_sprite.hide()
	
	if input_vector:
		if input_vector.x > 0:
			face_sprite.frame = 8
		elif input_vector.x < 0:
			face_sprite.frame = 9
		else:
			if input_vector.y < 0:
				face_sprite.frame = 10
			else:
				face_sprite.frame = 7
