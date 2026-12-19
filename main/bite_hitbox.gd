extends Area2D

class_name Bite

var orig_x: float = -14.0

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if get_parent().flip_h:
		$CollisionShape2D.position.x = orig_x * -1
	else:
		$CollisionShape2D.position.x = orig_x
