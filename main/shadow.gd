extends Sprite2D

var flipped: bool = false
var scale_factor: float = 0.5

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if flipped:
		scale.x = scale_factor * -1
	else:
		scale.x = scale_factor
	scale.y = scale_factor
