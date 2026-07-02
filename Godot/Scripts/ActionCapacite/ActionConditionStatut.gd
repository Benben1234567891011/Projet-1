extends ActionCapacite
class_name ActionConditionStatut

@export var statut_requis: CapaciteData.StatutMajeur = CapaciteData.StatutMajeur.SOMMEIL
@export var message_echec: String = " utilise la capacite. Mais cela echoue !"

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.statut != statut_requis:
		print("❌ Échec : ", lanceur.nom, message_echec)
		return "ECHEC"
	return "OK"
