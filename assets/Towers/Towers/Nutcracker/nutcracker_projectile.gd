extends "res://assets/Towers/BaseTowers/projectile.gd"

var hit_count = 1

func _init(_speed: float = 1, _direction: Vector2 = Vector2.RIGHT, _damage: int = 1, _hit_count: int = 1):
	speed = _speed
	direction = _direction
	damage = _damage
	hit_count = _hit_count

# Damages enemy
func on_hit(_enemy: Enemy):
	_enemy.take_damage(damage)
	hit_count = hit_count - 1
	if hit_count <= 0:
		queue_free()
