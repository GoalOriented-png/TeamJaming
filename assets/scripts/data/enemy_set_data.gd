extends Resource
class_name EnemySetData

@export var enemy_scene: PackedScene
@export_range(1, 100) var amount: int
@export_range(0.001, 1) var spawn_interval: float
@export_range(1, 10) var health_mod: float = 1
@export_range(1, 10) var speed_mod: float = 1
