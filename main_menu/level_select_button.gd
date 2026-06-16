@tool
extends Button

class_name LevelSelectButton

@export var level_name: String

@export var level: PackedScene

func _ready() -> void:
	if not text:
		text = str(get_index() + 1)
	pressed.connect(start_level)

func start_level() -> void:
	get_tree().change_scene_to_node(level.instantiate())
