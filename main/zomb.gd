extends Area2D

class_name Zomb

var zomb: bool = false

var y_vel: float = 0
var x_vel: float = 0
var target: Vector2

func _ready() -> void:
	target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
	target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)

func _physics_process(delta: float) -> void:
	y_vel = y_vel * 0.7
	x_vel = x_vel * 0.7
	position += Vector2(x_vel, y_vel)
	

func hop():
	var vect
	if zomb:
		vect = position.direction_to(get_global_mouse_position()) * 5 * randf_range(0.9, 1.1)
	else:
		vect = position.direction_to(target) * 5 * randf_range(0.9, 1.1)
		if position.distance_to(target) < 30:
			target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
			target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
	x_vel = vect.x * randf_range(0.9, 1.1)
	$Animations.flip_h = x_vel > 0
	y_vel = vect.y * randf_range(0.9, 1.1)
