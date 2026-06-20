extends CharacterBody2D

class_name Player

const WALK_ANIMATION_THRESHOLD: float = 2
const WALK_SPEED: float = 12
const DAMPING: float = 0.8

const COIN_HEALING: int = 50

const MAX_STAMINA: int = 1000
const MIN_ATTACK_STAMINA: int = 60
const STAMINA_REGEN: int = 3
const STAMINA_USAGE: int = 50

const ATTACK_SPEED: float = 6
const ZOOMY_THRESHOLD: float = 125
const BOUNCE_VELOCITY_THRESHOLD: float = 50
const BOUNCE_VELOCITY_MULTIPLIER: float = 1

const ATTACK_DAMAGE: int = 1

const FIRE_DAMAGE: int = 1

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
@onready var attack_area: Area2D = $AttackArea
@onready var camera_shake_timer: Timer = $CameraShakeTimer
@onready var camera: Camera2D = $Camera2D

@onready var boing_audio: AudioStreamPlayer2D = $BoingAudio
@onready var bonk_audio: AudioStreamPlayer2D = $BonkAudio
@onready var coin_audio: AudioStreamPlayer2D = $CoinAudio
@onready var big_coin_audio: AudioStreamPlayer2D = $BigCoinAudio
@onready var key_audio: AudioStreamPlayer2D = $KeyAudio
@onready var hurt_audio: AudioStreamPlayer2D = $HurtAudio
@onready var die_audio: AudioStreamPlayer2D = $DieAudio

@onready var world: World = get_tree().current_scene

var coins: int = 0
var keys: int = 0

var input_vector: Vector2 = Vector2.ZERO
var velocity_without_floor: Vector2 = Vector2.ZERO
var attacking: bool = false

var shroud: float = 0:
	set(val):
		shroud = max(val, 0)

var shrouded: bool:
	get():
		return shroud > 0

var max_hp: int = 100
var hp: int = max_hp:
	set(val):
		hp = max(val, 0)


var stamina: int = MAX_STAMINA:
	set(val):
		stamina = clamp(val, 0, MAX_STAMINA)



func _physics_process(_delta: float) -> void:
	movement()
	take_fire_damage()
	entity_interactions()
	
	if hp == 0:
		world.end_screen.end_game(false)
		die_audio.play()
	
	attacking = velocity.length() > ZOOMY_THRESHOLD
	stamina += STAMINA_REGEN


func movement() -> void:
	input_vector = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("forward", "backward")
	).normalized()
	
	var walk_vector: Vector2 = input_vector * WALK_SPEED#(input_vector - Vector2(0, input_vector.x * get_floor_slope())).normalized() * WALK_SPEED * get_floor_speed()
	
	velocity_without_floor += walk_vector
	if Input.is_action_pressed("attack") and input_vector and stamina > MIN_ATTACK_STAMINA:
		velocity_without_floor += walk_vector * ATTACK_SPEED
		stamina -= STAMINA_USAGE
		boing_audio.play()
	velocity_without_floor *= DAMPING
	
	var floor_slope: float = get_floor_slope()
	
	velocity = (velocity_without_floor - Vector2(0, velocity_without_floor.x * floor_slope)).normalized() * velocity_without_floor.length() * get_floor_speed()
	
	var collide: bool = move_and_slide()
	
	if collide and velocity_without_floor.length() > BOUNCE_VELOCITY_THRESHOLD:
		bonk_audio.play()
		var bounce_vector: Vector2 = get_last_slide_collision().get_normal().rotated(atan(floor_slope))
		var bounced_vel: Vector2 = velocity_without_floor.bounce(bounce_vector)
		velocity_without_floor = bounced_vel * BOUNCE_VELOCITY_MULTIPLIER
		
		camera_shake(velocity_without_floor.length() * 0.03)


func entity_interactions() -> void:
	for e in attack_area.get_overlapping_bodies():
		if e is Enemy:
			if attacking:
				e.hit(ATTACK_DAMAGE)
				camera_shake(5)
	for e in attack_area.get_overlapping_areas():
		if e is Coin:
			coins += e.value
			if e.type == Coin.Type.MAGIC:
				max_hp += COIN_HEALING
				hp = max_hp
				big_coin_audio.play()
			else:
				coin_audio.play()
			e.queue_free()
		elif e is Key:
			keys += 1
			e.queue_free()
			key_audio.play()


func take_fire_damage() -> void:
	if randf() < get_floor_fire_chance():
		damage(FIRE_DAMAGE)


func _process(_delta: float) -> void:
	if velocity_without_floor.length() > WALK_ANIMATION_THRESHOLD:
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


func damage(amount: int):
	hp -= amount
	hurt_audio.play()


func get_tilemap_data(data_layer_name: String) -> Variant:
	var level: Level = world.level
	var tilemap: TileMapLayer = level.tilemap
	var map_pos: Vector2i = tilemap.local_to_map(tilemap.to_local(global_position))
	var tile_data: TileData = tilemap.get_cell_tile_data(map_pos)
	if tile_data:
		return tile_data.get_custom_data(data_layer_name)
	return null
	

func get_floor_slope() -> float:
	var data: Variant = get_tilemap_data("slope")
	return data if data else 0

func get_floor_fire_chance() -> float:
	var data: Variant = get_tilemap_data("fire_chance")
	return data if data else 0

func get_floor_speed() -> Vector2:
	var data: Variant = get_tilemap_data("speed")
	return data if data else Vector2.ONE

func camera_shake(magnitude: float) -> void:
	camera.position = Vector2(magnitude, 0).rotated(TAU * randf()) * randf()
	camera_shake_timer.start()


func _on_camera_shake_timer_timeout() -> void:
	camera.position = Vector2.ZERO
