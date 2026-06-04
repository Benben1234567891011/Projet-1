extends Resource
class_name ConditionDialogue

@export_enum("AUCUNE", "OBJET", "COMBAT_VICTOIRE", "TEMPS_ECOULE", "QUETE_STATUT", "INTERACTION", "SIGNAL") var type_condition = "AUCUNE"
@export var valeur_requise: String = ""
@export var temps_secondes: float = 0.0

@export_group("Déclenchement")
@export_enum("INTERACTION_JOUEUR", "POP_UP_AUTO") var mode_declenchement = "INTERACTION_JOUEUR"

@export_enum("ETAPE_SUIVANTE", "DIALOGUE_DEBUT", "DIALOGUE_QUETE_EN_COURS", "DIALOGUE_APRES_QUETE") var destination_type = "ETAPE_SUIVANTE"
@export var index_etape: String = "0"

@export var condition_suivante: ConditionDialogue
