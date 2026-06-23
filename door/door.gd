extends StaticBody2D

class_name Door

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		if body.keys > 0:
			body.keys -= 1
			body.camera_shake(5)
			body.velocity_without_floor *= -1
			audio.play()
			queue_free()
