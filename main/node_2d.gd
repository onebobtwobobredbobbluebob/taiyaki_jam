extends Node2D

var zombs: Array[Zomb]
const ZOMB = preload("uid://b7xcyspe5k7mu")
const GUY = preload("uid://i81mlethg6gv")


func _ready() -> void:
	for i in 50:
		var zomb = ZOMB.instantiate()
		var pos = find_pos()
		zomb.position = pos
		zombs.append(zomb)
		add_child(zomb)
	zombs[0].turn_zomb_quiet()
	zombs[0].position = Vector2(0, 0)

func find_pos() -> Vector2:
	var pos
	var mode: int = randi_range(1, 4)
	if mode == 1:
		pos = Vector2(Gamestate.CENTER.x + 80, randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y))
	elif mode == 2:
		pos = Vector2(-(Gamestate.CENTER.x + 80), randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y))
	elif mode == 3:
		pos = Vector2(randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x), Gamestate.CENTER.y + 80)
	else:
		pos = Vector2(randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x), -(Gamestate.CENTER.y + 80))
	return pos

func _process(delta: float) -> void:
	pass
