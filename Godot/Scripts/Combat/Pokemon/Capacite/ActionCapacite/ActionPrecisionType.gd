extends ActionCapacite
class_name ActionPrecisionType

@export var type_requis: PokemonEspece.PokemonType = PokemonEspece.PokemonType.AUCUN
@export var precision_avec_type: int = 0 # 0 = Infaillible

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func modifier_precision(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String, precision_actuelle: int) -> int:
	if type_requis != PokemonEspece.PokemonType.AUCUN and lanceur.espece.types.has(type_requis):
		print("🎯 Type favorable : l'attaque devient infaillible !")
		return precision_avec_type
	return precision_actuelle
