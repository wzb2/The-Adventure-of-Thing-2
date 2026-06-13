extends CharacterBody2D

class_name Enemy

@export var solid: bool = false
@export var death_drop_scene: PackedScene

@export var hp: float = 1

@export var immunity_ticks: int = 6

@export var sprite: Sprite2D

@onready var raycast_to_player: RayCast2D = RayCast2D.new()
@onready var player: Player = get_tree().current_scene.player

var remaining_immunity_ticks: int = 0

var immune: bool:
	get():
		return remaining_immunity_ticks > 0

func _ready() -> void:
	add_child(raycast_to_player)
	
	if not solid:
		collision_layer = 0

func _physics_process(_delta: float) -> void:
	show_immunity()
	
	if immune:
		immunity_ticks -= 1
	else:
		if hp <= 0:
			add_sibling(death_drop_scene.instantiate())
			queue_free()


func show_immunity() -> void:
	if immune:
		sprite.modulate = Color(100, 100, 100)
	else:
		sprite.modulate = Color.WHITE


func can_see_player() -> bool:
	raycast_to_player.target_position = to_local(player.global_position)
	raycast_to_player.force_raycast_update()
	if not raycast_to_player.is_colliding():
		return true
	return false


func hit(damage: float) -> void:
	if not immune:
		hp -= damage
		remaining_immunity_ticks = immunity_ticks
