extends Node2D

var choosing_card: bool = false
var last_score: int = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if choosing_card:
		$Node2D2.visible = true
		$Node2D.process_mode = Node.PROCESS_MODE_DISABLED
	else:
		$Node2D2.visible = false
		$Node2D2.modulate.a = 1
		if Input.is_action_just_pressed("pause"):
			if $Node2D.process_mode == Node.PROCESS_MODE_DISABLED:
				$Node2D.process_mode = Node.PROCESS_MODE_INHERIT
			else:
				$Node2D.process_mode = Node.PROCESS_MODE_DISABLED
	if Gamestate.score > last_score:
		if Gamestate.score > 3:
			choosing_card = true
func resume():
	$Node2D.process_mode = Node.PROCESS_MODE_INHERIT
