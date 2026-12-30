extends Node2D

func _on_start_pressed():
	Music.get_node("click").play()
	$howto.visible = true

func _on_go_pressed():
	Music.get_node("click").play()
	get_tree().change_scene_to_file("res://scenes/game.tscn")
