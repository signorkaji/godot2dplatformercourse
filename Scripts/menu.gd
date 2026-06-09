extends Control

func _on_play_button_pressed():
	PlayerStats.score = 0
	PlayerStats.health=5
	get_tree().change_scene_to_file("res://Scenes/level_0.tscn")

func _on_quit_button_pressed():
	get_tree().quit()
