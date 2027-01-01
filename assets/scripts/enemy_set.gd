class_name EnemySet

var enemy_scene: PackedScene
var spawn_count_total: int = 1
var spawn_count_current: int = 0
var spawn_interval: float

var last_spawn_time: float = 0

var health_mod
var speed_mod

var wave: Wave

func _init(p_wave: Wave, enemy_set_data: EnemySetData):
	wave = p_wave
	enemy_scene = enemy_set_data.enemy_scene
	spawn_count_total = enemy_set_data.amount
	spawn_interval = enemy_set_data.spawn_interval
	health_mod = enemy_set_data.health_mod
	speed_mod = enemy_set_data.speed_mod
	
func progress(delta: float):
	if last_spawn_time >= spawn_interval:
		spawn_enemy()
	last_spawn_time += delta

func spawn_enemy():
	# Spawn enemy
	wave.spawn_enemy(enemy_scene, health_mod, speed_mod)
	spawn_count_current += 1
	last_spawn_time = 0
