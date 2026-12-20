extends Area2D

class_name Vision2

var orig_x: float

func _ready() -> void:
	orig_x = $CollisionShape2D.position.x


func _process(delta: float) -> void:
	if get_parent().flip_h:
		$CollisionShape2D.position.x = orig_x * -1
	else:
		$CollisionShape2D.position.x = orig_x
