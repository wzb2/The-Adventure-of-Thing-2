extends CharacterBody2D

class_name Enemy

@export var solid: bool = false
@export var death_drop_templates: Array[DeathDropTemplate]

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
	
	raycast_to_player.collision_mask = 1
	
	if not solid:
		set_collision_layer_value(1, false)
		set_collision_layer_value(3, true)
	else:
		set_collision_layer_value(1, true)
		set_collision_layer_value(3, true)

func _physics_process(_delta: float) -> void:
	show_immunity()
	
	if immune:
		remaining_immunity_ticks -= 1
	else:
		if hp <= 0:
			if death_drop_templates:
				for i: DeathDropTemplate in death_drop_templates:
					i.activate(self)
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
