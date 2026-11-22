extends Control

@onready var canvas: Sprite2D = $Canvas

enum Tool { LINE }

@export var stroke_width: float = 5.0

var drawing: bool = false
var can_draw: bool = true
var current_tool: Tool
var current_element: Array
var data: Dictionary = {
	"lines": []
}

func _ready() -> void:
	pick_tool("LINE")

func pick_tool(tool_code: String) -> void:
	current_tool = Tool.get(tool_code)

func _input(event: InputEvent) -> void:
	var p := get_local_mouse_position()
	var canvas_size = canvas.get_rect().size

	# TODO change to clamping
	if p.x < 0:
		p.x = 0
	if p.x > canvas_size.x:
		p.x = canvas_size.x
	if p.y < 0:
		p.y = 0
	if p.y > canvas_size.y:
		p.y = canvas_size.y

	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		drawing = event.pressed
		
		if not drawing or not can_draw:
			return
		match current_tool:
			Tool.LINE:
				current_element = [p, p]
				data.lines.append(current_element)
	elif event is InputEventMouseMotion:
		if not drawing or not can_draw:
			return
		match current_tool:
			Tool.LINE:
				if current_element.is_empty(): return
				current_element[1] = p
				queue_redraw()

func _draw() -> void:
	for line in data.lines:
		draw_line(line[0], line[1], Color.DARK_BLUE, stroke_width)
