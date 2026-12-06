extends Area2D

@export_enum("rock", "branch", "trash") var state: String

func _ready() -> void:
	if state == "rock":
		$AnimatedSprite2D.play("rock")
		$rockcollision.set_deferred("disabled", false)
		$branchcollision.set_deferred("disabled", true)
		$trashcollision.set_deferred("disabled", true)
	elif state == "branch":
		$AnimatedSprite2D.play("branch")
		$rockcollision.set_deferred("disabled", true)
		$branchcollision.set_deferred("disabled", false)
		$trashcollision.set_deferred("disabled", true)
	elif state == "trash":
		$AnimatedSprite2D.play("trash")
		$rockcollision.set_deferred("disabled", true)
		$branchcollision.set_deferred("disabled", true)
		$trashcollision.set_deferred("disabled", false)
