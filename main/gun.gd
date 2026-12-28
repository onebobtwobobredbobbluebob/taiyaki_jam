extends Sprite2D

var orig_x: float = -18.0
var rotation_vel: float = 0
var recoil_x: float = 0
var temp_x: float = 0
var orig_x2: float
var orig_offset: float
var orig_offset2: float
var fire_timer = 10

func _ready() -> void:
	orig_x2 = $AnimatedSprite2D.position.x
	orig_offset = offset.x
	orig_offset2 = $AnimatedSprite2D.offset.x

func _process(delta: float) -> void:
	if not get_parent().get_parent().zomb and (get_parent().get_parent().type == 2 or get_parent().get_parent().type == 3):
		visible = true
		if get_parent().flip_h:
			position.x = (orig_x + temp_x) * -1
			scale.x = -1
		else:
			position.x = (orig_x + temp_x)
			scale.x = 1

		
		#if Input.is_action_just_pressed("move"):
			#fire()
		$AnimatedSprite2D.rotation += rotation_vel * delta
		rotation_vel -= delta * 70
		if $AnimatedSprite2D.rotation <= 0:
			$AnimatedSprite2D.rotation = 0
			rotation_vel = 0
		temp_x = recoil_x
		recoil_x = lerp(recoil_x, 0.0, 1 - pow(0.0005, delta))
		rotation  = lerp_angle(rotation, 0.0, 1 - pow(0.0005, delta))
		if recoil_x > 10:
			$AnimatedSprite2D.play("ak47_firing")
		else:
			$AnimatedSprite2D.play("ak47")
		if fire_timer < 5 and fire_timer > 0:
			fire_timer -= delta
		elif fire_timer <= 0:
			acc_fire()
			fire_timer = 10
	else:
		visible = false

func fire():
	fire_timer = 0.4

func acc_fire():
	$Area2D.shoot()
	rotation_vel = 5
	recoil_x = 20
	sin(rotation)
	get_parent().y_scale_vel = 20
	if get_parent().flip_h:
		get_parent().get_parent().x_vel += cos(rotation) * -10
		get_parent().get_parent().y_vel += sin(rotation) * -10
	else:
		get_parent().get_parent().x_vel += cos(rotation) * 10
		get_parent().get_parent().y_vel += sin(rotation) * 10

func aim(to: Vector2):
	rotation = (global_position.angle_to_point(to)) + int(not get_parent().flip_h) * PI
