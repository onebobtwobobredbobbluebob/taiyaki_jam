extends Node2D

var choosing_card: bool = false
var last_score: int = 0
var filter_temp: int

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
		if Gamestate.score > 3 and last_score <= 3:
			choosing_card = true
			$Node2D2/A.index = 0
			$Node2D2/B.index = 1
			$Node2D2/C.index = 2
		if Gamestate.score > 11 and last_score <= 11:
			choosing_card = true
			if Gamestate.cards[0]:
				$Node2D2/A.index = 3
				$Node2D2/B.index = 4
				$Node2D2/C.index = 5
			elif Gamestate.cards[1]:
				$Node2D2/A.index = 6
				$Node2D2/B.index = 7
				$Node2D2/C.index = 8
			else:
				$Node2D2/A.index = 9
				$Node2D2/B.index = 10
				$Node2D2/C.index = 11
	last_score = Gamestate.score

func resume():
	$Node2D.process_mode = Node.PROCESS_MODE_INHERIT

func choose_cards():
	var availible: Array[bool]
	var index = 0
	for i in Gamestate.cards:
		if i:
			availible.append_array(Gamestate.card_unlocks1[index])
		index += 0
	
	if availible.size() > 0:
		choosing_card = true
		var chosen_index: int = availible.pick_random()
		filter_temp = chosen_index
		availible.filter(filter_out(chosen_index))
		$Node2D2/A.index = chosen_index
		
		if availible.size() > 0:
			chosen_index = availible.pick_random()
			filter_temp = chosen_index
			$Node2D2/B.index = chosen_index
			
			if availible.size() > 0:
				chosen_index= availible.pick_random()
				filter_temp = chosen_index
				$Node2D2/C.index = chosen_index
			else:
				$Node2D2/C.index = 0
				$Node2D2/C.blank = true
		else:
			$Node2D2/B.index = 0
			$Node2D2/B.blank = true

func filter_out(value: int):
	if value == filter_temp:
		return false
	else:
		return true
