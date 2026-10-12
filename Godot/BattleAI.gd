extends Node
class_name BattleAI

static func choisir_action_ennemie(ennemi: PokemonInstance, cible_joueur: PokemonInstance) -> BattleManager.BattleAction:
	var action = BattleManager.BattleAction.new()
	action.lanceur = ennemi
	action.cible_principale = cible_joueur
	action.type_action = "ATTAQUE"
	var capacites_valides = []
	for capa_dict in ennemi.capacites:
		if capa_dict.get("pp", 0) > 0 and capa_dict.has("data"):
			capacites_valides.append(capa_dict
			["data"])
	if not capacites_valides.is_empty():
		action.ressource = capacites_valides.pick_random()
	else:
		action.type_action = "FUITE"
	return action
