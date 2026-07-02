extends ActionCapacite
class_name ActionPrecisionMeteo

@export var meteo_requise: String = "GRELE"
@export var precision_sous_meteo: int = 0 # 0 = Infaillible

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func modifier_precision(_lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String, precision_actuelle: int) -> int:
	if meteo_actuelle == meteo_requise:
		print("🎯 Météo favorable : l'attaque devient infaillible !")
		return precision_sous_meteo
	return precision_actuelle
