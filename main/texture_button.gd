extends TextureButton

var scale_thing: float = 1
var target_scale_y: float = 1
var scale_y: float = 1
var y_scale_vel: float = 0
var timer: float = -1
var index: int


func _ready() -> void:
	pressed.connect(press)

func _process(delta: float) -> void:
	$Label.text = Gamestate.card_desc[index]
	if is_hovered():
		scale_thing += 0.6 * delta
	scale_thing = lerp(scale_thing, 1.0, 1 - pow(0.00005, delta))
	scale = Vector2(2 - scale_y, scale_y) * scale_thing
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.000005, delta))
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.000005, delta))
	target_scale_y += y_scale_vel * delta
	y_scale_vel = lerp(y_scale_vel, 0.0, 1 - pow(0.00005, delta))
	scale_y = target_scale_y

func press():
	get_parent().start_game = true
	Gamestate.camera.shake += 10
	y_scale_vel += -7
	timer = 7
