extends StaticBody2D

class_name Door

const BONK: AudioStream = preload("uid://cdo02twcupn8d")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		if body.keys > 0:
			body.keys -= 1
			body.camera_shake(5)
			body.velocity_without_floor *= -1
			var audio: AudioStreamPlayer2D = AudioStreamPlayer2D.new()
			add_sibling(audio)
			audio.stream = BONK
			audio.play()
			audio.finished.connect(audio.queue_free)
			queue_free()
