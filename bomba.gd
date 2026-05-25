extends CharacterBody2D

var velocitat = Vector2(400, 400)

func _physics_process(delta):
	var xoc = move_and_collide(velocitat * delta)
	if xoc:
		velocitat = velocitat.bounce(xoc.get_normal())
	move_and_slide()
