extends ActionCapacite
class_name ActionStatutAleatoires

@export var liste_statuts: Array[ProbabiliteStatut] = []

func _init():
	moment = MomentExecution.APRES_ATTAQUE

func executer_effet_special(_lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if cible.statut != CapaciteData.StatutMajeur.AUCUN:
		return "OK"
	var jet_de_des = randf_range(0, 100)
	var cumul_chances = 0.0
	for p in liste_statuts:
		if not p: continue
		cumul_chances += p.chance
		if jet_de_des <= cumul_chances:
			if _est_immunise(cible, p.statut):
				return "OK"
			cible.statut = p.statut
			print("🎲 ", cible.nom, " subit : ", p.statut, " (Jet: ", jet_de_des, ")")
			return "OK"
	return "OK"

func _est_immunise(cible: PokemonInstance, s: CapaciteData.StatutMajeur) -> bool:
	if s == CapaciteData.StatutMajeur.BRULURE and cible.espece.types.has(PokemonEspece.PokemonType.FEU): return true
	if s == CapaciteData.StatutMajeur.PARALYSIE and cible.espece.types.has(PokemonEspece.PokemonType.ELECTRIK): return true
	if s == CapaciteData.StatutMajeur.GEL and cible.espece.types.has(PokemonEspece.PokemonType.GLACE): return true
	if s == CapaciteData.StatutMajeur.POISON or s == CapaciteData.StatutMajeur.POISON_GRAVE and cible.espece.types.has(PokemonEspece.PokemonType.POISON) or cible.espece.types.has(PokemonEspece.PokemonType.ACIER): return true
	return false
