extends Sprite2D

var orig_x: float = -18.0
var rotation_vel: float = 0
var recoil_x: float = 0
var temp_x: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	flip_h =  get_parent().flip_h
	if get_parent().flip_h:
		position.x = (orig_x + temp_x) * -1
	else:
		position.x = (orig_x + temp_x)
	
	if Input.is_action_just_pressed("move"):
		fire()
	$AnimatedSprite2D.rotation += rotation_vel * delta
	rotation_vel -= delta * 70
	if $AnimatedSprite2D.rotation <= 0:
		$AnimatedSprite2D.rotation = 0
		rotation_vel = 0
	temp_x += recoil_x * delta
	recoil_x += delta * 7
	if temp_x >= 0:
		temp_x = 0
		recoil_x = 0

func fire():
	rotation_vel = 10
	recoil_x = -20
