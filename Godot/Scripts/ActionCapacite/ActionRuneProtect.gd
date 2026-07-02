extends ActionCapacite
class_name ActionRuneProtect

@export var duree: int = 5

func executer_effet_special(lanceur: Resource, _cible: Resource, _meteo: String) -> String:
	if lanceur.effets_de_camp["rune_protect"] > 0:
		print("❌ Rune Protect est déjà actif !")
		return "ECHEC"
	lanceur.effets_de_camp["rune_protect"] = duree
	print("🛡️ L'équipe est protégée par Rune Protect !")
	return "OK"
