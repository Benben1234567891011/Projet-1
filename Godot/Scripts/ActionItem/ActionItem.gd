extends Resource
class_name ActionItem

enum Trigger {
	AUCUN,
	SUR_CALCUL_DEGATS,
	SUR_PV_CHANGES,
	SUR_STATUT_RECU,
	FIN_DE_TOUR,
	SUR_ENTREE,
	SUR_PP_EPUISE
}

@export var declencheur: Trigger = Trigger.AUCUN

func appliquer_effet(_cible: PokemonInstance = null, _contexte: Dictionary = {}) -> bool:
	return false
