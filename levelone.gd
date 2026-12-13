extends Node2D

#obstablook - a variant of nabstablook that is way cooler and apparently takes the form of a rock.

func _ready() -> void:
	$player.w_presses = 0

func _on_startline_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$player.chaos_level += randf_range(0.5, 1.0)
#		really thats it

func _process(delta: float) -> void:
	if $player.w_presses >= 1:
		$player.angle_switch(str($"wheel (of time)".dial_position))
	


func _on_finishline_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().change_scene_to_file("res://scenes/winscreen.tscn")
