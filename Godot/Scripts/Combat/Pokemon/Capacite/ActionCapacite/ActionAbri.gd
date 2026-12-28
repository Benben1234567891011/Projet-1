extends ActionCapacite
class_name ActionAbri

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	var chance = 1.0 / pow(2.0, lanceur.compteur_succes_abri)
	if randf() > chance:
		print("❌ Abri a échoué (Chance était de : ", chance * 100, "%)")
		await SceneCombat.instance.afficher_message_combat("❌ Abri a échoué (Chance était de : " + str(chance * 100) + "%)")
		lanceur.compteur_succes_abri = 0
		return "ECHEC"
	lanceur.est_sous_abri = true
	lanceur.compteur_succes_abri += 1
	print("🛡️ ", lanceur.nom, " se protège !")
	await SceneCombat.instance.afficher_message_combat("🛡️ " + lanceur.nom + " est prêt à se protéger !")
	return "OK"
