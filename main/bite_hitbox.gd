extends Area2D

class_name Bite

const BITE_PARTICLES = preload("uid://te2plg7ifmqd")

var orig_x: float = -14.0
var orig_x2: float = -35.0

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if get_parent().flip_h:
		$CollisionShape2D.position.x = orig_x * -1
		$CPUParticles2D.position.x = orig_x2 * -1
	else:
		$CollisionShape2D.position.x = orig_x
		$CPUParticles2D.position.x = orig_x2
	if Gamestate.cards[7]:
		$CollisionShape2D.shape.radius = 40.0
		$CollisionShape2D.shape.height = 150.0

func particles():
	var thing = BITE_PARTICLES.instantiate()
	if get_parent().flip_h:
		thing.direction.x = 1
	$CPUParticles2D.add_child(thing)
