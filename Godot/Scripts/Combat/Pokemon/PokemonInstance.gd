extends Resource
class_name PokemonInstance

# ======================================================
# --- ENUMS ---
# ======================================================
enum Genre {
	ASEXUE,
	MALE,
	FEMELLE
}
enum EmplacementType {
	EQUIPE,
	PC
}
# ======================================================
# --- DONNÉES D'IDENTITÉ ---
# ======================================================
@export_group("Identité")
@export var id_unique: String = ""
@export var espece: PokemonEspece
@export var nom_personnalise: String = ""
@export var genre: Genre = Genre.ASEXUE
@export var est_shiny: bool = false
@export var nature: NatureData
@export var talent_naturel: TalentData
@export var dresseur_d_origine: String = ""
@export var lieu_stockage: EmplacementType = EmplacementType.EQUIPE
@export var index_boite: int = 0 # 0 à 31 (si au PC)
@export var index_slot: int = 0 # 0 à 5 (si équipe) ou 0 à 29 (si PC)

@export_group("Données de capture")
@export var ball_capture_path: String = "res://Ressources/Objets/PokeBall.tres"
@export var date_capture: String = ""
@export var lieu_capture: String = "Inconnu"
@export var niveau_de_capture: int = 0

# ======================================================
# --- PROGRESSION ---
# ======================================================
@export_group("Progression")
@export var niveau: int = 5:
	set(v):
		niveau = clamp(v, 1, 100)
		calculer_stats()
@export var xp_actuelle: int = 0

# ======================================================
# --- STATISTIQUES (IV / EV) ---
# ======================================================
@export_group("iV (Potentiel)")
@export_range(0, 31) var iv_pv: int = 0
@export_range(0, 31) var iv_atq: int = 0
@export_range(0, 31) var iv_def: int = 0
@export_range(0, 31) var iv_atq_spe: int = 0
@export_range(0, 31) var iv_def_spe: int = 0
@export_range(0, 31) var iv_vit: int = 0

@export_group("EV (Entrainement)")
@export_range(0, 252) var ev_pv: int = 0
@export_range(0, 252) var ev_atq: int = 0
@export_range(0, 252) var ev_def: int = 0
@export_range(0, 252) var ev_atq_spe: int = 0
@export_range(0, 252) var ev_def_spe: int = 0
@export_range(0, 252) var ev_vit: int = 0

var stats_max: Dictionary = {"pv": 10, "atq": 10, "def": 10, "atq_spe": 10, "def_spe": 10, "vit": 10}

# ======================================================
# --- ÉTAT DE SANTÉ ET COMBAT ---
# ======================================================
@export_group("Etat actuel")
@export var pv_actuels: int = 10
@export var statut: CapaciteData.StatutMajeur = CapaciteData.StatutMajeur.AUCUN
@export var nb_tours_statut: int = 0
@export var objet_tenu: ItemData
@export var capacites: Array[Dictionary] = []

# ======================================================
# --- VARIABLES DE COMBAT (Temporaires) ---
# ======================================================
var talent_combat: TalentData
var statuts_volatils: Dictionary = {}
var etages_stats: Dictionary = {"atq": 0, "def": 0, "atq_spe": 0, "def_spe": 0, "vit": 0, "precision": 0, "esquive": 0}
var est_apeure: bool = false
var est_sous_abri: bool = false
var compteur_succes_abri: int = 0
var statut_combat_charge: bool = false
var tours_bloque: int = 0
var est_ko: bool = false
var est_sur_le_terrain: bool = false
var emplacement_index: int = 0

const MODIF_STAT = {
	-6: 0.25,
	-5: 0.29,
	-4: 0.33,
	-3: 0.4,
	-2: 0.5,
	-1: 0.67,
	0: 1,
	1: 1.5,
	2: 2,
	3: 2.5,
	4: 3,
	5: 3.5,
	6: 4
}

