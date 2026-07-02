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
	lanceur.statut = CapaciteData.StatutMajeur.SOMMEIL
	var duree = 2
	if lanceur.talent_combat and lanceur.talent_combat.nom == "Matinal":
		duree = 1
		print("🐦 Matinal : le sommeil sera plus court.")
	lanceur.nb_tours_statut = duree
	if lanceur.objet_tenu and lanceur.objet_tenu.nom == "Baie Maron":
		print("🍒 La Baie Maron réveille ", lanceur.nom, " immédiatement !")
		lanceur.statut = CapaciteData.StatutMajeur.AUCUN
		lanceur.nb_tours_statut = 0
		lanceur.objet_tenu = null
	return "OK"
