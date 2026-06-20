extends CanvasLayer

class_name EndScreen

@onready var win_container: VBoxContainer = $Panel/VBoxContainer/WinContainer
@onready var die_container: VBoxContainer = $Panel/VBoxContainer/DieContainer
@onready var coins_label: Label = $Panel/VBoxContainer/WinContainer/CoinsLabel
@onready var win_label: Label = $Panel/VBoxContainer/WinContainer/WinLabel

@onready var world: World = get_tree().current_scene
@onready var player: Player = world.player


func end_game(win: bool) -> void:
	if GameManager.game_mode == GameManager.GameMode.CAMPAIGN:
		if GameManager.level == GameManager.levels_unlocked:
					GameManager.levels_unlocked += 1
	
	get_tree().paused = true

	FadeTransition.fade_out(2)
	await FadeTransition.faded_out
	
	if win:
		win_container.show()
		die_container.hide()
		if GameManager.game_mode == GameManager.GameMode.TUTORIAL:
			win_label.text = "Tutorial Complete!"
		coins_label.text = "Coins: " + str(player.coins)
	else:
		die_container.show()
		win_container.hide()
	show()


func _on_return_button_pressed() -> void:
	var main_menu: MainMenu = load("res://main_menu/main_menu.tscn").instantiate()
	
	if GameManager.game_mode == GameManager.GameMode.CAMPAIGN:
		main_menu.get_children()[MainMenu.MAIN_INDEX].hide()
		main_menu.get_children()[MainMenu.LEVEL_SELECT_INDEX].show()
		
	get_tree().change_scene_to_node.call_deferred(main_menu)
