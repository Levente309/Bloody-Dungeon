extends CharacterBody2D
@export var target = self
@export var speed = 400.0
@export var health = 3
@export var damage = 5
@export var canAttack = true
@export var inAttackZone = false

var dir := Vector2.ZERO
func _on_megfigyelés_body_entered(body: Node2D) -> void:
	if body.name == "Karakter":
		target = body
		

func attack() -> void:
	if canAttack:
		canAttack = false
		target.health -= damage
		$AttackCooldown.start()
		var cameraTween = get_tree().create_tween()
		cameraTween.tween_property(target.get_node("Camera2D"), "offset", Vector2(randf_range(-50.0, 50.0), randf_range(-50.0, 50.0)), 0.05)
		cameraTween.tween_property(target.get_node("Camera2D"), "offset", Vector2(0.0,0.0), 0.1)




func _process(delta: float) -> void:
	velocity = Vector2(0,0)
	if health == 0:
		queue_free()
	if target != self:
		if inAttackZone:
			attack()
		$NavigationAgent2D.target_position = target.global_position
		dir = $NavigationAgent2D.get_next_path_position() - global_position + Vector2(randi_range(-1000, 1000), randi_range(-1000, 1000))
		if dir.length_squared() > 1.0:
				dir = dir.normalized()
				velocity = dir * speed
	move_and_slide()


func _on_attack_cooldown_timeout() -> void:
	canAttack = true


func _on_támadás_body_entered(body: Node2D) -> void:
	if body.name == "Karakter":
		inAttackZone = true


func _on_támadás_body_exited(body: Node2D) -> void:
	if body.name == "Karakter":
		inAttackZone = false
