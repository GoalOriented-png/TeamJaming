@tool
extends "res://assets/Towers/BaseTowers/tower.gd"

func enemy_in_range(_target: Node2D):
	look_at(_target.position) # Face the closest enemy
