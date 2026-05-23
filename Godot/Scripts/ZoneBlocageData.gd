extends Resource
class_name ZoneBlocageData

@export var position: Vector2 = Vector2.ZERO # en cases
@export var taille: Vector2 = Vector2(1, 1) # en cases
@export_enum("haut", "bas", "gauche", "droite") var direction_recul: String = "bas"
