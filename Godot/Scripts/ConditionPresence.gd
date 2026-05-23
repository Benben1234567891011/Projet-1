extends Resource
class_name ConditionPresence

@export var cle_etat: String = ""
@export var valeur_attendue: bool = true
@export_enum("CACHER", "SUPPRIMER", "DEPLACER") var action: String = "CACHER"
@export var position_cible: Vector2 = Vector2.ZERO

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
