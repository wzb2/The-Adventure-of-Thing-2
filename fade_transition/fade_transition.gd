extends CanvasLayer

signal faded_out
signal faded_in

@onready var colorRect: ColorRect = $ColorRect

var scene_path: String
var transitioning: bool = false

func _ready() -> void:
	colorRect.hide()

func fade_out(transition_time: float = 1) -> void:
	if not transitioning:
		transitioning = true
		colorRect.modulate.a = 0
		colorRect.show()
		var tween = get_tree().create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(colorRect, "modulate:a", 1, transition_time)
		tween.finished.connect(func(): faded_out.emit())

func fade_in(transition_time: float = 1) -> void:
	colorRect.modulate.a = 1
	colorRect.show()
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(colorRect, "modulate:a", 0, transition_time)
	await tween.finished
	colorRect.hide()
	transitioning = false
	faded_in.emit()
