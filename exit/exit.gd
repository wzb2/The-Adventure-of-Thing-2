extends Area2D

class_name Exit

const WORLD = preload("uid://bs1ytvi4x25i3")

@onready var world: World = get_tree().current_scene

func _on_body_entered(body: Node2D) -> void:
	if not FadeTransition.transitioning:
		if body is Player:
			#print("1")
			if GameManager.game_mode == GameManager.GameMode.RUN:
				#print("2")
				if GameManager.level < min(GameManager.levels_completed, len(GameManager.level_list)):
					#print("3")
					FadeTransition.fade_out()
					#print("4")
					get_tree().paused = true
					#print("5")
					await FadeTransition.faded_out
					var new_world: World = WORLD.instantiate()
					
					var level: Level = GameManager.level_list[GameManager.level].instantiate()
					GameManager.level += 1
					new_world.add_child(level)
					new_world.level = level
					new_world.player.coins = world.player.coins
					get_tree().change_scene_to_node(new_world)
				else:
					world.end_screen.end_game(true)
			else:
				world.end_screen.end_game(true)
