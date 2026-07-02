extends ActionCapacite
class_name ActionAttraction

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.genre == PokemonInstance.Genre.ASEXUE or cible.genre == PokemonInstance.Genre.ASEXUE:
		print("❌ L'un des deux Pokémon n'a pas de genre, Attraction échoue !")
		return "ECHEC"
	if lanceur.genre == cible.genre:
		print("❌ Même genre, Attraction échoue !")
		return "ECHEC"
	if cible.statut_volatilis.has("attraction"):
		print("❌ ", cible.nom, " est déjà sous le charme !")
		return "ECHEC"
	cible.statut_volatilis["attraction"] = true
	print("💓 ", cible.nom, " est tombé amoureux de ", lanceur.nom, " !")
	return "OK"
