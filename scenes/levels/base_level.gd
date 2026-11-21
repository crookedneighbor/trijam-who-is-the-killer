class_name Level extends Node2D

@export var music : AudioStream

func _ready() -> void:
	print('called base level ready')
	SceneManager._update_current_scene_path()
	
	if music:
		AudioManager.play_music(music)

func game_over() -> void:
	AudioManager.play_ui("error")
	EventManager.player_died.emit()
	SceneManager.fade_scene("res://scenes/menus/game_over.tscn",Vector2.DOWN)
