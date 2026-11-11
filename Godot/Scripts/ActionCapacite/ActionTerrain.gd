extends ActionCapacite
class_name ActionTerrain

@export var terrain_a_lancer: String = "CHAMP_HERBU"
@export var texte_terrain: String = "🌿 Un tapis d'herbe recouvre le terrain !"

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if BattleManager.terrain_actuel == terrain_a_lancer:
		return "ECHEC"
	BattleManager.terrain_actuel = terrain_a_lancer
	BattleManager.nb_tours_terrain = 0
	print(texte_terrain)
	await SceneCombat.instance.afficher_message_combat(texte_terrain)
	return "OK"
