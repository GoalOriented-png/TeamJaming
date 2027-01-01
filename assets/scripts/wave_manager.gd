class_name WaveManager
extends Node

@export var level_data : LevelData
@export var game_manager: GameManager
@export var enemy_container: Node
@export var enemy_path: Path2D

var active: bool = false
var current_wave: Wave
var current_wave_number: int = 0

func next_wave():
	current_wave_number += 1
	if level_data.waves.size() <= current_wave_number:
		start_wave(level_data.waves[current_wave_number - 1])

func start_wave(wave_data: WaveData):
	print_debug("Start wave")
	current_wave = Wave.new(self, wave_data)
	active = true

func end_wave():
	current_wave = null
	active = false
	
func _process(delta: float) -> void:
	if !active:
		return
		
	current_wave.progress(delta * game_manager.get_game_speed())

func spawn_enemy(enemy_scene: PackedScene, health_mod, speed_mod):
	print_debug("Spawned a dude")
	var start_position = enemy_path.to_global(enemy_path.curve.get_point_position(0))
	if !enemy_container:
		return
	var enemy: Enemy = enemy_scene.instantiate()
	enemy.global_position = start_position
	enemy.setup(enemy_path, health_mod, speed_mod)	
	enemy_container.add_child(enemy)
