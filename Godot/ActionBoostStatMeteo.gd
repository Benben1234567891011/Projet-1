extends ActionCombatData
class_name ActionBoostStatMeteo

@export_enum("pv", "att", "def", "att spe", "def spe", "vit") var stat_a_booster = "vit"
@export var meteo_requise: String = "SOLEIL"
@export var multiplicateur: float = 2.0

func calculer_stat_modifiee(valeur_actuelle: int, meteo_actuelle: String) -> int:
	if meteo_actuelle == meteo_requise:
		print("☀️ Météo favorable ! Boost de ", stat_a_booster)
		return floor(valeur_actuelle * multiplicateur)
	return valeur_actuelle
