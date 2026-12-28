extends Resource
class_name NatureData

# ======================================================
# --- CONFIGURATION DES NATURES ---
# ======================================================

enum Gouts {
	ACIDE,
	EPICE,
	SUCRE,
	AMER,
	SEC,
	AUCUN
}

@export var nom: String = ""
@export var stat_plus: ModifStat.Stat = ModifStat.Stat.AUCUNE
@export var stat_moins: ModifStat.Stat = ModifStat.Stat.AUCUNE
@export var gout_prefere: Gouts = Gouts.AUCUN
@export var gout_deteste: Gouts = Gouts.AUCUN

func get_multiplicateur(stat_recherchee: ModifStat.Stat) -> float:
	if stat_recherchee == stat_plus: return 1.1
	if stat_recherchee == stat_moins: return 0.9
	return 1.0
