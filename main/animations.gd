extends AnimatedSprite2D

var target_scale_y: float = 1
var last_frame: int = 0
var timer: float = 0
var last_timer: float = 0
var y_vel: float = 0

func _ready() -> void:
	frame = 3


func _process(delta: float) -> void:
	if timer > 360:
		timer = fmod(timer, 360)
	if Input.is_action_just_pressed("bite"):
		play()
	if frame == 2 and last_frame == 1:
		target_scale_y = 0.8
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.00005, delta))
	if frame == 1 and last_frame == 0:
		target_scale_y = 1.05
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.00005, delta))
	scale.y = target_scale_y
	scale.x = 2 - scale.y
	last_frame = frame
	rotation = sin(deg_to_rad(timer)) * 0.08
	position.y += y_vel * delta
	if position.y >= 0:
		position.y = 0
		y_vel = 0
	else:
		y_vel += delta * 400
	if (timer >= 90 and last_timer < 90) or (timer>= 270 and last_timer < 270):
		y_vel = -50
	if (timer >= 30 and last_timer < 30) or (timer>= 210 and last_timer < 210):
		target_scale_y = 0.95
	
	last_timer = timer
	timer += delta * 400
