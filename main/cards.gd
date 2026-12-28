extends Node2D

var card_chosen: bool = false
var timer: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	#print(modulate.a)
	if card_chosen == true:
		timer += delta
		modulate.a = 1 - timer
	if timer >= 1:
		get_parent().choosing_card = false
		get_parent().resume()
		card_chosen = false
		timer = 0
