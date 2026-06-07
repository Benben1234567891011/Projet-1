extends Resource
class_name ActionPNJData

@export_group("Interface pendant l'action")
@export var cacher_boite_message: bool = false
@export var modifier_le_texte: bool = false
@export_multiline var nouveau_texte: String = ""

func executer(pnj: CharacterBody2D):
	pass
