extends CharacterBody2D

class_name Enemy

@export var has_key: bool = false

@export var bouncy: bool = false
## only does stuff when bouncy is true
@export var bounce: float = 3
@export var drop_templates: Array[DropTemplate]

@export var hp: int = 1

@export var immunity_ticks: int = 12

@export var sprite: Sprite2D

@export var do_soft_push: bool = true
@export var soft_push_strength: float = 3

## used for pushing by default
@export var attack_area: Area2D

@export var hurt_audio_stream: AudioStream
@export var die_audio_stream: AudioStream = preload("res://audio/kill.wav")

var hurt_audio: AudioStreamPlayer2D
var die_audio: AudioStreamPlayer2D

@onready var raycast_to_player: RayCast2D = RayCast2D.new()
@onready var player: Player = get_tree().current_scene.player

var remaining_immunity_ticks: int = 0

var tilemap_load_ticks: int = 6

var immune: bool:
	get():
		return remaining_immunity_ticks > 0

func _ready() -> void:
	add_child(raycast_to_player)
	
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	
	raycast_to_player.collision_mask = 1
	
	set_collision_layer_value(1, false)
	set_collision_layer_value(3, true)
	
	attack_area.collision_layer = 0
	attack_area.set_collision_mask_value(1, false)
	attack_area.set_collision_mask_value(2, true)
	attack_area.set_collision_mask_value(3, true)
	
	if has_key:
		drop_templates.append(preload("res://drop_templates/key_drop.tres"))
	
	if hurt_audio_stream:
		hurt_audio = AudioStreamPlayer2D.new()
		hurt_audio.stream = hurt_audio_stream
		add_sibling.call_deferred(hurt_audio)
	if die_audio_stream:
		die_audio = AudioStreamPlayer2D.new()
		die_audio.stream = die_audio_stream
		add_sibling.call_deferred(die_audio)
		
	

func _physics_process(_delta: float) -> void:
	if tilemap_load_ticks > 0:
		tilemap_load_ticks -= 1
	
	show_immunity()
	
	if immune:
		remaining_immunity_ticks -= 1
	else:
		if hp <= 0:
			if drop_templates:
				for i: DropTemplate in drop_templates:
					i.activate(self)
			if die_audio:
				die_audio.global_position = global_position
				die_audio.play()
				die_audio.finished.connect(die_audio.queue_free)
			if hurt_audio:
				hurt_audio.queue_free()
			queue_free()
	
	if attack_area:
		for i: Node2D in attack_area.get_overlapping_bodies():
			interact_with_other_body(i, _delta)


func interact_with_other_body(body: Node2D, delta: float) -> void:
	if not body == self:
		if body is Enemy:
			if do_soft_push:
				var noise: Vector2 = Vector2(randf() - 0.5, randf() - 0.5) * 0.01
				body.move_and_collide(global_position.direction_to(body.global_position + noise) * delta * soft_push_strength)
		


func show_immunity() -> void:
	if immune:
		sprite.modulate = Color(100, 100, 100)
	else:
		sprite.modulate = Color.WHITE


func can_see_player() -> bool:
	if tilemap_load_ticks == 0:
		raycast_to_player.target_position = to_local(player.global_position)
		raycast_to_player.force_raycast_update()
		if not raycast_to_player.is_colliding():
			return true
	return false


func hit(damage: int) -> void:
	if not immune:
		hp -= damage
		remaining_immunity_ticks = immunity_ticks
		if bouncy:
			player.velocity_without_floor *= -bounce
		if hurt_audio:
			hurt_audio.global_position = global_position
			hurt_audio.play()


func move_and_bounce() -> bool:
	var collide: bool = move_and_slide()
	
	if collide:
		var bounce_vector: Vector2 = get_last_slide_collision().get_normal()
		var bounced_vel: Vector2 = velocity.bounce(bounce_vector)
		
		velocity = bounced_vel
	
	return collide
