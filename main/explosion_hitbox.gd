extends Area2D

class_name Explode

var orig_x: float

func _ready() -> void:
	orig_x = $CollisionShape2D.position.x

func _process(delta: float) -> void:
	if get_parent().flip_h:
		$CollisionShape2D.position.x = orig_x * -1
	else:
		$CollisionShape2D.position.x = orig_x

func explode():
	print("eawfeaw3")
	for item in get_overlapping_areas():
		print("eawfeaw2")
		if item is HurtBox:
			if item != get_parent().get_parent().hurt_box:
				item.get_parent().get_exploded(global_position)
	get_parent().get_parent().queue_free()
