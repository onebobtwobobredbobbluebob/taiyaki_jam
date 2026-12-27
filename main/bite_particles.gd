extends CPUParticles2D


func _ready() -> void:
	emitting = true
	finished.connect(done)

func _process(delta: float) -> void:
	pass

func done():
	queue_free()
