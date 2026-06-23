extends CanvasLayer

class_name MainMenu

const MAIN_INDEX: int = 0
const LEVEL_SELECT_INDEX: int = 3

@onready var level_select_grid: GridContainer = $LevelSelect/VBoxContainer/LevelSelectGrid
@onready var run_button: NavigationButton = $ModeSelect/VBoxContainer/RunButton

func _ready() -> void:
	get_tree().paused = false
	FadeTransition.fade_in()
	
	if GameManager.levels_completed < 1:
		run_button.disabled = true
	
	GameManager.level_list.clear()
	for i: LevelSelectButton in level_select_grid.get_children():
		GameManager.level_list.append(i.level_scene)
		#if not i.campaign_level_number <= GameManager.levels_unlocked:
			#i.disabled = true

func _on_quit_button_pressed() -> void:
	get_tree().quit()
