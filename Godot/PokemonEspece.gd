extends Resource
class_name PokemonEspece

# ======================================================
# --- ENUMS ---
# ======================================================
enum PokemonType {
	NORMAL, FEU, EAU, PLANTE, ELECTRIK, GLACE, COMBAT, POISON, SOL, VOL, PSY, INSECTE, ROCHE, SPECTRE, DRAGON, TENEBRES, ACIER, FEE, AUCUN
}

enum CourbeExp { RAPIDE, MOYENNE, PARABOLIQUE, LENTE }

# ======================================================
# --- IDENTITÉ & POKÉDEX ---
# ======================================================
@export_group("Identité")
@export var id_pokedex: int = 1
@export var nom: String = ""
@export var categorie: String = "Pokemon ???"
@export_multiline var description: String = ""
@export var cri: AudioStream

# ======================================================
# --- PHYSIQUE ---
# ======================================================
@export_group("Physique")
@export var type_1: PokemonType = PokemonType.NORMAL
@export var type_2: PokemonType = PokemonType.AUCUN
@export var taille_m: float = 0.5
@export var poids_kg: float = 5.0
@export_range(-1.0, 100.0) var ratio_male: float = 50.0 # -1.0 pour asexué

# ======================================================
# --- STATISTIQUES DE BASE (BS) ---
# ======================================================
@export_group("Statistiques de Base")
@export var pv_base: int = 50
@export var attaque_base: int = 50
@export var defense_base: int = 50
@export var attaque_spe_base: int = 50
@export var defense_spe_base: int = 50
@export var vitesse_base: int = 50

# ======================================================
# --- ÉVOLUTIONS & CAPTURE ---
# ======================================================
@export_group("Capture & Evolution")
@export var taux_capture: int = 255 # 255 = facile (Chenipan), 3 = dur (Légendaire)
@export var exp_de_base: int = 64
@export var courbe_experience: CourbeExp = CourbeExp.MOYENNE
@export var ev_pv: int = 0
@export var ev_atq: int = 0
@export var ev_def: int = 0
@export var ev_atq_spe: int = 0
@export var ev_def_spe: int = 0
@export var ev_vit: int = 0
@export var objets_tenus_sauvages: Dictionary = {}
@export var evolutions: Array[Resource] = []

# ======================================================
# --- CAPACITÉS (MOVEPOOL) ---
# ======================================================
@export_group("Capacités")
@export var attaques_par_niveau: Dictionary = {}
@export var attaques_ct_cs: Array[CapaciteData] = []
@export var attaques_tuteur: Array[CapaciteData] = []

@export_group("Talents")
@export var talent_possibles: Array[TalentData]
@export var talent_cache: TalentData

# ======================================================
# --- VISUELS ---
# ======================================================
@export_group("Graphismes Combat")
@export var sprite_front: Texture2D # Face (Ennemi)
@export var sprite_back: Texture2D # Dos (Joueur)
@export var icone_equipe: Texture2D # Petit carré dans le menu

@export var sprite_front_shiny: Texture2D # Face (Ennemi)
@export var sprite_back_shiny: Texture2D # Dos (Joueur)
@export var icone_equipe_shiny: Texture2D # Petit carré dans le menu

@export_group("Graphismes Map (Suiveur)")
@export var sprite_frames_map_normal: SpriteFrames
@export var sprite_frames_map_shiny: SpriteFrames
