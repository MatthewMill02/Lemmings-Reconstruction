extends CharacterBody2D

# Konfiguracja fizyki ruchu
const MOVEMENT_SPEED: float = 50.0
const GRAVITY_FORCE: float = 400.0
const CLIMB_STEP_LIMIT: float = 18.0 # Wysokość równe lub ciut większa od kafelka (np. 16px)

# Kierunek marszu (1 = prawo, -1 = lewo)
var walkDirection: float = 1.0

func _physics_process(delta: float) -> void:
	# 1. Obsługa grawitacji (spadanie pionowo w dół)
	if not is_on_floor():
		velocity.y += GRAVITY_FORCE * delta
		velocity.x = 0
		move_and_slide()
		return # Jeśli spada, pomijamy resztę logiki kroku
		
	# 2. Przygotowanie ruchu poziomego po podłodze
	velocity.y = 0
	var horizontalVelocity = Vector2(walkDirection * MOVEMENT_SPEED, 0)
	
	# Testowe przesunięcie – sprawdzamy, co nas czeka w tej klatce
	var motion = horizontalVelocity * delta
	var collision = move_and_collide(motion, true) # 'true' oznacza tylko test (bez realnego ruchu)
	
	if collision:
		# Napotkaliśmy przeszkodę! Próbujemy ją "przeskoczyć" jako schodek
		if not _try_climb_step(motion):
			# Jeśli to nie był schodek, tylko wielka ściana -> zawracamy
			_turn_around()
	else:
		# Droga wolna – wykonujemy zwykły ruch
		velocity = horizontalVelocity
		move_and_slide()

func _try_climb_step(originalMotion: Vector2) -> bool:
	# 1. Sprawdzamy, czy nad schodkiem jest wolna przestrzeń
	var stepUp = Vector2(0, -CLIMB_STEP_LIMIT)
	var upCollision = move_and_collide(stepUp, true)
	
	if upCollision:
		return false # Coś wisi nam nad głową, nie wejdziemy
		
	# 2. Wykonujemy bezpieczne uniesienie w górę o wysokość schodka
	global_position.y -= CLIMB_STEP_LIMIT
	
	# 3. Teraz próbujemy zrobić krok do przodu na tej nowej wysokości
	var forwardCollision = move_and_collide(originalMotion, true)
	
	if not forwardCollision:
		# Sukces! Droga nad kafelkiem jest czysta. Robimy krok do przodu i pozwalamy grawitacji opaść na kafelek
		global_position += originalMotion
		return true
	else:
		# To jednak lita ściana (wyższa niż limit) – cofamy uniesienie
		global_position.y += CLIMB_STEP_LIMIT
		return false

func _turn_around() -> void:
	walkDirection *= -1.0
	var sprite = $Sprite2D
	if sprite:
		sprite.flip_h = (walkDirection == -1.0)

func _input_event(_viewport: Viewport, event: InputEvent, _shapeIdx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			print("Witam")
