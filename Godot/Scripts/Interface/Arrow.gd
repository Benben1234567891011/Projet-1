extends Sprite2D

var position_depart: Vector2 = Vector2.ZERO
@export var deplacement_x: float = 24.0
@export var deplacement_y: float = 0.0
@export var duree: float = 1.0

func _ready() -> void:
	position_depart = position
	var tween = create_tween()
	tween.tween_property(self, "position", Vector2(position_depart.x + deplacement_x, position_depart.y + deplacement_y), duree)
	tween.tween_property(self, "position", position_depart, duree)
	tween.set_loops()
	tween.play()
