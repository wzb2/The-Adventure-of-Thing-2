extends Area2D

class_name Exit

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		var main_menu: MainMenu = load("res://main_menu/main_menu.tscn").instantiate()
		
		if GameManager.game_mode == GameManager.GameMode.CAMPAIGN:
			main_menu.get_children()[MainMenu.MAIN_INDEX].hide()
			main_menu.get_children()[MainMenu.LEVEL_SELECT_INDEX].show()
			
			if GameManager.level == GameManager.levels_unlocked:
				GameManager.levels_unlocked += 1
		
		FadeTransition.fade_out()
		get_tree().paused = true
		await FadeTransition.faded_out
		get_tree().change_scene_to_node.call_deferred(main_menu)
		#get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")
