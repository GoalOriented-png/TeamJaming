@tool
extends "res://assets/Towers/BaseTowers/tower.gd"

@export_range(0, 1) var slow_strength : float
@export_range(0, 10) var slow_duration : float

# Damages and slows all enemies in range
func fire() -> void:
	for enemy in nearby_enemies:
		enemy.apply_slow(slow_strength, slow_duration)
		enemy.take_damage(calc_attack_power())
