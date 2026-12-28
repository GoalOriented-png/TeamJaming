extends "res://Towers/BaseTowers/tower.gd"

# Damages and slows all enemies in range
func fire() -> void:
	for enemy in nearby_enemies:
		enemy.apply_slow()
		enemy.take_damage(calc_attack_power())
