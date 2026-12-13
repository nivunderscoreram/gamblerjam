extends Control


func _on_startbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levelselect.tscn")
	

func _on_optionsbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/options.tscn")
