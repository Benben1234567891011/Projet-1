extends ActionCapacite
class_name ActionRepos

func executer_effet_special(lanceur: Resource, _cible: Resource, _meteo: String) -> String:
	if lanceur.pv_actuels >= lanceur.stats_max["pv"]:
		print("❌ Repos échoue : les PV sont déjà au max.")
		return "ECHEC"
	if lanceur.talent_combat:
		if lanceur.talent_combat.nom in ["Insomnia", "Esprit Vital"]:
			print("❌ Repos échoue à cause du talent : ", lanceur.talent_combat.nom)
			return "ECHEC"
	lanceur.pv_actuels = lanceur.stats_max["pv"]
	print("💤 ", lanceur.nom, " restaure tous ses PV !")
	var duree = 2
	if lanceur.talent_combat and lanceur.talent_combat.nom == "Matinal":
		duree = 1
		print("🐦 Matinal : le sommeil sera plus court.")
	BattleManager.appliquer_statut(lanceur, CapaciteData.StatutMajeur.SOMMEIL, duree)
	return "OK"
