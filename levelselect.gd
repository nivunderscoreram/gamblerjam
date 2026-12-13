extends Control




func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lvl_1.tscn")


func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lvl_2.tscn")
	
func _on_backbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/control.tscn")
