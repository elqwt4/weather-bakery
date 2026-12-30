extends Label

func say(message):
	text = message
	visible = true
	$hidetimer.start()

func _on_hidetimer_timeout():
	visible = false
