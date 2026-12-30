extends Area2D

signal weather_baked(weather)

var dough=""
var baker_near=false
var baker=null


@onready var oven_png: Sprite2D = $oven_png
@onready var baketimer: Timer = $baketimer

func _on_body_entered(body):
	baker_near=true
	if body is CharacterBody2D:
		baker = body
		print("Near oven")


func _on_body_exited(body):
	baker_near=false
	if body is CharacterBody2D:
		baker=null
		print("Left oven")

func _process(_delta):
	if baker_near and Input.is_action_just_pressed("interact"):
		if "+" in baker.held_item and dough == "":
			dough = baker.held_item
			oven_png.frame = 1
			baker.empty_hands()
			print("Baking ", dough)
			baketimer.start()
			get_tree().call_group("clock", "stop")
			get_tree().call_group("tutorial", "did", "oven")
			$ovenstart.play()
const RECIPES = {
	"rain+sun" : "rainbow",
	"sun+sun" : "sunny",
	"rain+rain" : "rain",
	"wind+wind" : "windy",
	"sun+wind" : "breeze",
	"rain+wind" : "snow"
}



func _on_baketimer_timeout() -> void:
	var weather = RECIPES[dough]
	weather_baked.emit(weather)
	$ovendone.play()
	print("Your ",weather," weather is ready.")
	oven_png.frame = 0
	dough = ""
