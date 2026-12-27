extends Area2D

class_name Vision

var orig_scale
var orig_x: float

func _ready() -> void:
	orig_x = $CollisionShape2D.position.x
	orig_scale = $CollisionShape2D.scale

func _process(delta: float) -> void:
	if get_parent().flip_h:
		$CollisionShape2D.position.x = orig_x * -1
	else:
		$CollisionShape2D.position.x = orig_x
	if Gamestate.cards[8]:
		$CollisionShape2D.scale = orig_scale * 0.3
