extends Node2D

var y_vel: float = -15
var type: int = 0

func _ready() -> void:
	if type == 1 or type == 2:
		scale.y = 1.95

func _physics_process(delta: float) -> void:
	if type == 0:
		$Ghost.visible = true
		y_vel += delta * -30
		position.y += y_vel * delta * 10
	else:
		if type == 1:
			$Zomb.visible = true
		elif type == 2:
			$King.visible = true
		scale.y = lerp(scale.y, 1.0, 1 - pow(0.01, delta))
		scale.x = 2 - scale.y
	modulate.a -= delta * 2.2
	if modulate.a <= 0:
		queue_free()
		
