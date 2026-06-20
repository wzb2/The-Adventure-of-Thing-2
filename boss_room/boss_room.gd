extends Area2D

class_name BossRoom

@export var doors_in: Array[BossRoomDoor]
@export var doors_out: Array[BossRoomDoor]

@export var start_node: Node2D
@export var start_radius: float = 75

@export var boss: Enemy
@export var need_empty_room_to_end: bool = false
@export var needed_empty_frames: int = 2

@onready var world: World = get_tree().current_scene
@onready var player: Player = world.player

var started: bool = false
var finished: bool = false

var frames_empty: int = 0

func _ready() -> void:
	assert(is_instance_valid(boss) or need_empty_room_to_end, "No boss or end condition for boss fight")
	set_collision_mask_value(1, false)
	set_collision_mask_value(3, true)
	open_in_doors(true)
	close_out_doors(true)
	
func _physics_process(_delta: float) -> void:
	if not started:
		if start_node.global_position.distance_to(player.global_position) <= start_radius:
			close_in_doors()
			started = true
		
	elif not finished:
		if need_empty_room_to_end:
			if len(get_overlapping_bodies().filter(func(b: Node2D) -> bool: return b is Enemy)) == 0:
				frames_empty += 1
				if frames_empty >= needed_empty_frames:
					finished = true
					open_out_doors()
			else:
				frames_empty = 0
		else:
			if not is_instance_valid(boss):
				finished = true
				open_out_doors()



func open_in_doors(mute: bool = false) -> void:
	for d: BossRoomDoor in doors_in:
		d.open(mute)
		
func close_in_doors(mute: bool = false) -> void:
	for d: BossRoomDoor in doors_in:
		d.close(mute)
		
func open_out_doors(mute: bool = false) -> void:
	for d: BossRoomDoor in doors_out:
		d.open(mute)
		
func close_out_doors(mute: bool = false) -> void:
	for d: BossRoomDoor in doors_out:
		d.close(mute)
