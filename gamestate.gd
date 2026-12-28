extends Node
const CENTER = Vector2(640, 360)
var main
var camera
var real_zombs: Array[Zomb]
var score: int = 0
var cards: Array[bool] = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
var zomb_speed: float = 1
var spawner
var zomb_id: int = 0
var card_unlocks1: Array[Array] = [
	[3, 4, 5], 
	[6, 7, 8], 
	[9, 10, 11], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
	[], 
]

var card_desc: Array[String] = [
	"One specific zombie gains the ability to dash! <Press [Z] to dash>", 
	"Lunge at the enemies when you bite!", 
	"Gain a faster walking speed!", 
	
	"Dashing ability moves further!", 
	"Decreases dashing cooldown!", 
	"Makes the dashing zombie also walk faster!", 
	
	"Lunges further!", 
	"Bigger bite!", 
	"Quieter bite!", 
	
	"Speed boost when changing directions!", 
	"Even faster zombies!", 
	"+5 Existing zombies!", 

	"!", 
	"!", 
	
	"!", 
	"!", 
	"!", 
	"!", 
	"!", 
	"!", 
]
# 1 is gonna be king dash thingy
# 2 is gonna be bite-lunge
# 3 is gonna be faster speed

# 4 is gonna be king moves more
# 5 is gonna be king cooldowns less
# 6 is gonna be king moves even more
# 7 is gonna be 2 kings
# 8 is gonna be everyone lunges a tiny bit depending on how close they are to the king

# 9 is gonna be bite lunge further
# 10 is gonna be bite cooldown less
# 11 is gonna be bite lunge even further
# 12 is gonna be bigger and faster bites
# 13 is gonna be quieter bites

# 14 is gonna be even faster movement
# 15 is gonna be speed boost apon changing directions
# 16 is gonna be even faster movement
# 17 is gonna be that zombies who just bit someone gets 5 sec speed boost
# 18 is gonna be EVEN faster movement

# 19 is gonna be +3 existing zombies
# 20 is gonna be increased resistance to bullets
# 21 is gonna be ability to use simple firearms
# 22 is gonna be +5 existing zombies
# 23 is gonna be +10 existing zombies
# 24 is gonna be less knockback

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var temp_speed: float = 1
	if cards[2] == true:
		temp_speed += 0.2
	if cards[10] == true:
		temp_speed += 0.3
	if cards[11] == true:
		spawner.add_zombs_5()
		cards[11] = false
	
	zomb_speed = temp_speed
