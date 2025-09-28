extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if body.name == "Karakter":
		body.health -= 1
		var cameraTween = get_tree().create_tween()
		cameraTween.tween_property(body.get_node("Camera2D"), "offset", Vector2(randf_range(-50.0, 50.0), randf_range(-50.0, 50.0)), 0.05)
		cameraTween.tween_property(body.get_node("Camera2D"), "offset", Vector2(0.0,0.0), 0.1)
