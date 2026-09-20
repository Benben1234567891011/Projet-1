extends ActionItem
class_name EffetSoinStatutVolatilTenu

@export var statut_volatil: String = ""

func _init() -> void:
	self.declencheur = Trigger.SUR_STATUT_RECU

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	if _cible.statuts_volatils.has(statut_volatil):
		_cible.statuts_volatils.erase(statut_volatil)
		return true
	return false
