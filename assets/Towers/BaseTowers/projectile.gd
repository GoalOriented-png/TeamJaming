extends Sprite2D

var speed: float = 1
var direction: Vector2 = Vector2.RIGHT
var damage: int = 1

var hit_list: Array[Enemy]

func _init(_speed: float = 1, _direction: Vector2 = Vector2.RIGHT, _damage: int = 1):
	speed = _speed
	direction = _direction
	damage = _damage
	pass

func _ready():
	$Hitbox.body_entered.connect(_on_enemy_enetered)
	pass
	
func _on_enemy_enetered(body: Node2D):
	if body is Enemy and not hit_list.has(body):
		hit_list.append(body)
		on_hit(body)

func on_hit(_enemy: Enemy):
	pass
