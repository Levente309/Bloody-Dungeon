extends Node2D

# UI elemek (Panel és Label) hivatkozása
var panel : Panel
var label : Label

func _ready():
	# Ellenőrizzük, hogy a node-ok megfelelően vannak-e hozzáadva
	panel = get_node("Panel") as Panel
	label = get_node("Panel/Label") as Label

	# Ellenőrzés, hogy a node-ok léteznek-e
	if panel == null or label == null:
		print("Hiba: Panel vagy Label nem található!")
		return

	# Alapból rejtett a panel
	panel.visible = false  # A panel alapból nem látható

	# Panel pozicionálása az aljára
	panel.position = Vector2(0, get_viewport().size.y - panel.rect_min_size.y)

# Billentyű esemény kezelése
func _input(event):
	if event is InputEventKey and event.pressed:
		if event.scancode == KEY_F:  # Ha az "F" billentyűt nyomjuk meg
			show_message("Ez egy üzenet a játék alján!")  # A szöveg beállítása

# Üzenet megjelenítése
func show_message(text: String):
	label.text = text  # A szöveg beállítása
	panel.visible = true  # A panel láthatóvá tétele

# Timer timeout esemény kezelése (panel eltüntetése)
func _on_timer_timeout():
	panel.visible = false  # A panel eltüntetése, miután lejárt a timer
