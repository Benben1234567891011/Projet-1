extends ActionPNJData
class_name ActionSaisie

@export_enum("etat_jeu", "fiche_personnage") var emplacement: String = "etat_jeu"
@export var nom_variable: String = ""
@export var longueur_min: int = 3
@export var longueur_max: int = 10

func executer(pnj: CharacterBody2D):
	await pnj._saisie_texte(longueur_min, longueur_max, nom_variable, emplacement)
