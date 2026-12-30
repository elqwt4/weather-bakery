extends Sprite2D

const VIEWS = {
	"sunny" : 1,
	"rain" : 2,
	"windy" : 3,
	"rainbow" : 4,
	"breeze" : 5,
	"snow" : 6
}

func show_weather(weather):
	frame_coords.y = VIEWS[weather]

func _on_anitimer_timeout():
	frame_coords.x = (frame_coords.x + 1) % 4
