extends ActionCapacite
class_name ActionAire

@export_enum("HERBE", "EAU", "FEU") var type_aire: String = "HERBE"
func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	var battle = lanceur.get_tree().root.find_child("BattleManager", true, false)
	if not battle: return "OK"
	if not battle.aires_utilisees_ce_tour.has(type_aire):
		battle.aires_utilisees_ce_tour[type_aire] = lanceur
		print("⭐ ", lanceur.nom, " prépare une Aire de type ", type_aire)
	return "OK"
