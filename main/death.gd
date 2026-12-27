extends Node2D

var y_vel: float = -10

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	y_vel += delta * -40
	position.y += y_vel * delta * 10
	modulate.a -= delta * 2
	if modulate.a <= 0:
		queue_free()
