extends "res://assets/Towers/BaseTowers/projectile.gd"

# Damages enemy
func on_hit(_enemy: Enemy):
	_enemy.take_damage(damage)
	queue_free()
	pass
