extends Resource
class_name CapaciteData

# ======================================================
# --- ENUMS ---
# ======================================================
enum MoveType {
	NORMAL, FEU, EAU, PLANTE, ELECTRIK, GLACE, COMBAT, POISON, SOL, VOL, PSY, INSECTE, ROCHE, SPECTRE, DRAGON, TENEBRES, ACIER, FEE
}

enum Categorie { PHYSIQUE, SPECIALE, STATUT }

enum Cible { ENNEMI_UNIQUE, TOUS_ENNEMI, SOI_MEME, ALLIE, TOUT_LE_TERRAIN }

enum StatutMajeur { AUCUN, POISON, POISON_GRAVE, PARALYSIE, BRULURE, SOMMEIL, GEL }

enum StatModif { AUCUNE, ATTAQUE, DEFENSE, ATTAQUE_SPE, DEFENSE_SPE, VITESSE, PRECISION, ESQUIVE }

# ======================================================
# --- IDENTITÉ ---
# ======================================================
@export_group("Identité")
@export var nom: String = ""
@export var type: MoveType = MoveType.NORMAL
@export_multiline var description: String = ""

# ======================================================
# --- PUISSANCE ET PRÉCISION ---
# ======================================================
@export var categorie: Categorie = Categorie.PHYSIQUE
@export var puissance: int = 40
@export var precision: int = 100
@export var pp_max: int = 20
@export_range(-7, 5) var priorite: int = 0
@export var cible: Cible = Cible.ENNEMI_UNIQUE

# ======================================================
# --- EFFETS SECONDAIRES ---
# ======================================================
@export_group("Effets de Statut")
@export var statut_a_infliger: StatutMajeur =StatutMajeur.AUCUN
@export_range(0, 100) var chance_statut: float = 0.0

@export_group("Modifications de Statistiques")
@export var stat_a_modifier: StatModif = StatModif.AUCUNE
@export_range(-6, 6) var nb_etages: int = 0 # ex: -1 pour baisser l'attaque, 2 pour booster bcp
@export_range(0, 100) var chance_modif_stat: float = 0.0

# ======================================================
# --- FLAGS TECHNIQUES (Pour le moteur de combat) ---
# ======================================================
@export_group("Détails Techniques")
@export var fait_contact: bool = true
@export var peut_etre_protege: bool = true
@export var taux_critique_eleve: bool = false
@export_range(0.0, 1.0) var pourcentage_vampirisme: float = 0.0
@export var nb_frappes: Vector2i = Vector2i(1, 1)
