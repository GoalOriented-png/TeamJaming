@tool
extends "res://assets/Towers/BaseTowers/aimed_tower.gd"

@export var projectile_scene: PackedScene

func fire() -> void:
	var projectile = projectile_scene.instantiate()
	var fire_direction: Vector2 = Vector2.from_angle($ShotCenter.global_rotation)
	projectile.global_position = $ShotOrigin.global_position
	projectile.initialise(300, fire_direction, calc_attack_power())
	pass
