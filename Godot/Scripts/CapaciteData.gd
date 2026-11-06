extends Resource
class_name CapaciteData

# ======================================================
# --- ENUMS ---
# ======================================================
enum MoveType {
	NORMAL, FEU, EAU, PLANTE, ELECTRIK, GLACE, COMBAT, POISON, SOL, VOL, PSY, INSECTE, ROCHE, SPECTRE, DRAGON, TENEBRES, ACIER, FEE
}

enum Categorie { PHYSIQUE, SPECIALE, STATUT }

enum Cible {
	CIBLE_UNIQUE_ADJACENTE,
	CIBLE_UNIQUE,
	ENNEMI_ADJACENT_ALEATOIRE,
	TOUS_ENNEMI,
	TOUS_ENNEMIS_ADJACENTS,
	SOI_MEME,
	ALLIE,
	TOUS_ALLIES,
	TOUT_LE_TERRAIN,
	TOUS_ADJACENTS,
	TERRAIN_GLOBAL
}

enum StatutMajeur { AUCUN, POISON, POISON_GRAVE, PARALYSIE, BRULURE, SOMMEIL, GEL }

enum StatModif { AUCUNE, ATTAQUE, DEFENSE, ATTAQUE_SPE, DEFENSE_SPE, VITESSE, PRECISION, ESQUIVE }

# ======================================================
# --- IDENTITÉ ---
# ======================================================
@export_group("Identité")
@export var nom: String = ""
@export var type: MoveType = MoveType.NORMAL
@export_multiline var description: String = ""
@export_multiline var message_utilisation: String = ""

# ======================================================
# --- PUISSANCE ET PRÉCISION ---
# ======================================================
@export var categorie: Categorie = Categorie.PHYSIQUE
@export var puissance: int = 40
@export_range(0, 100) var precision: int = 100
@export var pp_base: int = 20
@export_range(-7, 5) var priorite: int = 0
@export var cible: Cible = Cible.CIBLE_UNIQUE_ADJACENTE

# ======================================================
# --- EFFETS SPÉCIAUX ---
# ======================================================
@export_group("Effets Spéciaux")
@export var actions_speciales: Array[ActionCapacite]

# ======================================================
# --- FLAGS TECHNIQUES (Pour le moteur de combat) ---
# ======================================================
@export_group("Détails Techniques")
@export var fait_contact: bool = true
@export var affecte_par_abri: bool = true
@export var affecte_par_saisie: bool = false
@export var renvoyable_par_magik: bool = false
@export var affecte_par_poudre_claire: bool = true
@export var compatible_avec_roche_royale: bool = true
@export var taux_critique_eleve: bool = false
@export_range(0.0, 1.0) var ratio_drain: float = 0.0
@export_range(0.0, 1.0) var ratio_recul: float = 0.0
@export var nb_frappes: Vector2i = Vector2i(1, 1)
@export var capacite_sonore: bool = false
@export var ignore_malus_brulure: bool = false

@export_group("Hors-Combat")
@export var action_map_liee: ActionPokemonData
