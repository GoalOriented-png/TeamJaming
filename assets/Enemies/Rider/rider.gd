extends "res://assets/Enemies/BaseEnemies/base_enemy.gd"

@export var penguin_scene: PackedScene

func on_death():
	var penguin = penguin_scene.instantiate()
	penguin.global_position = global_position
