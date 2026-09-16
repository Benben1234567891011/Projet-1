extends ActionCapacite
class_name ActionRacines

func _init():
	moment = MomentExecution.APRES_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.statuts_volatils.has("racines"):
		print("❌ ", lanceur.nom, " est déjà enraciné !")
		return "ECHEC"
	BattleManager.appliquer_statut_volatil(lanceur, "racines", true)
	return "OK"
