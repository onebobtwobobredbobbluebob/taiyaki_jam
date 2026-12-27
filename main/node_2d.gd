extends Node2D

var zombs: Array[Zomb]
const ZOMB = preload("uid://b7xcyspe5k7mu")
const GUY = preload("uid://i81mlethg6gv")
var timer: float = 0
var goal: float = 3
var total_timer: float = 0

func _ready() -> void:
	Gamestate.spawner = self
	for i in 3:
		var zomb = ZOMB.instantiate()
		var pos = find_pos()
		zomb.position = pos
		zombs.append(zomb)
		add_child(zomb)
	zombs[0].king = true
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
	timer += delta
	total_timer += delta
	if timer > goal:
		spawn(randf_range(1, 1 + total_timer * 0.05))
		timer = 0
		goal = randf_range(3, 8)

func spawn(amount: int):
	for i in amount:
		var zomb = ZOMB.instantiate()
		var pos = find_pos()
		zomb.position = pos
		if randf_range(0, 1) > 0.8:
			zomb.type = 1 #scared peeps
		elif randf_range(0, 1) > 0.8 and Gamestate.score > 4 and total_timer > 20:
			zomb.type = 2 #gunner peeps
		elif randf_range(0, 1) > 0.8 and Gamestate.score > 8 and total_timer > 30:
			zomb.type = 2
		elif randf_range(0, 1) > 0.8 and Gamestate.score > 12 and total_timer > 40:
			zomb.type = 2
		#elif randf_range(0, 1) > 0.8 and Gamestate.score > 10 and total_timer > 40:
			#zomb.type = 4 #grenade peeps
		zombs.append(zomb)
		add_child(zomb)

func add_zombs_5():
	for i in 5:
		var zomb = ZOMB.instantiate()
		var pos = find_pos()
		zomb.position = pos
		zomb.turn_zomb_quiet()
		zombs.append(zomb)
		add_child(zomb)
