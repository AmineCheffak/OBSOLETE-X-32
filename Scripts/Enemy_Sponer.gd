extends Node2D

@onready var enemy = preload("res://Scene/enemy.tscn")

func  _ready():
	randomize()

	
func add_Enemy():
	var new_enemy = enemy.instantiate()

	new_enemy.position.x = randi() % 1700 + 1280
	new_enemy.position.y = randi() % 530 + 100
	
	self.add_child(new_enemy)
	


func _on_timer_timeout():
	add_Enemy()
	if $Timer.wait_time >= 0.6:
		$Timer.wait_time *= 0.98

