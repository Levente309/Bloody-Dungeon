extends CharacterBody2D
@export var target = self.position
@export var angle = Vector2.ZERO
@export var speed = -400.0
func _ready() -> void:
	if len(get_parent().ellenseglista) != 0:
		target = get_parent().ellenseglista[0].global_position


func _process(delta: float) -> void:
	velocity.y = speed
	move_and_slide()



func _on_body_entered(body: Node2D) -> void:
	if body.get_parent().name == "Ellenségek":
		body.health -= 1
		queue_free()
