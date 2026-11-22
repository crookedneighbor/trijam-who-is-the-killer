extends Level

@onready var button: Button = $CanvasLayer/Button

func _ready() -> void:
	super()
	button.pressed.connect(_go_to_sketch_scene)
	button.grab_focus()

func _go_to_sketch_scene() -> void:
	SceneManager.fade_scene("res://scenes/levels/sketch_time/sketch_time.tscn", Vector2.UP)
