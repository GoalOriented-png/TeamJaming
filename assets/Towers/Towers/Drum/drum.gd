@tool
extends "res://assets/Towers/BaseTowers/Tower.gd"

# Damages all enemies in range
func fire() -> void:
	for enemy in nearby_enemies:
		enemy.take_damage(calc_attack_power())
