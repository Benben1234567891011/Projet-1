extends BaseEtapeCinematique
class_name CineAnimationPNJ

@export var nom_noeud_cible: String = ""
@export var nom_animation: String

func executer(manager: Node):
	await manager._etape_jouer_animation(nom_noeud_cible, nom_animation, false)
