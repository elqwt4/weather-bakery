extends Area2D

@export var item_name: String = "item"
@export var picture: int = 0

var baker_near = false
var baker = null


func _ready():
	$Sprite2D.frame = picture

func _on_body_entered(body):
	if body is CharacterBody2D:
		baker_near = true
		baker = body
		print("Near ", item_name)

func _on_body_exited(body):
	if body is CharacterBody2D:
		baker_near = false
		baker = null
		print("Left ", item_name)

func _process(_delta):
	if baker_near and Input.is_action_just_pressed("interact"):
		if baker.held_item == "":
			baker.pick_up(item_name, picture)
		else:
			get_tree().call_group("hint", "say", "Hands full! Press Q to drop it.")
