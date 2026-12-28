extends ActionItem
class_name EfffetSoinPP

@export var montant_restaure: int = 10

func _init() -> void:
	self.declencheur = Trigger.SUR_PP_EPUISE

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	for capa_dict in _cible.capacites:
		if capa_dict["pp"] <= 0:
			capa_dict["pp"] = clampi(capa_dict["pp"] + montant_restaure, 0, capa_dict["pp_max"])
			return true
	return false
