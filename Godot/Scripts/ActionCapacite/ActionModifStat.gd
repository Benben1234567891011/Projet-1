extends ActionCapacite
class_name ActionModifStat

enum Target { LANCEUR, CIBLE }
@export var destinataire: Target = Target.LANCEUR

@export_group("Effet")
@export var stats: Array[ModifStat] = []

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, meteo_actuelle: String) -> String:
	if stats.is_empty(): return "OK"
	var pokemon_cible = lanceur if destinataire == Target.LANCEUR else cible
	for s in stats:
		var jet_de_des = randf_range(0, 100)
		if jet_de_des <= s.chances:
			if pokemon_cible.has_method("modifier_etage_stat"):
				pokemon_cible.modifier_etage_stat(s.statistique, s.etages)
				print("📈 ", pokemon_cible.nom, " : ", s.statistique, " modifié de ", s.etages)
	return "OK"
