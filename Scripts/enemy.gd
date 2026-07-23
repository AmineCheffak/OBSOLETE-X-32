extends CharacterBody2D

@export var speed := 30
@export var helt := 200

func _ready():
	$AnimatedSprite2D.play("run")
	$Label.text = str(helt)

func _physics_process(delta):
	position.x -= speed * delta

func damage(amount):
	
	helt -= amount
	Globle.damge = Globle.damge + amount
	$Label.text = str(helt)

	if helt <= 0:
		queue_free()
		Globle.score = Globle.score + 1

func _on_area_2d_body_entered(body):
	if body.is_in_group("Bullets"):
		body.queue_free()
		damage(25)

func _on_head_body_entered(body):
	if body.is_in_group("Bullets"):
		body.queue_free()
		damage(75)
