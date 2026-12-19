extends Area2D

var radius: float = 30

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	for item in get_overlapping_areas():
		var force = max(60 - (global_position.distance_to(item.global_position)), 0)
		var vect = (global_position - item.global_position).normalized() * force * 0.6
		#get_parent().x_vel2 = vect.x
		#get_parent().y_vel2 = vect.y
	
