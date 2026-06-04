extends Resource

class_name EtapeDialogue

@export_multiline var texte: String = "Bonjour !"
@export var choix: Array[String] = []
@export var conditions_evenements: Array[ConditionEvenement] = []
@export var idx_negatif: int = 0
@export_enum("AUCUNE", "DONNER_OBJET", "COMBAT", "QUETE", "BLOQUER_PASSAGE", "MODIFIER_ETAT", "DECLENCHER_CINEMATIQUE", "SAISIE_TEXTE", "DISPARAITRE") var action_type: String = "AUCUNE"
@export var valeur_action: String = ""
@export var cle_etat_a_modifier: String
@export var valeur_etat: Variant
@export var variable_a_modifier: EtapeSaisieTexte
@export var script_cinematique: ScriptCinematique
@export var zones_blocage: Array[ZoneBlocageData] = []
@export var courrier: Array[Message]
@export var me: AudioStream = null
@export var argent_donne: int = 0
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
