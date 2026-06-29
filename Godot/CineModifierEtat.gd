extends BaseEtapeCinematique
class_name CineModifierEtat

@export var cle_etat: String = ""
@export var valeur_etat: Variant

func executer(manager: Node):
	await manager._etape_modifier_etat(cle_etat, valeur_etat)
