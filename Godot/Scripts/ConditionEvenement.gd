extends Resource
class_name ConditionEvenement

@export_enum("etat_jeu", "fiche_personnage") var emplacement: String = "etat_jeu"

@export var nom_variable: String = ""

@export_enum("égal à (==)", "différent de (!=)", "supérieur à (>)", "inférieur à (<)", "supérieur ou égal (>=)", "inférieur ou égal (<=)") var comparateur: String = "égal à (==)"

@export var valeur_cible: Variant
