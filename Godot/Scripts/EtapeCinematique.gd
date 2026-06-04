extends Resource
class_name EtapeCinematique

@export_enum(
	"DIALOGUE",
	"DEPLACER_PNJ",
	"DEPLACER_JOUEUR",
	"ATTENDRE",
	"MODIFIER_ETAT",
	"JOUER_ANIMATION_PNJ",
	"JOUER_ANIMATION_JOUEUR",
	"JOUER_ME"
) var type: String = "DIALOGUE"

@export var nom_noeud_cible: String = ""
# --- DIALOGUE ---
@export_group("Dialogue")
@export var nom_personnage: String = ""
@export_multiline var texte: String = ""

# --- DEPLACER PNJ / JOUEUR ---
@export_group("Déplacement")
@export var position_cible: Vector2 = Vector2.ZERO
@export var vitesse: float = 64.0

# --- ATTENDRE ---
@export_group("Attente")
@export var duree_secondes: float = 1.0

# --- MODIFIER ETAT ---
@export_group("État")
@export var cle_etat: String = ""
@export var valeur_etat: bool = true

# --- JOUER ANIMATION ---
@export_group("Animation")
@export var nom_animation: String = ""
@export var nombre_boucles: int = 1

# --- JOUER ME ---
@export_group("Son")
@export var me_stream: AudioStream = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
