extends Level

@onready var game_over_button: Button = $CanvasLayer/GameOverButton

func _ready() -> void:
	super()
	print('hey')
	game_over_button.pressed.connect(game_over)
