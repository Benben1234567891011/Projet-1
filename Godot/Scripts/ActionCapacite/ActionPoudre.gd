extends ActionCapacite
class_name ActionPoudre

@export var types_immunise: Array[CapaciteData.MoveType] = [CapaciteData.MoveType.PLANTE]
@export var statut_a_infliger: CapaciteData.StatutMajeur = CapaciteData.StatutMajeur.SOMMEIL

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String):
	for t in cible.espece.types:
		if types_immunise.has(t):
			print("🍃 ", cible.nom, " est immunisé (Type : ", t, ")")
			return "ECHEC"
	if cible.talent_actuel and cible.talent_actuel.nom == "Envelocape":
		print("🛡️ Le talent Envelocappe protège ", cible.nom, " !")
		return "ECHEC"
	if cible.statut != CapaciteData.StatutMajeur.AUCUN:
		print("❌ ", cible.nom, " a déjà un statut, la poudre échoue.")
		return "ECHEC"
	if statut_a_infliger == CapaciteData.StatutMajeur.SOMMEIL and cible.talent_actuel and cible.talent_actuel.nom == "Insomnia":
		print("le pokemon ne peut pas etre endormie a cause de son talent")
		return "ECHEC"
	cible.statut = statut_a_infliger
	if statut_a_infliger == CapaciteData.StatutMajeur.SOMMEIL:
		cible.nb_tours_statuts = randf_range(1, 3)
	print("✨ ", cible.nom, " est maintenant sous l'effet : ", statut_a_infliger)
	return "OK"
