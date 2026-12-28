extends ActionCapacite
class_name ActionApeurer

@export_range(0, 100) var chance_apeurer: float = 30.0

func executer_effet_special(_lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if randf_range(0, 100) <= chance_apeurer:
		cible.est_apeure = true
		print("🎯 ", cible.nom, " a eu peur !")
	return "OK"
