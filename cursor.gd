extends Node

var arrow = load("res://assets/art/cursors(2).png")
var pointer = load("res://assets/art/cursors(1).png")

func _ready() -> void:
	Input.set_custom_mouse_cursor(arrow, Input.CURSOR_ARROW)
	Input.set_custom_mouse_cursor(pointer, Input.CURSOR_POINTING_HAND)
