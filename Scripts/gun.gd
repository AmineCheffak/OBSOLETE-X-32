extends CharacterBody2D

@onready var bulled = preload("res://Scene/bullet.tscn")

func _physics_process(delta):

	var dir = get_global_mouse_position() - global_position
	var angle = dir.angle()


	rotation = clamp(angle, deg_to_rad(-45), deg_to_rad(45))

	if Input.is_action_just_pressed("fire"):
		var new_bulled = bulled.instantiate()
		new_bulled.global_position = $Gun_tip.global_position
		new_bulled.apply_impulse(Vector2(2500, 0).rotated(rotation), Vector2.ZERO)
		get_tree().root.add_child(new_bulled)

	move_and_slide()
