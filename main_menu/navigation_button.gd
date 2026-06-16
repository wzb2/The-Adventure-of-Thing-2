extends Button

class_name NavigationButton

@export var parent_screen: Panel
@export var to: Panel

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	parent_screen.hide()
	to.show()
	
