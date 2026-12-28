extends RigidBody2D

class_name Zomb

const DEATH_PARTICLES = preload("uid://d4jpfd1uahclm")
const SHOT_PARTICLE = preload("uid://che8ktlqar0fm")
const DEATH = preload("uid://dymjxssw1hvmp")
const DASH_PARTICLE = preload("uid://dxda05nnbrw4x")

var type: int = 0

var zomb: bool = false
var goal: int = randi_range(0, 1)
var timer: int = 0
var death: bool = false
var flee: bool = false
var timer2: float = 0
var king: bool = false
var king_dash: bool = false
var king_dash_cool: int = 0
var shoot: bool = false
var peudo_aim: Vector2 = Vector2(1, 0)
var real_aim: Vector2 = Vector2(1, 0)
var old_flipped: bool = false

var y_vel: float = 0
var x_vel: float = 0
var y_vel2: float = 0
var x_vel2: float = 0
var speed: float = randf_range(4.5, 7)
var target: Vector2
var bite_box
var vision_box
var vision_box2
var vision_box3
var vision_box4
var hurt_box


func _ready() -> void:
	if type == 2:
		if Gamestate.real_zombs.size() > 0:
			target = Gamestate.real_zombs[0].position
	elif type == 4:
		if Gamestate.real_zombs.size() > 0:
			target = Gamestate.real_zombs[-1].position
	else:
		target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
		target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
	bite_box = $Animations/Area2D
	vision_box = $Animations/Area2D2
	vision_box2 = $Animations/Area2D3
	vision_box3 = $Animations/Area2D4
	vision_box4 = $Animations/Area2D5
	hurt_box = $HurtBox
	if type == 1:
		$HurtBox.set_collision_mask_value(2, true)
		$Animations.speed *= 0.8
		speed *= 0.8
	peudo_aim = position + Vector2(999, -60)
	real_aim = position + Vector2(999, -60)

func _physics_process(delta: float) -> void:
	if type == 2 and not zomb:
		timer2 += delta
		if timer2 > 2:
			timer2 = fmod(timer2, 2)
			if Gamestate.real_zombs.size() > 0:
				target = Gamestate.real_zombs[0].position
			else:
				type = 3
				target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
				target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
				$Animations.stopping = false
				$Animations.moving = true
			if position.distance_to(target) > 260:
				$Animations.stopping = false
				$Animations.moving = true
			else:
				if Gamestate.real_zombs.size() > 0:
					target = Gamestate.real_zombs[0].position
				if $Animations.moving == false:
					$Animations/Sprite2D.fire()
			$Animations.flip_h = (position.direction_to(target) * speed * randf_range(0.9, 1.1)).x > 0
		if position.distance_to(target) <= 260 and Gamestate.real_zombs.size() > 0:
			if $Animations.moving == false:
				$Animations.flip_h = (global_position - real_aim).x < 0
				if Gamestate.real_zombs.size() > 0:
					peudo_aim = Gamestate.real_zombs[0].position + Vector2(0, -60)
		elif position.distance_to(target) > 260:
			if $Animations.flip_h:
				peudo_aim = position + Vector2(999, -60)
			else:
				peudo_aim = position + Vector2(-999, -60)
		real_aim = lerp(real_aim, peudo_aim, 1 - pow(0.05, delta))
		$Animations/Sprite2D.aim(real_aim)
	
	if zomb and Gamestate.cards[9]:
		if $Animations.flip_h != old_flipped:
			lunge2()
	
	old_flipped = $Animations.flip_h
	y_vel = y_vel * 0.9
	x_vel = x_vel * 0.9
	y_vel2 = y_vel2 * 0.9
	x_vel2 = x_vel2 * 0.9
	position += Vector2(x_vel, y_vel) * delta * 30
	position += Vector2(x_vel2, y_vel2) * delta * 30

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("move"):
		if king and Gamestate.cards[0]:
			king_dash = true
	$Sprite2D2.flipped = $Animations.flip_h
	$Sprite2D2.position.x = $Animations.rotation_degrees * 0.2
	$Sprite2D2.scale_factor = 0.56 + 0.02 * $Animations.position.y
	$Animations.zomb = zomb
	$Animations/Area2D/CollisionShape2D.disabled = $Animations.frame != 2
	$Animations/Area2D2/CollisionShape2D.disabled = $Animations.frame != 2
	$Animations/Area2D3/CollisionShape2D.disabled = $Animations.frame != 2 or $Animations/Area2D/CPUParticles2D.get_child_count() == 0
	$Animations/Area2D4/CollisionShape2D.disabled = $Animations.frame != 2
	$Animations/Area2D5/CollisionShape2D.disabled = not zomb
	for item in $HurtBox.get_overlapping_areas():
		if item is Bite:
			if item != bite_box:
				if not zomb:
					item.particles()
					turn_zomb()
	if not zomb and not type == 2 and not type == 4:
		for item in $HurtBox.get_overlapping_areas():
			if item is Vision:
				if item != vision_box and item != vision_box2 and item != vision_box3 and item != vision_box4:
					if not zomb:
						turn_flee(item.global_position)

