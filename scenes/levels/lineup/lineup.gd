extends Level

@onready var win_button: Button = $CanvasLayer/VBoxContainer/WinButton
@onready var game_over_button: Button = $CanvasLayer/VBoxContainer/GameOverButton

func _ready() -> void:
	super()
	win_button.pressed.connect(on_win)
	game_over_button.pressed.connect(game_over)

func on_win() -> void:
	SceneManager.fade_scene("res://scenes/levels/win/win.tscn", Vector2.UP)
