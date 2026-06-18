extends CanvasLayer

class_name MainMenu

const MAIN_INDEX: int = 0
const LEVEL_SELECT_INDEX: int = 3

func _ready() -> void:
	get_tree().paused = false
	FadeTransition.fade_in()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
