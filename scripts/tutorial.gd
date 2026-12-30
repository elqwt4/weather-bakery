extends Panel

const SAVE = "user://tutorial_done"
const STEPS = [
	{"tip": "Walk to the sun and press E", "needs": "pickup"},
	{"tip": "Put it in the bowl with E", "needs": "bowl"},
	{"tip": "Add a second sun the same way", "needs": "bowl"},
	{"tip": "Press E to take the dough", "needs": "dough"},
	{"tip": "Bake it in the oven with E", "needs": "oven"},
]
var step = 0

func _ready():
	if FileAccess.file_exists(SAVE):
		visible = false
	else:
		show_step()

func show_step():
	$tip.text = STEPS[step]["tip"]

func finish():
	visible = false
	FileAccess.open(SAVE, FileAccess.WRITE)

func _on_skip_pressed():
	finish()

func did(action):
	if step < STEPS.size() and visible and action == STEPS[step]["needs"]:
		step += 1
		if step >= STEPS.size():
			$tip.text = "Tutorial completed. Happy baking!"
			$skip.visible = false
			await get_tree().create_timer(3).timeout
			finish()
		else:
			show_step()
