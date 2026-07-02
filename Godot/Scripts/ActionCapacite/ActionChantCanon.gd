extends ActionCapacite
class_name ActionChantCanon

func _init():
	moment = MomentExecution.SUR_CALCUL_PUISSANCE

func calculer_boost_puissance(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> float:
	var battle = lanceur.get_tree().root.find_child("BattleManager", true, false)
	if not battle: return 1.0
	if battle.capacites_utilisees_ce_tour.has("Chant Canon"):
		print("🎶 Synergie ! Chant Canon devient surpuissant !")
		return 2.0
	battle.capacites_utilisees_ce_tour.append("Chant Canon")
	return 1.0
