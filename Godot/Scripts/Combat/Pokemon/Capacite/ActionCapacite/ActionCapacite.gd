extends Resource
class_name ActionCapacite

enum MomentExecution { AVANT_ATTAQUE, APRES_ATTAQUE, SUR_CALCUL_PUISSANCE, SUR_PROPRIETES }
@export var moment: MomentExecution = MomentExecution.APRES_ATTAQUE

func modifier_priorite(_champ: String, _meteo: String, _lanceur: PokemonInstance, _cible: PokemonInstance, priorite_actuelle: int) -> int:
	return priorite_actuelle

func get_stat_defense_alternative() ->  ModifStat.Stat:
	return -1 as ModifStat.Stat

func calculer_nombre_de_coups() -> int:
	return 1

func modifier_precision(_lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String, precision_actuelle: int) -> int:
	return precision_actuelle

func modifier_type(_meteo: String) -> CapaciteData.MoveType:
	return -1

func calculer_boost_puissance(_lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> float:
	return 1.0

func executer_effet_special(_lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	return "OK"
