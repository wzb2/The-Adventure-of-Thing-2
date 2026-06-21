extends Node

enum GameMode {TUTORIAL, CAMPAIGN, RUN}

var game_mode: GameMode = GameMode.TUTORIAL

var levels_unlocked: int = 1

var levels_completed: int:
	get():
		return levels_unlocked - 1

var level: int

var level_list: Array[PackedScene]
