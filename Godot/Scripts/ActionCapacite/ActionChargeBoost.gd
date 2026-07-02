extends ActionCapacite
class_name ActionChargeBoost

@export var stats_a_booster: Array[ModifStat] = []
@export var message_charge: String = "baisse la téte et se concentre !"

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	var a_herbe_pouvoir = (lanceur.objet_tenu and lanceur.objet_tenu.nom == "Herbe Pouvoir")
	if lanceur.statut_combat_charge == true:
		lanceur.statut_combat_charge = false
		return "OK"
	if a_herbe_pouvoir:
		print("🌿 L'Herbe Pouvoir se consume !")
		for s in stats_a_booster:
			lanceur.modifier_etage_stat(s.statistique, s.etages)
		lanceur.objet_tenu = null
		return "OK"
	print(lanceur.nom, " ", message_charge)
	for s in stats_a_booster:
		lanceur.modifier_etage_stat(s.statistique, s.etages)
	lanceur.statut_combat_charge = true
	return "CHARGER"
