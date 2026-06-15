@abstract
extends Resource

class_name DeathDropTemplate

var scene: PackedScene

func activate(caller: Node2D) -> void:
	spawn_item(caller)

func spawn_item(caller: Node2D) -> Node2D:
	var node: Node2D = scene.instantiate()
	caller.add_sibling(node)
	node.global_position = caller.global_position
	return node
