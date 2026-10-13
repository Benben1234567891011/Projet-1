extends ActionCapacite
class_name ActionAttraction

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.genre == PokemonInstance.Genre.ASEXUE or cible.genre == PokemonInstance.Genre.ASEXUE:
		print("❌ L'un des deux Pokémon n'a pas de genre, Attraction échoue !")
		await SceneCombat.instance.afficher_message_combat("❌ L'un des deux Pokémon n'a pas de genre, Attraction échoue !")
		return "ECHEC"
	if lanceur.genre == cible.genre:
		print("❌ Même genre, Attraction échoue !")
		await SceneCombat.instance.afficher_message_combat("❌ Même genre, Attraction échoue !")
		return "ECHEC"
	if cible.statuts_volatils.has("attraction"):
		print("❌ ", cible.nom, " est déjà sous le charme !")
		await SceneCombat.instance.afficher_message_combat("❌ " + cible.nom + " est déjà sous le charme !")
		return "ECHEC"
	BattleManager.appliquer_statut_volatil(cible, "attraction", true)
	await SceneCombat.instance.afficher_message_combat(cible.nom + " tombe sous le charme de " + lanceur.nom)
	return "OK"
