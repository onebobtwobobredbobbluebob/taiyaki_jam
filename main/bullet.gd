extends Area2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func shoot():
	var mininum
	var min_dist: float = 9999999
	for item in get_overlapping_areas():
		if item is HurtBox:
			if item != get_parent().get_parent().get_parent().hurt_box:
				if item.get_parent().zomb == true:
					if global_position.distance_to(item.global_position) < min_dist:
						min_dist = global_position.distance_to(item.global_position)
						mininum = item
	if mininum != null:
		mininum.get_parent().shot(global_position)
