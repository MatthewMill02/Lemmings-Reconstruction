extends Node2D

# Blueprint lemminga ładowany z poziomu Inspektora
@export var lemmingScene: PackedScene 

# Referencja do punktu spawnu pobierana przy starcie gry
@onready var spawnPoint: Marker2D = $SpawnPoint

func _on_spawn_timer_timeout() -> void:
	if not lemmingScene:
		print("🚨 Zapomniałeś podpiąć sceny lemminga w Inspektorze węzła Main!")
		return
		
	# Tworzymy nową instancję (klona) lemminga
	var newLemming = lemmingScene.instantiate() as CharacterBody2D
	
	# Ustawiamy pozycję startową lemminga na miejsce Markera
	newLemming.global_position = spawnPoint.global_position
	
	# Wrzucamy go do drzewa uruchomionej sceny
	add_child(newLemming)
