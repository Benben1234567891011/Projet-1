extends ActionCapacite
class_name ActionRacines

func _init():
	moment = MomentExecution.APRES_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.statuts_volatils.has("racines"):
		print("❌ ", lanceur.nom, " est déjà enraciné !")
		return "ECHEC"
	lanceur.statuts_volatils["racines"] = true
	print("🌱 ", lanceur.nom, " plante ses racines !")
	return "OK"