func find_pos() -> Vector2:
	var pos
	var mode: int = randi_range(1, 4)
	if mode == 1:
		pos = Vector2(Gamestate.CENTER.x + 80, randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y))
	elif mode == 2:
		pos = Vector2(-(Gamestate.CENTER.x + 80), randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y))
	elif mode == 3:
		pos = Vector2(randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x), Gamestate.CENTER.y + 80)
	else:
		pos = Vector2(randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x), -(Gamestate.CENTER.y + 80))
	return pos

func hop():
	var vect
	if zomb:
		vect = position.direction_to(get_global_mouse_position()) * 5 * randf_range(0.7, 0.8) * Gamestate.zomb_speed
		if king and Gamestate.cards[0] and Gamestate.cards[5]:
			vect *= 1.8
		if Gamestate.cards[11]:
			for item in $Animations/Area2D7.get_overlapping_areas():
				if item is HurtBox:
					if item != hurt_box:
						if not item.get_parent().zomb:
							vect *= 1.6
				
		if king_dash:
			if king_dash_cool <= 0 or (Gamestate.cards[4] and king_dash_cool <= 2):
				vect = position.direction_to(get_global_mouse_position()) * 40 * randf_range(0.7, 0.8)
				if Gamestate.cards[3]:
					vect *= 2
				$Animations.y_scale_vel -= 50
				var particles = DASH_PARTICLE.instantiate()
				add_child(particles)
				king_dash = false
				king_dash_cool = 4
		if not king_dash_cool <= 0:
			if king_dash:
				$Animations.y_scale_vel -= 10
				king_dash = false
			king_dash_cool -= 1
	else:
		vect = position.direction_to(target) * speed * randf_range(0.7, 0.8)
		if type == 2:
			if Gamestate.real_zombs.size() > 0:
				target = Gamestate.real_zombs[0].position
			else:
				type = 3
				target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
				target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
			if position.distance_to(target) < 200:
				$Animations.stopping = true
			elif position.distance_to(target) > 260:
				$Animations.stopping = false
				$Animations.moving = true
		elif type == 4:
			if Gamestate.real_zombs.size() > 0:
				if is_instance_valid(Gamestate.real_zombs[-1]):
					target = Gamestate.real_zombs[-1].position
				else:
					target = Gamestate.real_zombs[0].position
			else:
				type = 3
				target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
				target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
			if position.distance_to(target) < 200:
				vect *= 1.8
			if position.distance_to(target) < 30:
				explode()
			else:
				for item in $Animations/Area2D8.get_overlapping_areas():
					if item is HurtBox:
						if item != hurt_box:
							if item.get_parent().zomb:
								explode()
				
		else:
			if position.distance_to(target) < 30:
				if death:
					queue_free()
				if type == 2:
					if Gamestate.real_zombs.size() > 0:
						target = Gamestate.real_zombs[0].position
				else:
					if timer >= goal:
						target = find_pos()
						death = true
					else:
						target.x = randf_range(-Gamestate.CENTER.x, Gamestate.CENTER.x)
						target.y = randf_range(-Gamestate.CENTER.y, Gamestate.CENTER.y)
						timer += 1
	
	x_vel = vect.x * randf_range(0.9, 1.1)
	$Animations.flip_h = x_vel > 0
	y_vel = vect.y * randf_range(0.9, 1.1)
	
	if type == 3:
		if Gamestate.real_zombs.size() > 0:
			type = 2

