extends Camera2D

# Zmienne w stylu camelCase
var isDragging: bool = false

func _unhandled_input(event: InputEvent) -> void:
	# 1. Wykrywanie wciśnięcia / puszczenia PRAWEGO przycisku myszy
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			isDragging = event.pressed
			
	# 2. Obsługa ruchu myszką, gdy prawy przycisk jest przytrzymany
	if event is InputEventMouseMotion and isDragging:
		# Odejmujemy wektor ruchu myszki od pozycji kamery.
		# Dzięki temu przesunięcie myszy w lewo przesuwa kamerę w lewo (odsłania świat po lewej).
		global_position -= event.relative