# ======================================================
# --- LOGIQUE DE CRÉATION (NAISSANCE) ---
# ======================================================
func generer_nouveau(p_espece: PokemonEspece, p_niveau: int):
	espece = p_espece
	niveau = p_niveau
	niveau_de_capture = p_niveau
	dresseur_d_origine = Global.personnage_actif.nom if Global.personnage_actif else "Joueur"
	# 1. Génération de l'ID unique (Timestamp + Random)
	id_unique = str(Time.get_unix_time_from_system()) + "_" + "%06d" % (randi() % 1000000)
	# 2. Tirage Shiny (1 chance sur 1000)
	est_shiny = (randi() % 1000 == 0)
	# 3. Tirage des IV (0 à 31)
	iv_pv = randi() % 32
	iv_atq = randi() % 32
	iv_def = randi() % 32
	iv_atq_spe = randi() % 32
	iv_def_spe = randi() % 32
	iv_vit = randi() % 32
	# 4. Tirage du Genre selon le ratio de l'espèce
	if espece.ratio_male == -1:
		genre = Genre.ASEXUE
	elif randf_range(0, 100) <= espece.ratio_male:
		genre = Genre.MALE
	else:
		genre = Genre.FEMELLE
	var d = Time.get_datetime_dict_from_system()
	date_capture = "%02d/%02d/%04d" % [d.day, d.month, d.year]
	var lieu = Global.dernier_lieu_visite
	lieu_capture = lieu
	# 5. Calcul initial
	calculer_stats()
	pv_actuels = stats_max["pv"]

# ======================================================
# --- LOGIQUE DE CALCUL (FORMULES OFFICIELLES) ---
# ======================================================
func calculer_stats():
	if not espece or not nature:
		print("not espece or not nature")
		return
	var b_pv = espece.pv_base
	var iv_p = iv_pv
	var ev_p = ev_pv
	var ancien_max = stats_max["pv"]
	stats_max["pv"] = floor(((2 * b_pv + iv_p + floor(ev_p / 4.0)) * niveau) / 100.0) + niveau + 10
	if ancien_max > 0:
		pv_actuels += (stats_max["pv"] - ancien_max)
	else:
		pv_actuels = stats_max["pv"]
	var stats_noms = ["atq", "def", "atq_spe", "def_spe", "vit"]
	for s in stats_noms:
		var base = espece.get_stat_base(s)
		var iv_val = get("iv_" + s)
		var ev_val = get("ev_" + s)
		var niveau_stat = get_niveau_stat(s)
		print(niveau_stat)
		var val = floor(((floor((2 * base + iv_val + floor(ev_val / 4.0)) * niveau) / 100.0) + 5) * niveau_stat)
		var enum_stat = _get_enum_from_string(s)
		val = floor(val * nature.get_multiplicateur(enum_stat))
		if s == "vit":
			if statut == CapaciteData.StatutMajeur.PARALYSIE:
				val = int(val / 2)
		stats_max[s] = int(val)

# ======================================================
# --- UTILITAIRES ---
# ======================================================
func modifier_etage_stat(stat_type: ModifStat.Stat, montant: int):
	var s_key = _get_string_from_enum(stat_type)
	if etages_stats.has(s_key):
		etages_stats[s_key] = clampi(etages_stats[s_key] + montant, -6, 6)

func get_niveau_stat(stat_type: String) -> float:
	var niveau_stat = etages_stats[stat_type]
	print(MODIF_STAT[niveau_stat])
	return MODIF_STAT[niveau_stat]

func modifier_taux_critique(montant: int):
	statuts_volatils["taux_critique_stage"] = clampi(statuts_volatils["taux_critique_stage"] + montant, 0, 3)

func reset_de_fin_de_tour():
	if statuts_volatils.has("coup_d_main"):
		statuts_volatils.erase("coup_d_main")
	est_apeure = false
	est_sous_abri = false

func reset_combat():
	est_sur_le_terrain = false
	etages_stats = {"atq": 0, "def": 0, "atq_spe": 0, "def_spe": 0, "vit": 0, "precision": 0, "esquive": 0}
	statuts_volatils.clear()
	est_apeure = false
	est_sous_abri = false
	compteur_succes_abri = 0
	statut_combat_charge = false
	tours_bloque = 0

func est_au_sol() -> bool:
	if statuts_volatils.has("racines"):
		return true
	for t in espece.types:
		if t == PokemonEspece.PokemonType.VOL:
			return false
	if talent_combat and talent_combat.nom == "Lévitation":
		return false
	return true

func get_xp_manquante() -> int:
	if niveau >= 100:
		return 0
	var xp_seuil_suivant = espece.get_xp_necessaire_pour_niveau(niveau +1)
	var reste = xp_seuil_suivant - xp_actuelle
	return max (0, reste)

func _get_enum_from_string(s: String) -> ModifStat.Stat:
	match s:
		"atq": return ModifStat.Stat.ATTAQUE
		"def": return ModifStat.Stat.DEFENSE
		"atq_spe": return ModifStat.Stat.ATTAQUE_SPE
		"def_spe": return ModifStat.Stat.DEFENSE_SPE
		"vit": return ModifStat.Stat.VITESSE
	return ModifStat.Stat.PRECISION

