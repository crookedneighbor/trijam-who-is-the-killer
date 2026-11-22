extends Level

@onready var sketchpad: Sketchpad = $Sketchpad
@onready var export_button: Button = $CanvasLayer/VBoxContainer/ExportButton
@onready var clear_button: Button = $CanvasLayer/VBoxContainer/ClearButton
@onready var code_output: TextEdit = $CanvasLayer/VBoxContainer/CodeOutput

func _ready() -> void:
	super()
	export_button.pressed.connect(_on_export)
	clear_button.pressed.connect(_on_clear)

func _on_export() -> void:
	code_output.text = ""
	code_output.text = sketchpad.export_data()

func _on_clear() -> void:
	sketchpad.clear_data()
