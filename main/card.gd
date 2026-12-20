extends Area2D

var hovered: bool = false

func _ready() -> void:
	mouse_entered.connect(enter)
	mouse_exited.connect(exit)

func _process(delta: float) -> void:
	pass

func exit():
	
