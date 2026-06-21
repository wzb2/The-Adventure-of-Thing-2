@tool
extends Button

class_name LevelSelectButton

const WORLD: PackedScene = preload("uid://bs1ytvi4x25i3")

@export var level_name: String

@export var level_scene: PackedScene

@export var game_mode: GameManager.GameMode = GameManager.GameMode.CAMPAIGN

@onready var campaign_level_number: int = get_index() + 1

func _ready() -> void:
	if not text:
		text = str(campaign_level_number)
	pressed.connect(start_level)

func start_level() -> void:
	GameManager.game_mode = game_mode
	if GameManager.game_mode == GameManager.GameMode.CAMPAIGN:
		GameManager.level = campaign_level_number
	if GameManager.game_mode == GameManager.GameMode.RUN:
		GameManager.level = 1
		
	FadeTransition.fade_out()
	await FadeTransition.faded_out
	var world: World = WORLD.instantiate()
	var level: Level = level_scene.instantiate()
	world.add_child(level)
	world.level = level
	get_tree().change_scene_to_node(world)
