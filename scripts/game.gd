extends Node2D

const DAYS = [
	{"frame": 0,
	"level" : 1,
	"wants": "sunny",
	"text": "Villager: My laundry is soaked! Can you bake a bright day?",
	"happy": "Villager: Yay, sunshine! My socks are warm and fluffy again!",
	"sad": "Villager: Oh no... my laundry is still dripping."},
	{"frame": 3,
	"level" : 1,
	"wants": "rainbow",
	"text": "Villager: I'm painting a picture, but I need more colours! Can you fill the sky with them?",
	"happy": "Villager: Ribbit! Every colour at once! My painting is perfect!",
	"sad": "Villager: Aww... my painting still looks so plain."},
	{"frame": 6,
	"level" : 1,
	"wants": "snow",
	"text": "Villager: I got a new sled! Can you make the hills white and slippery?",
	"happy": "Villager: Wheee! Best sled ride ever!",
	"sad": "Villager: Oh... my sled won't slide in this weather."},
	{"level": 2, "frame": 0, "wants": "windy",
	"text": "Villager: It has no hands, but it slams my door. Bake me that!",
	"happy": "Villager: Whoosh! There goes my door! And my hat!",
	"sad": "Villager: Hmm... my door hasn't moved at all."},
	{"level": 2, "frame": 3, "wants": "rainbow",
	"text": "Villager: I want a bridge with seven stripes that nobody can walk on.",
	"happy": "Villager: Ribbit! All seven stripes! I counted twice!",
	"sad": "Villager: I looked everywhere... no bridge."},
	{"level": 2, "frame": 6, "wants": "breeze",
	"text": "Villager: I want a sunny nap, but I get too hot! Cool me down, but keep me dry.",
	"happy": "Villager: Ahh... warm sun, cool air. Zzz...",
	"sad": "Villager: I can't nap in this... I want to be warm and cool!"},
	{"level": 3, "frame": 3, "wants": "rain",
	"text": "Villager: It falls all day and never gets hurt. It taps my roof, then runs.",
	"happy": "Villager: Tap tap tap! My favourite song!",
	"sad": "Villager: My roof is so quiet... nobody is tapping."},
	{"level": 3, "frame": 0, "wants": "sunny",
	"text": "Villager: I want my shadow to come out and play. He hates clouds and gusts.",
	"happy": "Villager: There he is! He copies everything I do!",
	"sad": "Villager: My shadow is still hiding from me..."},
	{"level": 3, "frame": 6, "wants": "snow",
	"text": "Villager: I want a blanket nobody sewed. It's quiet, and it vanishes in my paw.",
	"happy": "Villager: The whole village is tucked in! So soft!",
	"sad": "Villager: This isn't my blanket..."},
	{"level": 3, "frame": 3, "wants": "rainbow",
	"text": "Villager: One friend makes me squint, one makes me soggy. Let them hug!",
	"happy": "Villager: They hugged! And look what they made!",
	"sad": "Villager: Oh... my two friends didn't get to hug."},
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
	speak(today["text"])
	$UI/daylabel.text = "Level " + str(today["level"]) + "  Day " + str(day + 1)
	$UI/empty.size.x = LEVEL_DAYS[today["level"]] * 12
	$UI/full.size.x = hearts * 12
	if not $UI/tutorial.visible:
		$clock.start(60)

func react(weather):
	if not $daytimer.is_stopped(): return
	var today = DAYS[day]
	if weather == today["wants"]:
		hearts += 1
		total+=1
		$villager.frame = today["frame"] + 1
		speak(today["happy"])
		$happy.play()
	else:
		$villager.frame = today["frame"] + 2
		speak(today["sad"])
		$sad.play()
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
	Music.get_node("click").play()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/title.tscn")
	
func _process(_delta):
	if Input.is_action_just_pressed("recipes"):
		$book.play()
		$UI/recipes.visible = not $UI/recipes.visible
	$UI/timelabel.visible = not $clock.is_stopped()
	$UI/timelabel.text = "Time " + str(ceili($clock.time_left))

func _on_clock_timeout():
	get_tree().call_group("hint", "say", "Time's up!")
	react("nothing")

func speak(words):
	$UI/box/speech.text = words
	$UI/box/speech.visible_ratio = 0
	create_tween().tween_property($UI/box/speech, "visible_ratio", 1, 0.8)
	$talk.play()
