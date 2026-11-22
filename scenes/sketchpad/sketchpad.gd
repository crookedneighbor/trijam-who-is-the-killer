# based on https://www.youtube.com/watch?v=u5NynoltvMw
# and https://www.youtube.com/watch?v=guv8VR0oosw
extends Control

@onready var canvas: Sprite2D = $Canvas

enum Tool { LINE, ERASER }

@export var stroke_width: float = 5.0
@export var eraser_size: float = 5.0

var drawing: bool = false
var current_tool: Tool
var current_color: Color
var current_element: Array
var data: Dictionary = {
	"lines": []
}

func _ready() -> void:
	pick_tool("LINE")
	pick_color(Color("#5C6274"))

func pick_tool(tool_code: String) -> void:
	current_tool = Tool.get(tool_code)

func pick_color(color: Color) -> void:
	current_color = color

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

	if event is InputEventMouseButton:
		# TODO change so a pencil or eraser icon gets shown when using the tool
		# https://youtu.be/u5NynoltvMw?si=fE-2UkrzB1Iy_17I&t=982
		if event.button_index == MOUSE_BUTTON_LEFT:
			pick_tool("LINE")
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			pick_tool("ERASER")

		drawing = event.pressed
		
		if not drawing:
			return
		match current_tool:
			Tool.LINE:
				current_element = [p, p, current_color]
				data.lines.append(current_element)
			Tool.ERASER: _erase(p)
	elif event is InputEventMouseMotion:
		if not drawing:
			return
		match current_tool:
			Tool.LINE:
				if current_element.is_empty(): return
				current_element[1] = p
				queue_redraw()
			Tool.ERASER: _erase(p)

func _draw() -> void:
	_clean()

	for line in data.lines:
		draw_line(line[0], line[1], current_color, stroke_width)

func _erase(p: Vector2) -> void:
	data.lines = data.lines.filter(func (line):
		var distance_to_line := _point_distance_to_segment(p, line[0], line[1])
		return distance_to_line > eraser_size
	)
	queue_redraw()

func _point_distance_to_segment(p: Vector2, a: Vector2, b: Vector2) -> float:
	var ab := b - a
	var bp := p -b
	var ap := p - a
	
	var dot_ab_bp := ab.x * bp.x + ab.y * bp.y
	var dot_ab_ap := ab.x * ap.x + ab.y * ap.y
	if dot_ab_bp > 0:
		var x := p.y - b.y
		var y := p.x - b.x
		return sqrt(x * x + y * y)

	if dot_ab_ap < 0:
		var x = p.y - a.y
		var y = p.x - a.x
		return sqrt(x * x + y * y)

	var mod := sqrt(ab.x * ab.x + ab.y * ab.y)	
	return absf(ab.x * ap.y - ab.y * ap.x) / mod

func _clean() -> void:
	data.lines = data.lines.filter(func (l):
		return l == current_element or not l[0].is_equal_approx(l[1]))
