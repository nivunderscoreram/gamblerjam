extends Node2D

func _ready() -> void:
	$player.w_presses = 0


func _on_startline_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$player.chaos_level += 1
		
func _process(delta: float) -> void:
	if $player.w_presses >= 1:
		$player.angle_switch(str($"wheel (of time)".dial_position))


func _on_finishline_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().change_scene_to_file("res://scenes/winscreen.tscn")
