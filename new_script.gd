extends CharacterBody2D

var direction := Vector2()
const SPEED = 400.0

func _process(delta: float) -> void:
	direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()
