extends Area2D

var hovered: bool = false
var scale_thing: float = 1
var target_scale_y: float = 1
var scale_y: float = 1
var y_scale_vel: float = 0
var timer: float = -1
var index: int
var blank: bool = false


func _ready() -> void:
	mouse_entered.connect(enter)
	mouse_exited.connect(exit)

func _process(delta: float) -> void:
	if blank:
		$Label.text = "hello, plz choose a diff card ty berry muchos!"
		hovered = false
	else:
		$Label.text = Gamestate.card_desc[index]
		if hovered:
			scale_thing += 0.6 * delta
		scale_thing = lerp(scale_thing, 1.0, 1 - pow(0.00005, delta))
		scale = Vector2(2 - scale_y, scale_y) * scale_thing
		target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.000005, delta))
		target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.000005, delta))
		target_scale_y += y_scale_vel * delta
		y_scale_vel = lerp(y_scale_vel, 0.0, 1 - pow(0.00005, delta))
		scale_y = target_scale_y
		if get_parent().card_chosen:
			hovered = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed == true and hovered == true:
			press()

func exit():
	hovered = false

func enter():
	if get_parent().card_chosen == false:
		hovered = true

func press():
	if not blank:
		get_parent().card_chosen = true
		Gamestate.cards[index] = true
		Gamestate.camera.shake += 10
		y_scale_vel += -7
		timer = 7
