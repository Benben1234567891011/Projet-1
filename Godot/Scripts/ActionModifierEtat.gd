extends ActionPNJData
class_name ActionModifierEtat

@export var cle: String = ""
@export var valeur: Variant = true

func executer(pnj):
	Global.set_etat(cle, valeur)
