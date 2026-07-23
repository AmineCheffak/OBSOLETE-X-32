extends Control


func _ready():
	$Score.text = str(Globle.score)

func _on_play_pressed():
	get_tree().change_scene_to_file("res://Scene/word.tscn")


func _on_exit_pressed():
	get_tree().quit()
