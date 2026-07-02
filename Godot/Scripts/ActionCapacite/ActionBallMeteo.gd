extends ActionCapacite
class_name ActionBallMeteo

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func modifier_type(meteo: String) -> CapaciteData.MoveType:
	match meteo:
		"SOLEIL": return CapaciteData.MoveType.FEU
		"PLUIE": return CapaciteData.MoveType.EAU
		"GRELE": return CapaciteData.MoveType.GLACE
		"TEMPETE_SABLE": return CapaciteData.MoveType.ROCHE
	return -1

func calculer_boost_puissance(_lanceur: PokemonInstance, _cible: PokemonInstance, meteo: String) -> float:
	if meteo in ["SOLEIL", "PLUIE", "GRELE", "TEMPETE_SABLE"]:
		return 2.0
	return 1.0
