extends ActionPNJData
class_name ActionInteragirAutrePNJ

@export var nom_pnj_cible: String = ""
@export var nouveau_scenario: String = ""
@export var nouveau_chemin: String = "0"
@export var faire_parler_immediatement: bool = true

func executer(pnj: CharacterBody2D):
	await pnj.interagir_autre_pnj(nom_pnj_cible, nouveau_scenario, nouveau_chemin, faire_parler_immediatement)
