extends ActionCapacite
class_name ActionChargeBoost

@export var stats_a_booster: Array[ModifStat] = []

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.statut_combat_charge == true:
		lanceur.statut_combat_charge = false
		return "OK"
	if lanceur.objet_tenu:
		for effet in lanceur.objet_tenu.effets:
			if effet is EffetConsommationCharge:
				if effet.appliquer_effet(lanceur):
					for s in stats_a_booster:
						lanceur.modifier_etage_stat(s.statistique, s.etages)
					if lanceur.objet_tenu.est_consommable:
						lanceur.objet_tenu = null
					return "OK"
	for s in stats_a_booster:
		lanceur.modifier_etage_stat(s.statistique, s.etages)
	lanceur.statut_combat_charge = true
	return "CHARGER"
