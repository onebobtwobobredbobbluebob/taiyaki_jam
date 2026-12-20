extends Sprite2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Gamestate.real_zombs.size() > 0:
		modulate.a = 0
	else:
		modulate.a += delta * 0.2
