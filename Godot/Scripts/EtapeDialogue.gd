extends Resource

class_name EtapeDialogue

@export_multiline var texte: String = "Bonjour !"
@export var choix: Array[String] = []
@export var conditions_evenements: Array[ConditionEvenement] = []
@export var idx_negatif: int = 0
@export_group("Visibilité")
@export var scenes_interdites: Array[String]
@export_group("Actions")
@export var actions_instantes: Array[ActionPNJData] = []
@export var actions_sequentielles: Array[ActionPNJData] = []
@export var passer_direct_a_la_suite: bool = false
@export var script_cinematique: ScriptCinematique
@export var zones_blocage: Array[ZoneBlocageData] = []
@export var argent_recompense: int = 100

@export_enum("RESTER", "RETOUR_IMMEDIAT", "RETOUR_HORS_CHAMP") var mode_retour: String = "RESTER"
@export var message_victoire_perso: String = "Bien joué !"
@export var delai_recombattre_secondes: float = 60.0 #  3600 = 1 heure
@export_enum("bas", "haut", "gauche", "droite") var direction: String = "bas"
@export var detection_raycast: bool = false
@export var distance_vision: int = 4
@export var zones_declenchement: Array[ZoneDeclenchementData] = []
@export var bloquer_bouton_b: bool = false

@export var condition_pour_suivant: ConditionDialogue
@export var etape_suivante: EtapeDialogue
@export var etapes_choix: Array[EtapeDialogue] = []
@export var etapes_conditions_evenements: Array[EtapeDialogue] = []
