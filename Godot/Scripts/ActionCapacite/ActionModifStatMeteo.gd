extends ActionCapacite
class_name ActionModifStatMeteo

@export_group("Effet")
@export var stats: Array[ModifStat] = []

@export_group("Condition Météo")
@export var meteo_requise: String = "SOLEIL"
@export var multiplicateur_sous_meteo: int = 2

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String) -> String:
	var montant = 0
	for s in stats:
		if meteo_actuelle == meteo_requise:
			montant = s.etages * multiplicateur_sous_meteo
			print("☀️ Modif stat doublée par la meteo !")
		else:
			montant = s.etages
		if lanceur.has_method("modifier_etage_stat"):
			lanceur.modifier_etage_stat(s.statistique, montant)
	return "OK"