func turn_zomb():
	turn_zomb_quiet()
	var ghost = DEATH.instantiate()
	ghost.position = position
	ghost.type = 0
	add_sibling(ghost)
	$Animations.y_scale_vel = -140
	if Gamestate.camera.shake > 25:
		Gamestate.camera.shake += 2
	elif Gamestate.camera.shake > 15:
		Gamestate.camera.shake += 5
	else:
		Gamestate.camera.shake += 10

func turn_flee(from: Vector2):
	if not flee:
		flee = true
		if type == 1:
			$Animations.play("very_scared_blue")
		else:
			$Animations.play("very_scared")
		$Animations.y_scale_vel = -110
		if type == 1:
			$Animations.speed *= 1.40
			speed *= 3
		else:
			$Animations.speed *= 1.29
			speed *= 1.8
		var vect_to = from.direction_to(global_position)
		target = position + vect_to * 2000
		death = true

func turn_zomb_quiet():
	$Label.text = str(Gamestate.zomb_id)
	Gamestate.zomb_id += 1
	if zomb == false:
		zomb = true
		Gamestate.score += 1
		$Animations.moving = true
		$Animations.stopping = false
		#print("new zomb! " + "old count: " + str(Gamestate.real_zombs.size()) + " id: " + $Label.text)
		Gamestate.real_zombs.append(self)
		if Gamestate.real_zombs.size() == 0:
			king = true
		if king and Gamestate.cards[0]:
			$Animations.play("idle_headband")
		else:
			$Animations.play("idle")
		#print("new count: " + str(Gamestate.real_zombs.size()))

func zomb_die():
	$Animations.y_scale_vel = -110
	#print("shot! " + "old count: " + str(Gamestate.real_zombs.size()) + " id: " + $Label.text)
	Gamestate.real_zombs.remove_at(Gamestate.real_zombs.find(self))
	#print("new count: " + str(Gamestate.real_zombs.size()))
	if king:
		if Gamestate.real_zombs.size() > 0:
			Gamestate.real_zombs[0].king = true
	var thing = DEATH_PARTICLES.instantiate()
	thing.position = position
	add_sibling(thing)
	
	var ghost = DEATH.instantiate()
	ghost.position = position
	if king and Gamestate.cards[0]:
		ghost.type = 2
	else:
		ghost.type = 1
	add_sibling(ghost)
	
	$AudioStreamPlayer2D.pitch_scale = randf_range(0.8, 1.2)
	$AudioStreamPlayer2D.play()
	
	Gamestate.camera.shake += 20

func shot(from: Vector2):
	if not shoot:
		shoot = true
		zomb_die()
		
		var other_thing = SHOT_PARTICLE.instantiate()
		other_thing.position = position
		other_thing.position.y += -37
		other_thing.direction = global_position - from
		add_sibling(other_thing)
		
		queue_free()

func lunge():
	var vect = position.direction_to(get_global_mouse_position()) * 5 * randf_range(0.9, 1.1) * Gamestate.zomb_speed
	vect *= 2.4
	
	if Gamestate.cards[6]:
		vect *= 1.8
	x_vel = vect.x * randf_range(0.9, 1.1)
	$Animations.flip_h = x_vel > 0
	y_vel = vect.y * randf_range(0.9, 1.1)

func lunge2():
	var vect = position.direction_to(get_global_mouse_position()) * 5 * randf_range(0.9, 1.1) * Gamestate.zomb_speed
	vect *= 1.7
	x_vel = vect.x * randf_range(0.9, 1.1)
	$Animations.flip_h = x_vel > 0
	y_vel = vect.y * randf_range(0.9, 1.1)

func explode():
	if type == 4 and not zomb:
		$Animations/Area2D6.explode()

func get_exploded(from: Vector2):
	if not shoot:
		shoot = true
		print("eawfeaw")
		if zomb:
			zomb_die()
		queue_free()
