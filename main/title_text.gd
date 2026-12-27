extends Sprite2D

var timer: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	timer += delta
	if timer > 360:
		timer = fmod(timer, 360)
	position.y = sin(timer) * 10
