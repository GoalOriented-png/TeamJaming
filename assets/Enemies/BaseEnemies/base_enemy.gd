extends Node2D

class_name Enemy

@export_range(1, 1000) var base_max_health: int = 3
var current_health: int
var max_health: int # Affected by wave modifier

@export_range(1, 100) var base_move_speed: float
var normal_move_speed: float # Affected by wave modifier
var current_move_speed: float # Affected by game effects (like slows)

var path: Path2D

func setup(p_path: Path2D, health_mod: float = 1, speed_mod: float = 1) -> void:
	path = p_path
	max_health = ceil(base_max_health * health_mod)
	normal_move_speed = base_move_speed * speed_mod
	current_health = max_health

func take_damage(damage: int):
	current_health -= damage
	if current_health <= 0:
		on_death()
		queue_free()
	pass

# Applies slow when hit by slow effect (Snow globe)
func apply_slow(slow_strength: float, duration: float):
	# Does not apply if current slow is stronger
	var current_slow = current_move_speed / normal_move_speed
	if slow_strength >= current_slow:
		current_move_speed = normal_move_speed * slow_strength
		$"Slow Timer".start(duration)
	
# On slow duration completed, return to normal speed
func _on_slow_timer_timeout() -> void:
	normal_move_speed = base_move_speed

# Called before removal, to be overridden
func on_death():
	pass

# Will implement this once we have a map so we can test it
func follow_path():
	pass
