extends ActionPNJData
class_name ActionModifierEtat

@export var cle: String = ""
@export var valeur: Variant

func executer(pnj: CharacterBody2D):
	await Global.set_etat(cle, valeur)
	print("💾 [GLOBAL] Variable '", cle, "' mise à jour : ", valeur)
