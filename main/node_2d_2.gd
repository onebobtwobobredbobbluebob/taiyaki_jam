extends Node2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if $Node2D.process_mode == Node.PROCESS_MODE_DISABLED:
			$Node2D.process_mode = Node.PROCESS_MODE_INHERIT
		else:
			$Node2D.process_mode = Node.PROCESS_MODE_DISABLED
