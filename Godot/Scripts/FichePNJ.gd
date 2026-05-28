extends Resource
class_name FichePNJ

enum TypeAction { RIEN, DONNER_OBJET, LANCER_COMBAT, DEMARRER_QUETE,CHANGER_SCENE }

@export var sauvegarde_active: bool = true

@export var condition_presence: ConditionPresence

@export_group("Identité")
@export var nom: String = "Inconnu"

@export_group("Visuel")
@export_enum("bas", "haut", "gauche", "droite") var direction_depart: String = "bas"
@export var sprite_sheet: SpriteFrames

@export_group("Points d'entrée du Scenario")
@export var dialogue_debut: EtapeDialogue
@export var dialogue_quete_en_cours: EtapeDialogue
@export var dialogue_apres_quete: EtapeDialogue
