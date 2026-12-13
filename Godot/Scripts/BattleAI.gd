extends Node
class_name BattleAI

# ======================================================
# --- CONFIGURATION DE LA DIFFICULTÉ DE L'I.A. ---
# ======================================================
@export_range(1.0, 100.0) var niveau_difficulté: float = 50.0

# Fonction principale appelée pour choisir l'action de l'ennemi
static func choisir_action_ennemie(ennemi: PokemonInstance, cible_joueur: PokemonInstance, difficulté: float = 50.0) -> BattleManager.BattleAction:
	var action = BattleManager.BattleAction.new()
	action.lanceur = ennemi
	action.cible_principale = cible_joueur
	action.type_action = "ATTAQUE"
	
	# 1. Récupérer les capacités valides (avec des PP)
	var capacites_valides = []
	for capa_dict in ennemi.capacites:
		if capa_dict.get("pp", 0) > 0 and capa_dict.has("data"):
			capacites_valides.append(capa_dict
			["data"])
	if capacites_valides.is_empty():
		action.type_action = "FUITE"
		return action
	
	# Si l'I.A. n'a qu'une seule capacité, pas besoin de calculer
	if capacites_valides.size() == 1:
		action.ressource = capacites_valides[0]
		return action
	
	# 2. Test de "Cerveau" basé sur la difficulté (1 à 100)
	# Si le pourcentage de difficulté échoue au test aléatoire, l'I.A. joue "bêtement" (au hasard pur)
	var jet_intelligence = randf_range(1.0, 100.0)
	if jet_intelligence > difficulté:
		action.ressource = capacites_valides.pick_random()
		return action
	
	# 3. Mode Stratège : L'I.A. calcule les scores de chaque attaque
	var scores: Array[float] = []
	var score_total: float = 0.0
	
	for capa in capacites_valides:
		var score = evaluer_capacite(capa, ennemi, cible_joueur)
		scores.append(score)
		score_total += score
	
	if score_total <= 0.0:
		action.ressource = capacites_valides.pick_random()
		return action
	
	# 4. Sélection pondérée par roulette (les meilleures attaques ont le plus de chances d'être choisies)
	var jet_choix = randf_range(0.0, score_total)
	var cumul: float = 0.0
	
	for i in range(capacites_valides.size()):
		cumul += scores[i]
		if jet_choix <= cumul:
			action.ressource = capacites_valides[i]
			break
	
	if not action.ressource:
		action.ressource = capacites_valides[0]
	
	return action

# ======================================================
# --- CALCUL DU SCORE D'UNE CAPACITÉ ---
# ======================================================
static func evaluer_capacite(capa: CapaciteData, lanceur: PokemonInstance, cible: PokemonInstance) -> float:
	var score: float = 10.0
	
	if capa.puissance > 0:
		score += float(capa.puissance)
		
		# Calcul de l'efficacité du type via la table du BattleManager
		var mult_type = 1.0
		if BattleManager.TABLE_TYPES.has(capa.type):
			var resistances = BattleManager.TABLE_TYPES[capa.type]
			for t in cible.espece.types:
				if resistances.has(t):
					mult_type *= resistances[t]
		# Ajustement du score selon l'avantage de type
		if mult_type > 1.0:
			score *= 3.0 # Super efficace -> Fortement favorisé
		elif mult_type == 0.0:
			score = 0.01 # Inefficace -> À éviter à tout prix
		elif mult_type < 1.0:
			score *= 0.4 # Pas très efficace -> Moins favorisé
		
		# Bonus massif si l'attaque peut mettre K.O.
		var estimation_degats = float(capa.puissance) * (float(lanceur.stats_max["atq"]) / max(1.0, float(cible.stats_max["def"])))
		if estimation_degats >= cible.pv_actuels:
			score *= 5.0
	else:
		# Petites pondérations pour les capacités de statut / soin
		score += 15.0
	
	return max(0.01, score)