func _get_string_from_enum(e: ModifStat.Stat) -> String:
	match e:
		ModifStat.Stat.ATTAQUE: return "atq"
		ModifStat.Stat.DEFENSE: return "def"
		ModifStat.Stat.ATTAQUE_SPE: return "atq_spe"
		ModifStat.Stat.DEFENSE_SPE: return "def_spe"
		ModifStat.Stat.VITESSE: return "vit"
	return ""
var nom: String:
	get:
		if nom_personnalise != "": return nom_personnalise
		return espece.nom if espece else "Pokémon"

func to_dict() -> Dictionary:
	var dict_iv: Dictionary = {"iv_pv": iv_pv, "iv_atq": iv_atq, "iv_def": iv_def, "iv_atq_spe": iv_atq_spe, "iv_def_spe": iv_def_spe, "iv_vit": iv_vit}
	var dict_ev: Dictionary = {"ev_pv": ev_pv, "ev_atq": ev_atq, "ev_def": ev_def, "ev_atq_spe": ev_atq_spe, "ev_def_spe": ev_def_spe, "ev_vit": ev_vit}
	return {
		"id_unique": id_unique,
		"espece_path": espece.resource_path,
		"nom_personnalise": nom_personnalise,
		"genre": genre,
		"est_shiny": est_shiny,
		"nature_path": nature.resource_path if nature else "",
		"talent_path": talent_naturel.resource_path if talent_naturel else "",
		"dresseur_d_origine": dresseur_d_origine,
		"niveau": niveau,
		"xp_actuelle": xp_actuelle,
		"pv_actuels": pv_actuels,
		"statut": statut,
		"nb_tours_statut": nb_tours_statut,
		"iv": dict_iv,
		"ev": dict_ev,
		"capacites": capacites,
		"lieu_stockage": lieu_stockage,
		"index_boite": index_boite,
		"index_slot": index_slot,
		"objet_tenu": objet_tenu.resource_path,
		"ball_path": ball_capture_path,
		"date_capture": date_capture,
		"lieu_capture": lieu_capture,
		"niveau_de_capture": niveau_de_capture
	}

static func from_dict(d: Dictionary) -> PokemonInstance:
	var p = PokemonInstance.new()
	p.id_unique = d.get("id_unique", "")
	var path_esp = d.get("espece_path", "")
	if path_esp != "": p.espece = load(path_esp)
	p.nom_personnalise = d.get("nom_personnalise", "")
	p.genre = d.get("genre", 0)
	p.est_shiny = d.get("est_shiny", false)
	if d.get("nature_path", "") != "":
		p.nature = load(d["nature_path"])
	if d.get("talent_path", "") != "":
		p.talent_naturel = load(d["talent_path"])
	p.niveau = d.get("niveau", 5)
	p.xp_actuelle = d.get("xp_actuelle", 0)
	var iv_data = d.get("iv", {})
	p.iv_pv = iv_data["iv_pv"]
	p.iv_atq = iv_data["iv_atq"]
	p.iv_def = iv_data["iv_def"]
	p.iv_atq_spe = iv_data["iv_atq_spe"]
	p.iv_def_spe = iv_data["iv_def_spe"]
	p.iv_vit = iv_data["iv_vit"]
	var ev_data = d.get("ev", {})
	p.ev_pv = ev_data["ev_pv"]
	p.ev_atq = ev_data["ev_atq"]
	p.ev_def = ev_data["ev_def"]
	p.ev_atq_spe = ev_data["ev_atq_spe"]
	p.ev_def_spe = ev_data["ev_def_spe"]
	p.ev_vit = ev_data["ev_vit"]
	if d.get("objet_tenu", "") != "":
		p.objet_tenu = load(d["objet_tenu"])
	p.statut = d.get("statut", 0)
	p.nb_tours_statut = d.get("nb_tours_statut", 0)
	p.capacites.assign(d.get("capacites", []))
	p.lieu_stockage = d.get("lieu_stockage", EmplacementType.EQUIPE)
	p.index_boite = d.get("index_boite", 0)
	p.index_slot = d.get("index_slot", 0)
	p.ball_capture_path = d.get("ball_path", "res://Ressources/Objets/PokeBall.tres")
	p.date_capture = d.get("date_capture", "")
	p.lieu_capture = d.get("lieu_capture", "")
	p.niveau_de_capture = d.get("niveau_de_capture", 0)
	p.dresseur_d_origine = d.get("dresseur_d_origine", "")
	p.calculer_stats()
	p.pv_actuels = d.get("pv_actuels", 10)
	return p
