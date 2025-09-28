extends CharacterBody2D

var direction := Vector2()
const SPEED = 400.0
@export var health = 16
@export var onAttackCooldown = false
@export var ellenseglista = []

func attack() -> void:
	if !onAttackCooldown:
		var projectileScene = load("res://projectile.tscn")
		var instance = projectileScene.instantiate()
		add_child(instance)
		$AttackCooldown.start()
		if len(ellenseglista) > 0:
			ellenseglista[0].global_position
		onAttackCooldown = true
		health-=1
		print("támadás")

func _process(delta: float) -> void:
	direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	$CanvasLayer/TextureProgressBar.value = health
	
	if health <= 0:
		get_tree().change_scene_to_file("res://node_2d.tscn")
	
	if Input.is_action_just_pressed("attack"):
		attack()
	
	if velocity !=Vector2(0.0, 0.0):
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.stop()
	move_and_slide()


func _on_teleport_area_body_entered(body: Node2D) -> void:
	if body.name == "mainchar":
		get_tree().change_scene_to_file("res://Room2.tscn")



func _on_attack_cooldown_timeout() -> void:
	onAttackCooldown = false


func _on_ellenseg_kereso_body_entered(body: Node2D) -> void:
	if body.get_parent().name == "Ellenségek":
		ellenseglista.append(body)



func _on_ellenseg_kereso_body_exited(body: Node2D) -> void:
	if body.get_parent().name == "Ellenségek":
		ellenseglista.erase(body)
