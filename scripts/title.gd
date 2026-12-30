extends Node2D

func _on_start_pressed():
	$howto.visible = true

func _on_go_pressed():
	get_tree().change_scene_to_file("res://scenes/game.tscn")
