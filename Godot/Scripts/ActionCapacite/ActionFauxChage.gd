extends ActionCapacite
class_name ActionFauxChage

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	print("⚔️ Faux-Chage activé : La cible gardera au moins 1 PV.")
	return "NE_PEUT_PAS_TUER"
