extends ActionCapacite
class_name ActionCoupDMain

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if lanceur == cible:
		print("❌ On ne peut pas se donner un coup d'main à soi-même !")
		return "ECHEC"
	cible.statuts_volatils["coup_d_main"] = true
	print("🤝 ", lanceur.nom, " encourage ", cible.nom, " ! Sa puissance augmente !")
	return "OK"
