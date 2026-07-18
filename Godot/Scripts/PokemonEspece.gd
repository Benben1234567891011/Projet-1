extends Resource
class_name PokemonEspece

# ======================================================
# --- ENUMS ---
# ======================================================
enum PokemonType {
	NORMAL, FEU, EAU, PLANTE, ELECTRIK, GLACE, COMBAT, POISON, SOL, VOL, PSY, INSECTE, ROCHE, SPECTRE, DRAGON, TENEBRES, ACIER, FEE, AUCUN
}

enum CourbeExp {
	EXP_600_000, # Erratique
	EXP_800_000, # Rapide
	EXP_1_000_000, # Moyenne
	EXP_1_059_860, # Parabolique
	EXP_1_250_000, # Lente
	EXP_1_640_000, # Fluctuante
}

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
@export var types: Array[PokemonType] = [PokemonType.NORMAL]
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

func get_stat_base(nom_stat: String) -> int:
	match nom_stat:
		"pv": return pv_base
		"atq": return attaque_base
		"def": return defense_base
		"atq_spe": return attaque_spe_base
		"def_spe": return defense_spe_base
		"vit": return vitesse_base
	return 0

# ======================================================
# --- ÉVOLUTIONS & CAPTURE ---
# ======================================================
@export_group("Capture & Evolution")
@export var taux_capture: int = 255 # 255 = facile (Chenipan), 3 = dur (Légendaire)
@export var exp_de_base: int = 64
@export var courbe_experience: CourbeExp = CourbeExp.EXP_600_000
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
@export var attques_de_depart: Array[CapaciteData] = []
@export var attaques_par_niveau: Array[ApprentissageCapacite] = []
@export var attaques_ct_cs: Array[CapaciteData] = []
@export var egg_moves: Array[CapaciteData] = []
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
@export var icone_male: Texture2D # Petit carré dans le menu
@export var icone_femelle: Texture2D # Petit carré dans le menu

@export var sprite_front_shiny: Texture2D # Face (Ennemi)
@export var sprite_back_shiny: Texture2D # Dos (Joueur)
@export var icone_male_shiny: Texture2D # Petit carré dans le menu
@export var icone_femelle_shiny: Texture2D # Petit carré dans le menu

@export_group("Graphismes Map (Suiveur)")
@export var sprite_frames_map_normal: SpriteFrames
@export var sprite_frames_map_shiny: SpriteFrames

func get_icone(genre: int, est_shiny: bool) -> Texture2D:
	var icone_finale: Texture2D = icone_male
	if est_shiny:
		icone_finale = icone_male_shiny
		if genre == 2 and icone_femelle_shiny:
			icone_finale = icone_femelle_shiny
	else:
		if genre == 2 and icone_femelle:
			icone_finale = icone_femelle
	return icone_finale
