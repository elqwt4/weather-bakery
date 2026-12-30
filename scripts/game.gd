extends Node2D

const DAYS = [
	{"frame": 0,
	"level" : 1,
	"wants": "sunny",
	"text": "Bunny: My laundry is soaked! Can you bake a bright day?",
	"happy": "Bunny: Yay, sunshine! My socks are warm and fluffy again!",
	"sad": "Bunny: Oh no... my laundry is still dripping."},
	{"frame": 3,
	"level" : 1,
	"wants": "rainbow",
	"text": "Frog: I'm painting a picture, but I need more colours! Can you fill the sky with them?",
	"happy": "Frog: Ribbit! Every colour at once! My painting is perfect!",
	"sad": "Frog: Aww... my painting still looks so plain."},
	{"frame": 6,
	"level" : 1,
	"wants": "snow",
	"text": "Fox: I got a new sled! Can you make the hills white and slippery?",
	"happy": "Fox: Wheee! Best sled ride ever!",
	"sad": "Fox: Oh... my sled won't slide in this weather."},
]

const LEVEL_DAYS = {1: 3, 2: 3, 3: 4}

var day = 0
var hearts =0
var total = 0

func _ready():
	show_day()

func show_day():
	var today = DAYS[day]
	$villager.frame = today["frame"]
	$UI/box/speech.text = today["text"]
	$UI/daylabel.text = "Level " + str(today["level"]) + "  Day " + str(day + 1)
	$UI/empty.size.x = LEVEL_DAYS[today["level"]] * 12
	$UI/full.size.x = hearts * 12

func react(weather):
	if not $daytimer.is_stopped(): return
	var today = DAYS[day]
	if weather == today["wants"]:
		hearts += 1
		total+=1
		$villager.frame = today["frame"] + 1
		$UI/box/speech.text = today["happy"]
	else:
		$villager.frame = today["frame"] + 2
		$UI/box/speech.text = today["sad"]
	print("Hearts: ", hearts)
	$UI/full.size.x = hearts * 12
	$daytimer.start()


func _on_daytimer_timeout():
	var old_level = DAYS[day]["level"]
	day += 1
	if day >= DAYS.size():
		$endscreen/result.text = "The village loved your weather!\nHearts: " + str(total) + "/" + str(DAYS.size())
		$endscreen.visible = true
		get_tree().paused = true
		return
	if DAYS[day]["level"] != old_level:
		hearts = 0
	show_day()


func _on_again_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/title.tscn")
