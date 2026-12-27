extends Node2D

const WORLD = preload("uid://8r2vtcliq15v")
var world: Node2D = null
var game_started: bool = false

func _ready() -> void:
	Gamestate.main = self

func _process(delta: float) -> void:
	pass

func start_game():
	if not game_started:
		game_started = true
		Gamestate.real_zombs.clear()
		Gamestate.score = 0
		Gamestate.cards = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
		Gamestate.zomb_id = 0
		var thing = WORLD.instantiate()
		world = thing
		add_child(thing)

func end_game():
	if is_instance_valid(world):
		world.queue_free()
	game_started = false
	$Node2D.visible = true
	$Node2D.timer = 0
