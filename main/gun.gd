extends Sprite2D

var orig_x: float = -18.0
var rotation_vel: float = 0
var recoil_x: float = 0
var temp_x: float = 0
var orig_x2: float
var orig_offset: float
var orig_offset2: float

func _ready() -> void:
	orig_x2 = $AnimatedSprite2D.position.x
	orig_offset = offset.x
	orig_offset2 = $AnimatedSprite2D.offset.x

func _process(delta: float) -> void:
	$AnimatedSprite2D.flip_h =  get_parent().flip_h
	if get_parent().flip_h:
		position.x = (orig_x + temp_x) * -1
		scale.x = -1
	else:
		position.x = (orig_x + temp_x)
		scale.x = 1

	
	if Input.is_action_just_pressed("move"):
		fire()
	$AnimatedSprite2D.rotation += rotation_vel * delta
	rotation_vel -= delta * 70
	if $AnimatedSprite2D.rotation <= 0:
		$AnimatedSprite2D.rotation = 0
		rotation_vel = 0
	temp_x += recoil_x * delta
	recoil_x -= delta * 2000
	if temp_x <= 0:
		temp_x = 0
		recoil_x = 0

func fire():
	rotation_vel = 10
	recoil_x = 200
