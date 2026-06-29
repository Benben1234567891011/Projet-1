extends BaseEtapeCinematique
class_name CineDeplacerPNJ

@export var nom_noeud_cible: String = ""
@export var position_cible: Vector2 = Vector2.ZERO
@export var vitesse: float = 64.0

func executer(manager: Node):
	await manager._etape_deplacer(nom_noeud_cible, position_cible, vitesse, false)
