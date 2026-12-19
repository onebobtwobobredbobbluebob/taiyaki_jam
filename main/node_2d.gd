extends Node2D

var zombs: Array[Zomb]
const ZOMB = preload("uid://b7xcyspe5k7mu")
const GUY = preload("uid://i81mlethg6gv")


func _ready() -> void:
	for i in 10:
		var zomb = ZOMB.instantiate()
		zomb.position.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
		zomb.position.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
		zombs.append(zomb)
		add_child(zomb)
	for i in 10:
		var guy = GUY.instantiate()
		guy.position.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
		guy.position.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
		add_child(guy)

func _process(delta: float) -> void:
	pass
