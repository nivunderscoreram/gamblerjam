extends Node2D

@export var dial_position = 6 



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_mouse_click"):
		dial_position -= 1
	elif Input.is_action_just_pressed("middle_mouse_click"):
		dial_position = 6
	elif Input.is_action_just_pressed("right_mouse_click"):
		dial_position += 1
		
	if dial_position < 0:
		dial_position = 0
	if dial_position > 12:
		dial_position = 12
