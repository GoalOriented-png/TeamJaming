extends Node
class_name GameManager

# Controls things about the game

@export var wave_manager : WaveManager
var game_speed : float = 1

func _ready():
	wave_manager.next_wave()

func get_game_speed() -> float:
	return game_speed
