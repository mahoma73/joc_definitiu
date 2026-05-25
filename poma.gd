extends CharacterBody2D
var direccio: Vector2 = Vector2(0,0)
var velocitat: float = 800

func _physics_process(delta: float) -> void:
	direccio = Vector2(0, 0)
	direccio = Input.get_vector("esquerra", "dreta", "amunt", "avall")
	position += velocitat*direccio.normalized()*delta
	move_and_slide()
	
func _on_area_2d_body_entered(body):
	if body.name == "bomba":
		# get tree és per dir al codi: això és per al cap de funcionament de la escena
		get_tree().quit()
