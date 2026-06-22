extends Node2D

class_name Spawner

@export var templates: Array[DropTemplate]

func _ready() -> void:
	for i: DropTemplate in templates:
		i.activate.call_deferred(self)
	queue_free.call_deferred()
