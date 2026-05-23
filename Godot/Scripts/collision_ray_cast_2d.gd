extends RayCast2D

signal collision_detectee(est_bloque: bool)

@onready var input_noeud = get_node("../Input")

func _process(_delta: float) -> void:
	var est_bloque = false
	
	if input_noeud:
		var direction = input_noeud.input_vector
		if direction != Vector2.ZERO:
			target_position = direction * 32
			force_raycast_update()
			if is_colliding():
				est_bloque = true
		
	collision_detectee.emit(est_bloque)
