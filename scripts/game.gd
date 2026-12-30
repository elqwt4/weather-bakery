extends Node2D

const DAYS = [
	{"frame": 0, "wants": "sunny", "text": "Bunny: My laundry is soaked! Can you bake a bright day?"},
	{"frame": 3, "wants": "rainbow", "text": "Frog: I wanna cancel the picnic! I wish it was a rainy day."},
	{"frame": 6, "wants": "snow", "text": "Fox: I recently bought some kites. I wanna fly them with my friends today."},
]

var day = 0

func _ready():
	show_day()

func show_day():
	var today = DAYS[day]
	$villager.frame = today["frame"]
	$UI/box/speech.text = today["text"]
