extends Node2D


func _physics_process(delta):
	$UI/Label.text = str(Globle.score)


func _on_area_2d_body_entered(body):
	if body.is_in_group("Enemy"):
		get_tree().change_scene_to_file("res://Scene/Lost.tscn")
