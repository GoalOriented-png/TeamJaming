extends "res://assets/Towers/BaseTowers/projectile.gd"

@export_range(1, 100) var explosion_radius: float

# Explodes, damaging nearby enemies
func on_hit(_enemy: Enemy):
	damage_enemies(get_enemies_in_range())
	queue_free()
	pass

func get_enemies_in_range() -> Array[Enemy]:
	var enemies: Array[Enemy]
	var circle = CircleShape2D.new()
	circle.radius = explosion_radius
	
	var query = PhysicsShapeQueryParameters2D.new()
	query.shape = circle
	query.transform = Transform2D(0.0, global_position)
	
	var space = get_world_2d().direct_space_state
	var results = space.intersect_shape(query)
	for result in results:
		var collider = result.collider
		if collider is Node2D:
			enemies.append(collider)
	
	return enemies

func damage_enemies(enemies: Array[Enemy]) -> void:
	for enemy in enemies:
		enemy.take_damage(damage)
