extends ActionCapacite
class_name ActionMalediction

@export var type_pivot: Array[PokemonEspece.PokemonType] = [PokemonEspece.PokemonType.SPECTRE]

func _init():
	moment = MomentExecution.APRES_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	for t in type_pivot:
		if lanceur.espece.types.has(t):
			if cible.statuts_volatils.has("malediction"):
				print("❌ ", cible.nom, " est déjà sous l'effet d'une malédiction.")
				return "ECHEC"
			if cible.talent_combat and cible.talent_combat.nom == "Vigilance":
				print("🛡️ Vigilance bloque la malédiction !")
				return "ECHEC"
			var sacrifice = floor(lanceur.stats_max["pv"] / 2.0)
			lanceur.pv_actuels -= sacrifice
			print("👻 ", lanceur.nom, " sacrifie ", sacrifice, " PV pour lancer une malédiction !")
			cible.statut["malediction"] = true
			print("🔮 ", cible.nom, " est maudit !")
		else:
			print("💪 ", lanceur.nom, " se concentre...")
			lanceur.modifier_etage_stat(ModifStat.Stat.VITESSE, -1)
			lanceur.modifier_etage_stat(ModifStat.Stat.ATTAQUE, 1)
			lanceur.modifier_etage_stat(ModifStat.Stat.DEFENSE, 1)
	return "OK"
