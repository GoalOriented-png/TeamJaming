class_name Wave

var wave_time: float = 0
var spawn_total: int
var spawn_current: int = 0

var events: Array[WaveEvent]

var wave_manager: WaveManager

func _init(p_wave_manager: WaveManager, wave_data: WaveData):
	wave_manager = p_wave_manager
	for event_data in wave_data.events:
		events.append(WaveEvent.new(self, event_data))
	for event in events:
		spawn_total += event.enemy_set.spawn_count_total
	print_debug("Wave")

func progress(delta: float):
	for event in events:
		if wave_time >= event.start_time && !event.started:
			event.start()
		if event.started && !event.finished:
			event.progress(delta)
	wave_time += delta

func spawn_enemy(enemy_scene: PackedScene, health_mod, speed_mod):
	wave_manager.spawn_enemy(enemy_scene, health_mod, speed_mod)
