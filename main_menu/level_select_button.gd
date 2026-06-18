@tool
extends Button

class_name LevelSelectButton

const WORLD: PackedScene = preload("uid://bs1ytvi4x25i3")

@export var level_name: String

@export var level_scene: PackedScene

@export var game_mode: GameManager.GameMode = GameManager.GameMode.CAMPAIGN

func _ready() -> void:
	if not text:
		text = str(get_index() + 1)
	pressed.connect(start_level)

func start_level() -> void:
	GameManager.game_mode = game_mode
	FadeTransition.fade_out()
	await FadeTransition.faded_out
	var world: World = WORLD.instantiate()
	var level: Level = level_scene.instantiate()
	world.add_child(level)
	world.level = level
	get_tree().change_scene_to_node(world)
