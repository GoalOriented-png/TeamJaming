@tool
extends Node2D

@export_range(0, 100) var base_fire_time: float
@export_range(0, 100) var base_wait_time: float
@export_range(0, 1000, 5) var attack_range: float:
	set(value):
		attack_range = value
		update_range()
@export_range(0, 1000) var base_attack_power: int
@export_range(0, 1000) var bullet_speed: float

var isFire: bool
var readyToFire: bool

var nearby_enemies: Array[Enemy]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$DetectionArea.body_entered.connect(_on_enemy_entered)
	$DetectionArea.body_exited.connect(_on_enemy_exited)
	wait_to_fire()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if nearby_enemies.size() > 0: # Checks if an enemy is in range
		var target = get_closest_enemy_in_range(nearby_enemies)
		enemy_in_range(target)
		if readyToFire:
			auto_fire()

func update_range():
	$RangeVisual.queue_redraw()
	
func show_range():
	$RangeVisual.show()
	
func hide_range():
	$RangeVisual.hide()

# Base function for when an enemy is in range
func enemy_in_range(_target: Node2D) -> void:
	pass

func _on_enemy_entered(body: Node2D):
	if body is Enemy:
		nearby_enemies.append(body)
	
func _on_enemy_exited(body: Node2D):
	if body is Enemy:
		nearby_enemies.erase(body)
	
# Return the closest enemy in the list of enemies in range
func get_closest_enemy_in_range(enemies) -> Node2D:
	var closest_enemy: Node2D = null
	var closest_range: float
	for enemy in enemies:
		var distance = global_position.distance_to(enemy.global_position)
		if distance < closest_range || closest_enemy == null:
			closest_range = distance
			closest_enemy = enemy
	return closest_enemy

# Fires a shot in the direction its facing
func auto_fire():
	isFire = true
	$timer.start(base_fire_time)

func calc_attack_power() -> int:
	return base_attack_power

# Basic fire, overridden by child objects
func fire() -> void:
	pass

# Creates bullet, overridden by child objects
func create_bullet() -> void:
	pass

# Waits until the timer is complete before firing
func wait_to_fire():
	isFire = false
	$timer.start(base_wait_time)

# When the timer runs out
func _on_timer_timeout() -> void:
	if isFire: # If in firing state, go into wait state
		wait_to_fire()
	else: # If not in firing state, wait until an enemy is in range before firing
		readyToFire = true
		

func _testing_branches() -> void:
	pass
