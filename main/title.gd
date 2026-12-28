extends Node2D

var start_game: bool = false
var timer: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if start_game == true:
		if timer != -1:
			if timer == 0:
				get_parent().start_game()
			timer += delta
			modulate.a = 1 - timer
	if timer >= 1:
		start_game = false
		timer = -1
	if timer != -1:
		modulate.a = 1 - timer
	else:
		modulate.a = 0
	
	if modulate.a >= 0.9:
		$TextureButton.mouse_filter = $TextureButton.MOUSE_FILTER_STOP
	else:
		$TextureButton.mouse_filter = $TextureButton.MOUSE_FILTER_IGNORE
