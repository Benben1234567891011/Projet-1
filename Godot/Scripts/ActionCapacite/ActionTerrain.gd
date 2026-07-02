extends ActionCapacite
class_name ActionTerrain

@export var terrain_a_lancer: String = "HERBU"
@export var duree_de_base: int = 5
@export var duree_avec_objet: int = 8
@export var nom_objet_boost: String = ""

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	var battle = lanceur.get_tree().root.find_child("BattleManager", true, false)
	if battle.terrain_actuel == terrain_a_lancer:
		return "ECHEC"
	var duree = duree_de_base
	if lanceur.objet_tenu and lanceur.objet_tenu.nom == nom_objet_boost:
		duree = duree_avec_objet
	battle.terrain_actuel = terrain_a_lancer
	battle.tours_terrain = duree
	print("🌿 Un tapis d'herbe recouvre le terrain !")
	return "OK"
