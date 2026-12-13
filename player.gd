extends CharacterBody2D

@export var speed = 150.0
@export var friction = 25.0
@export var chaos_multiplier = 1
@export_enum("0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11") var angle: String
@export_enum("sleep", "poison", "speedup", "nothing") var curse: String
var angle_dictionary = {"0": Vector2.LEFT, "1": Vector2(-15, -4), "2": Vector2(-19, -11), "3": Vector2(-1, -1), "4": Vector2(-11, -19), "5": Vector2(-4, -15), "6": Vector2.UP, "7": Vector2(4, -15), "8": Vector2(11, -19), "9": Vector2(1, -1), "10": Vector2(19, -11), "11": Vector2(15, -4), "12": Vector2.RIGHT}
var motion_angle = Vector2.ZERO
var sail_vector = Vector2.ZERO
var keel_vector = Vector2.ZERO
var flow_vector = Vector2.UP
var movement_vector = Vector2.ZERO
var w_presses = 0
var retries = 0
var respawn_position: Vector2
var score = 0
var chaos_level = 1
var random_number = 0

func _ready() -> void:
	respawn_position = global_position

func angle_switch(dial: String):
	angle = dial
	sail_vector = angle_dictionary[dial]

	motion_angle = sail_vector + keel_vector
	

func _physics_process(delta: float) -> void:

	velocity = motion_angle
	
	if w_presses == 0 and Input.is_action_just_pressed("forward_thrust"):
		velocity = Vector2(0, -1)
		w_presses += 1
		
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * (speed - friction)
		
	move_and_slide()
	
#	something called... by that i mean it is called... the animation and collision switcher!
	if int(angle) < 6:
		$AnimatedSprite2D.play("left")
		$forwardcollision.set_deferred("disabled", true)
		$leftcollision.set_deferred("disabled", false)
		$rightcollision.set_deferred("disabled", true)
	elif int(angle) == 6:
		$AnimatedSprite2D.play("forward")
		$forwardcollision.set_deferred("disabled", false)
		$leftcollision.set_deferred("disabled", true)
		$rightcollision.set_deferred("disabled", true)
	elif int(angle) > 6:
		$AnimatedSprite2D.play("right")
		$forwardcollision.set_deferred("disabled", true)
		$leftcollision.set_deferred("disabled", true)
		$rightcollision.set_deferred("disabled", false)
	
func death():
	get_tree().change_scene_to_file("res://scenes/losingscreen.tscn")
	
	
func _process(delta: float) -> void:
	if random_number == 1:
		curse = "sleep"
	elif random_number == 10:
		curse = "poison"
	elif random_number == 5:
		curse = "speedup"
	
	if curse == "speedup":
		speed = 250.0
		await get_tree().create_timer(10.0).timeout
		speed = 150.0
		curse = "nothing"
	
	
	if curse == "sleep":
		nothing_happens()


func _on_eventtimer_timeout() -> void:
	if chaos_level < 2:
		random_number = randi_range(1, 50)
	elif chaos_level >= 2 and chaos_level < 3:
		random_number = randi_range(1, 25)
	elif chaos_level >= 3:
		random_number = randi_range(1, 13)
		
func nothing_happens():
	pass
#	idk how to make sleep so nothing happens
	
