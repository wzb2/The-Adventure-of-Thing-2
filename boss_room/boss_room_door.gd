extends StaticBody2D

class_name BossRoomDoor

@export var open_delay: float = 1

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

func open(mute: bool = false) -> void:
	var tween: Tween = create_tween()
	tween.tween_interval(open_delay)
	tween.tween_callback(func() -> void:
		process_mode = Node.PROCESS_MODE_DISABLED
		hide()
		if not mute:
			audio.play()
	)
	

func close(mute: bool = false) -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	show()
	if not mute:
		audio.play()
