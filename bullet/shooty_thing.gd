extends Node2D

class_name ShootyThing

const BULLET: PackedScene = preload("res://bullet/bullet.tscn")

@export var type: Bullet.Type = Bullet.Type.RED

@export var speed: float = 1
@export var damage: float = 1

@export var chance: float = 0.08

@export var shoot_audio: AudioStreamPlayer2D

@onready var player: Player = get_tree().current_scene.player

var shooting: bool = false

func _physics_process(_delta: float) -> void:
	if shooting:
		if randf() < chance:
			var bullet: Bullet = BULLET.instantiate()
			get_tree().current_scene.add_child(bullet)
			bullet.global_position = global_position
			bullet.speed = speed
			bullet.damage = damage
			bullet.type = type
			bullet.direction = global_position.direction_to(player.global_position)
			if shoot_audio:
				shoot_audio.play()
