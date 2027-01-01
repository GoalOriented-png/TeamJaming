class_name WaveEvent

var start_time : float
var started: bool = false
var finished: bool = false
var enemy_set: EnemySet

var wave: Wave

func _init(p_wave: Wave, event_data: WaveEventData):
	wave = p_wave
	start_time = event_data.spawn_time
	enemy_set = EnemySet.new(wave, event_data.enemy_set)
	print_debug("Wave Event")

func start():
	started = true
	
func progress(delta: float):
	enemy_set.progress(delta)
	if enemy_set.spawn_count_current >= enemy_set.spawn_count_total:
		finished = true
