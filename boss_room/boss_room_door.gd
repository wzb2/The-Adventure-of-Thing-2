extends StaticBody2D

class_name BossRoomDoor

@export var open_delay: float = 1

func open() -> void:
	var tween: Tween = create_tween()
	tween.tween_interval(open_delay)
	tween.tween_callback(func() -> void:
		process_mode = Node.PROCESS_MODE_DISABLED
		hide()
	)
	

func close() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	show()
