extends Area2D

func _ready() -> void:
	var sprite = randi_range(1, 3)
	if sprite == 1:
		$AnimatedSprite2D.play("grayish brown?")
	elif sprite == 2:
		$AnimatedSprite2D.play("reddish brown?")
	else:
		$AnimatedSprite2D.play("yellowish brown?")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.death()
