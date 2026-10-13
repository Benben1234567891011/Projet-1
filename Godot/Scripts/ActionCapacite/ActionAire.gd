extends ActionCapacite
class_name ActionAire

@export_enum("HERBE", "EAU", "FEU") var type_aire: String = "HERBE"
func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if not BattleManager.aires_utilisees_ce_tour.has(type_aire):
		BattleManager.aires_utilisees_ce_tour[type_aire] = lanceur
		print("⭐ ", lanceur.nom, " prépare une Aire de type ", type_aire)
		await SceneCombat.instance.afficher_message_combat("⭐ " + lanceur.nom + " prépare une Aire de type " + type_aire)
	return "OK"
