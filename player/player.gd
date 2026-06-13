extends CharacterBody2D

class_name Player

const WALK_ANIMATION_THRESHOLD: float = 2
const WALK_SPEED: float = 8
const DAMPING: float = 0.8

const MAX_STAMINA: float = 800
const MIN_ATTACK_STAMINA: float = 60
const STAMINA_REGEN: float = 3

const ATTACK_SPEED: float = 10
const ZOOMY_THRESHOLD: float = 125
const BOUNCE_VELOCITY_THRESHOLD: float = 50
const BUMP_VELOCITY_MULTIPLIER: float = 1.5

const DARK_PARTICLE_OFFSET: float = 0.1723
const ATTACK_PARTICLE_OFFSET: float = 0.0436

const SHROUD_OUTLINE_FRAME: int = 43
const ATTACK_OUTLINE_FRAME: int = 35

const FACE_DOWN_FRAME: int = 7
const FACE_AWAY_FRAME: int = 10
const FACE_RIGHT_FRAME: int = 8
const FACE_LEFT_FRAME: int = 9

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var face_sprite: Sprite2D = $Face
@onready var outline_sprite: Sprite2D = $Outline
@onready var trail_particles: GPUParticles2D = $GPUParticles2D

@onready var level: Level = get_parent()

var input_vector: Vector2 = Vector2.ZERO
var attacking: bool = false
var shroud: float = 0:
	set(val):
		shroud = max(val, 0)

var shrouded: bool:
	get():
		return shroud > 0

var max_hp: float = 100
var hp: float = max_hp

var stamina: float = MAX_STAMINA:
	set(val):
		stamina = clamp(val, 0, MAX_STAMINA)

func _physics_process(_delta: float) -> void:
	input_vector = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("forward", "backward")
	).normalized()
	
	velocity += input_vector * WALK_SPEED
	if Input.is_action_pressed("attack") and stamina > MIN_ATTACK_STAMINA:
		velocity += input_vector * WALK_SPEED * ATTACK_SPEED
		stamina -= 50
	velocity *= DAMPING
	
	var collide: bool = move_and_slide()
	
	if collide and velocity.length() > BOUNCE_VELOCITY_THRESHOLD:
		var bounce_vector: Vector2 = get_last_slide_collision().get_normal()
		var bounced_vel: Vector2 = velocity.bounce(bounce_vector)
		velocity = bounced_vel * BUMP_VELOCITY_MULTIPLIER
		
	
	attacking = velocity.length() > ZOOMY_THRESHOLD
	stamina += STAMINA_REGEN


func _process(_delta: float) -> void:
	if velocity.length() > WALK_ANIMATION_THRESHOLD:
		animation_player.play("walk")
	else:
		animation_player.play("RESET")
	
	if attacking and not shrouded:
		outline_sprite.show()
		outline_sprite.frame = ATTACK_OUTLINE_FRAME
		trail_particles.emitting = true
	else :
		outline_sprite.hide()
		trail_particles.emitting = false
	
	
	var trail_particle_process_material: ParticleProcessMaterial = trail_particles.process_material
	if shrouded:
		trail_particles.emitting = true
		outline_sprite.show()
		outline_sprite.frame = SHROUD_OUTLINE_FRAME
		trail_particle_process_material.anim_offset_min = DARK_PARTICLE_OFFSET
		trail_particle_process_material.anim_offset_max = DARK_PARTICLE_OFFSET
	else:
		trail_particle_process_material.anim_offset_min = ATTACK_PARTICLE_OFFSET
		trail_particle_process_material.anim_offset_max = ATTACK_PARTICLE_OFFSET
	
	if input_vector:
		if input_vector.x > 0:
			face_sprite.frame = FACE_RIGHT_FRAME
		elif input_vector.x < 0:
			face_sprite.frame = FACE_LEFT_FRAME
		else:
			if input_vector.y < 0:
				face_sprite.frame = FACE_AWAY_FRAME
			else:
				face_sprite.frame = FACE_DOWN_FRAME



func get_tilemap_data(data_layer_name: String) -> Variant:
	var tilemap: TileMapLayer = level.tilemap
	var map_pos: Vector2i = tilemap.local_to_map(tilemap.to_local(global_position))
	var tile_data: TileData = tilemap.get_cell_tile_data(map_pos)
	if tile_data:
		return tile_data.get_custom_data(data_layer_name)
	return null
	
