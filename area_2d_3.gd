extends Area2D

@export var message: String = "An old chest?"
@export var dialogue_manager_path: NodePath


var _mainchar_inside: bool = false
var _dialogue_manager: Node = null

func _ready() -> void:
	if dialogue_manager_path != NodePath(""):
		_dialogue_manager = get_node(dialogue_manager_path)
		
func _on_body_entered(body: Node) -> void:
	if body.name == "Karakter":
		$CollisionShape2D4/CanvasLayer.visible = true
	
func _on_body_exited(body: Node) -> void:
	if body.name == "Karakter":
		$CollisionShape2D4/CanvasLayer.visible = false
	
