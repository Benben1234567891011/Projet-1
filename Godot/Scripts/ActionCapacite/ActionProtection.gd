extends ActionCapacite
class_name ActionProtection

@export var nom_effet: String = "mur_lumiere"
@export var duree_base: int = 5

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	var battle = BattleManager
	if not battle: return "ECHEC"
	var camp_effets = battle.effets_camp_joueur if battle.camp_joueur.has(lanceur) else battle.effets_camp_ennemi
	if camp_effets.has(nom_effet) and camp_effets[nom_effet] > 0:
		return "ECHEC"
	var duree = duree_base
	if lanceur.objet_tenu:
		var contexte_protection = { "type": "PROTECTION", "duree": duree }
		for effet in lanceur.objet_tenu.effets:
			if effet == EffetExtensionDuree:
				if effet.appliquer_effet(lanceur, contexte_protection):
					duree = contexte_protection["duree"]
					if lanceur.objet_tenu.est_consommable:
						lanceur.objet_tenu = null
					break
	camp_effets[nom_effet] = duree
	return "OK"
