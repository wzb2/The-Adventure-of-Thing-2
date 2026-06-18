extends CanvasLayer

class_name HUD

@onready var world: World = get_tree().current_scene

@onready var hp_label: Label = $Control/VBoxContainer/HPLabel
@onready var stamina_label: Label = $Control/VBoxContainer/StaminaLabel
@onready var coins_label: Label = $Control/VBoxContainer2/CoinsLabel
@onready var keys_label: Label = $Control/VBoxContainer2/KeysLabel

func _process(_delta: float) -> void:
	hp_label.text = "HP: " + str(world.player.hp)
	stamina_label.text = "Stamina: " + str(world.player.stamina)
	coins_label.text = "Coins: " + str(world.player.coins)
	keys_label.text = "Keys: " + str(world.player.keys)
	
