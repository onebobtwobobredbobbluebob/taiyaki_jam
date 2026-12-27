extends AnimatedSprite2D

var zomb: bool = false

var target_scale_y: float = 1
var last_frame: int = 0
var timer: float = 0
var last_timer: float = 0
var y_vel: float = 0
var y_scale_vel: float = 0
var moving: bool = true
var stopping: bool = false
var last_flip: bool = false
var biting: bool = false
var after_biting: bool = false
var step_multiplier: float = 1
var sprint: float = 1
var speed: float = randf_range(0.9, 1.4)

func _ready() -> void:
	frame = 3
	animation_finished.connect(anim_done)
	if get_parent().type == 1:
		play("scared")
	elif get_parent().type == 2:
		play("military")
	elif get_parent().type == 4:
		play("cray")
	else:
		play("guy")


func _process(delta: float) -> void:
	if get_parent().king and Gamestate.cards[0]:
		if animation == "idle":
			play("idle_headband")
		if animation == "bite":
			var current_frame = get_frame()
			var current_progress = get_frame_progress()
			play("bite_headband")
			set_frame_and_progress(current_frame, current_progress)
	if timer > 360:
		timer = fmod(timer, 360)
	if zomb:
		if Input.is_action_just_pressed("bite"):
			stopping = true
			biting = true
		if frame == 0 and last_frame == 3:
			y_scale_vel = -4
		if frame == 2 and last_frame == 1:
			y_scale_vel = -25
			if Gamestate.camera.shake < 7.5:
				Gamestate.camera.shake += 2.5
		if frame == 1 and last_frame == 0:
			if Gamestate.cards[1]:
				get_parent().lunge()
			y_scale_vel = 6
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.0000000005, delta))
	target_scale_y = lerp(target_scale_y, 1.0, 1 - pow(0.0000000005, delta))

	y_scale_vel = lerp(y_scale_vel, 0.0, 1 - pow(0.0000000005, delta))
	scale.y = target_scale_y * 0.5
	scale.x = 1 - scale.y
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
		position.y = 0
		y_vel = -80
	var t = 20
	if (timer >= t and last_timer < t) or (timer>=  t + 180 and last_timer < t + 180):
		get_parent().hop()
		step_multiplier = randf_range(0.9, 1.1)
		if last_flip != flip_h:
			y_scale_vel += -30
		else:
			y_scale_vel += -10
		last_flip = flip_h
	
	#if Input.is_action_just_pressed("move"):
	#	if stopping == false:
	#		stopping = true
	#	elif moving == false:
	#		stopping = false
	#		moving = true
	
		
	
	last_timer = timer
	if moving == true:
		if zomb:
			timer += delta * 800 * step_multiplier * sprint * Gamestate.zomb_speed
		else:
			timer += delta * 800 * step_multiplier * sprint * speed
		if stopping == true:
			timer += delta * 800
			if (timer < last_timer) or (timer>= 180 and last_timer < 180):
				timer = 0
				moving = false
				if biting:
					if get_parent().king and Gamestate.cards[0]:
						play("bite_headband")
					else:
						play("bite")
					biting = false
					after_biting = true
func anim_done():
	if after_biting:
		stopping = false
		moving = true
		after_biting = false
