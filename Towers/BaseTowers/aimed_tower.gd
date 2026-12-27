extends "res://Towers/BaseTowers/Tower.gd"

var direction: Vector2

func enemy_in_range(target: Node2D):
	look_at(target.position) # Face the closest enemy
