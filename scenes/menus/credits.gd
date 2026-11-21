extends Control

# Credits
# Auto-scrolling credits screen reading directly from credits.txt.
# Supports speedup on move_down held and exit on Escape.

const CREDITS_FILE: String = "res://scenes/menus/credits.txt"

@export var scroll_speed: float = 45.0
@export var fast_multiplier: float = 4.0

@onready var credits: Label = $ScrollContainer/VBoxContainer/Credits
@onready var scroll_container: ScrollContainer = $ScrollContainer
@onready var back_button: Button = $PanelContainer/MarginContainer/VBoxContainer/BackButton

var _current_scroll: float = 0.0

func _ready() -> void:
	_load_credits_file()
	back_button.pressed.connect(_on_back_pressed)
	
	# Initial focus for accessibility and gamepad support
	back_button.grab_focus()
	
	
func _load_credits_file() -> void:
	if FileAccess.file_exists(CREDITS_FILE):
		var text : String = FileAccess.get_file_as_string(CREDITS_FILE)
		credits.text = text
	else:
		credits.text = "Godot Game Jam Starter Kit\nThanks for playing!"

func _process(delta: float) -> void:
	var speed : float = scroll_speed
	if Input.is_action_pressed("move_down"):
		speed *= fast_multiplier

	_current_scroll += speed * delta
	scroll_container.scroll_vertical = int(_current_scroll)

	# Automatically return to main menu after credits reach end
	var v_bar : ScrollBar = scroll_container.get_v_scroll_bar()
	if v_bar != null and _current_scroll >= v_bar.max_value and v_bar.max_value > 0:
		await get_tree().create_timer(1.5).timeout
		_on_back_pressed()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_on_back_pressed()

func _on_back_pressed() -> void:
	SceneManager.fade_scene("res://scenes/menus/main_menu.tscn")
