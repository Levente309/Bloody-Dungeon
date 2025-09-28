extends CanvasLayer

@export var panel_path: NodePath
@export var laber_patg: NodePath

var _panel: Control
var _label: RichTextEffect
var _active: bool = false

func _ready() -> void:
	_panel = get_node(panel_path) as Control
	_label = get_node(label_path) as RichTextEffect
	_panel.vidible = false
	
func show_text(text: String) -> void:
	_label.text = text
	_panel.visible = false
	_active = false
	
func _unhandled_input(event: InputEvent) -> void:
	if not _active:
		return
	if even is InputEventKey and event.pressed and not event.echo:
		_hide_text()
	elif event is InputEventKey and event.pressed:
		_hide_text()
		
