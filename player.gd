extends CharacterBody2D

@export var speed = 362.0
@export var friction = 25.0
@export_enum("0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11") var angle: String
var angle_dictionary = {"0": Vector2.LEFT, "1": Vector2(15, 4), "2": Vector2(19, -11), "3": Vector2(1, -1), "4": Vector2(11, -19), "5": Vector2(4, -15), "6": Vector2.UP, "7": Vector2(-4, -15), "8": Vector2(-11, -19), "9": Vector2(-1, -1), "10": Vector2(-19, -11), "11": Vector2(-15, -4), "12": Vector2.RIGHT}
var motion_angle = Vector2.ZERO
var sail_vector = Vector2.ZERO
var keel_vector = Vector2.ZERO
var flow_vector = Vector2.ZERO
var movement_vector = Vector2.ZERO
var w_presses = 0

func angle_switch(dial: String):
	angle = dial
	sail_vector = angle_dictionary[dial]
	keel_vector = flow_vector + Vector2(-4, -15)
	motion_angle = sail_vector + keel_vector
	movement_vector = motion_angle

func _physics_process(delta: float) -> void:
	if w_presses == 0 and Input.is_action_just_pressed("forward_thrust"):
		movement_vector = Vector2(0, -1)
		w_presses += 1
	
	if movement_vector.length() > 0:
		movement_vector = movement_vector.normalized() * (speed - friction)
		
	position += movement_vector * delta
	
	

func _on_timer_timeout() -> void:
	speed -= friction * 0.4
