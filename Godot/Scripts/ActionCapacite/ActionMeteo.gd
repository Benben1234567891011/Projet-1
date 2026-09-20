extends ActionCapacite
class_name ActionMeteo

@export var meteo_a_lancer: String = "SOLEIL"
@export var duree_base: int = 5

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String) -> String:
	if meteo_actuelle == meteo_a_lancer:
		print("❌ ", meteo_a_lancer, " est déjà en place !")
		return "ECHEC"
	var duree = duree_base
	if lanceur.objet_tenu:
		var contexte_meteo = { "type": "METEO", "duree": duree }
		for effet in lanceur.objet_tenu.effets:
			if effet == EffetExtensionDuree:
				if effet.appliquer_effet(lanceur, contexte_meteo):
					duree = contexte_meteo["duree"]
					if lanceur.objet_tenu.est_consommable:
						lanceur.objet_tenu = null
					break
	print(meteo_a_lancer, " commence pour ", duree, " tours !")
	return "METEO_" + meteo_a_lancer + "_" + str(duree)
