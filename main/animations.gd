extends AnimatedSprite2D

var target_scale_y: float = 1
var last_frame: int = 0
var timer: float = 0
var last_timer: float = 0
var y_vel: float = 0
var y_scale_vel: float = 0
var moving: bool = false
var stopping: bool = true

func _ready() -> void:
	frame = 3


func _process(delta: float) -> void:
	if timer > 360:
		timer = fmod(timer, 360)
	if Input.is_action_just_pressed("bite"):
		play()
	if frame == 0 and last_frame == 3:
		y_scale_vel = -4	
	if frame == 2 and last_frame == 1:
		y_scale_vel = -12
	if frame == 1 and last_frame == 0:
		y_scale_vel = 5
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.0000000005, delta))
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.0000000005, delta))

	y_scale_vel = lerp(y_scale_vel, 0.0, 1 - pow(0.0000000005, delta))
	scale.y = target_scale_y
	scale.x = 2 - scale.y
	last_frame = frame
	rotation = sin(deg_to_rad(timer)) * 0.08
	position.y += y_vel * delta
	target_scale_y += y_scale_vel * delta
	if position.y >= 0:
		position.y = 0
		y_vel = 0
	else:
		y_vel += delta * 850
	if (timer >= 90 and last_timer < 90) or (timer>= 270 and last_timer < 270):
		y_vel = -80
	var t = 20
	if (timer >= t and last_timer < t) or (timer>=  t + 180 and last_timer < t + 180):
		y_scale_vel = -10
	
	if Input.is_action_just_pressed("move"):
		if stopping == false:
			stopping = true
		elif moving == false:
			stopping = false
			moving = true
	
		
	
	last_timer = timer
	if moving == true:
		timer += delta * 800
		if stopping == true:
			if (timer < last_timer) or (timer>= 180 and last_timer < 180):
				timer = 0
				moving = false
