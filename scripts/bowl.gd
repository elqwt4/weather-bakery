extends Area2D

const INGREDIENTS = ["sun", "rain", "wind"]
var baker_near = false
var baker = null
var contents = []
@onready var sprite: Sprite2D = $Sprite2D


func _on_body_entered(body):
	if body is CharacterBody2D:
		baker_near= true
		baker = body
		print("Near bowl.")


func _on_body_exited(body):
	if body is CharacterBody2D:
		baker_near = false
		baker = null
		print("Left bowl.")

func _process(delta):
	if baker_near and Input.is_action_just_pressed("interact"):
		if baker.held_item in INGREDIENTS and contents.size() <2:
			contents.append(baker.held_item)
			sprite.frame +=1
			baker.empty_hands()
			$plop.play()
			print("Your bowl has ", contents)
		elif baker.held_item in INGREDIENTS and contents.size() >= 2:
			print("Bowl is full.")
		elif baker.held_item != "" and baker.held_item not in INGREDIENTS:
			print("You can't put the dough back here!")
		elif baker.held_item == "" and contents.size() <2:
			print("Bring an item to the bowl.")
		elif baker.held_item == "" and contents.size() >= 2:
			contents.sort()
			var mix = contents[0] + "+" + contents[1]
			baker.pick_up(mix, 3)
			contents.clear()
			sprite.frame = 0
			print("Picked up ", mix)
