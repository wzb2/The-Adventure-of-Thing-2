@tool
extends Button

class_name LevelSelectButton

@export var level_name: String

@export var level: PackedScene

@export var game_mode: GameManager.GameMode = GameManager.GameMode.CAMPAIGN

func _ready() -> void:
	if not text:
		text = str(get_index() + 1)
	pressed.connect(start_level)

func start_level() -> void:
	GameManager.game_mode = game_mode
	FadeTransition.fade_out()
	await FadeTransition.faded_out
	get_tree().change_scene_to_packed(level)
