extends Sprite2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Gamestate.real_zombs.size() > 0:
		modulate.a = 0
	else:
		if get_parent().game_started:
			modulate.a += delta * 0.2
		else:
			modulate.a -= delta * 0.2
	if modulate.a > 1:
		get_parent().end_game()
