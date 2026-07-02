extends ActionCapacite
class_name ActionMeteo

@export var meteo_a_lancer: String = "SOLEIL"
@export var duree_base: int = 5
@export var duree_avec_objet: int = 8
@export var nom_objet_boost: String = "Roche Chaude"

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String) -> String:
	if meteo_actuelle == meteo_a_lancer:
		print("❌ ", meteo_a_lancer, " est déjà en place !")
		return "ECHEC"
	var duree = duree_base
	if lanceur.objet_tenu and lanceur.objet_tenu.nom == nom_objet_boost:
		duree = duree_avec_objet
		print("💎 ", nom_objet_boost, " prolonge la durée !")
	print(meteo_a_lancer, " commence pour ", duree, " tours !")
	return "METEO_" + meteo_a_lancer + "_" + str(duree)
