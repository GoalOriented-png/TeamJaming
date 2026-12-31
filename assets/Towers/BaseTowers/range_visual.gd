@tool
extends Node2D

func _draw():
	var parent = get_parent()
	var radius = parent.attack_range
	draw_circle(position,
	radius,
	Color(1,1,1,0.5),
	true,
	-1,
	true)
