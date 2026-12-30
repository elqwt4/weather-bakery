extends CharacterBody2D

const SPEED = 80.0

@onready var sprite = $AnimatedSprite2D
@onready var item: Sprite2D = $HeldItem

func _physics_process(_delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * SPEED
	move_and_slide()

	if direction.x > 0:
		sprite.play("walk_side")
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.play("walk_side")
		sprite.flip_h = true
	elif direction.y > 0:
		sprite.play("walk_down")
	elif direction.y < 0:
		sprite.play("walk_up")
	else:
		sprite.play("idle")
		
var held_item = ""
func pick_up(new_item, new_picture):
	held_item= new_item
	item.frame= new_picture
	item.visible= true
	$pickup.play()

func empty_hands():
	held_item= ""
	item.visible= false

func _process(delta):
	if held_item != "" and Input.is_action_just_pressed("drop"):
		empty_hands()
		$drop.play()
