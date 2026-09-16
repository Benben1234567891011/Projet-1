extends ActionItem
class_name EffetPrioriteSurPV

@export_group("Configuration de l'effet")
@export var seuil: float = 0.25

func _init() -> void:
	self.declencheur = Trigger.SUR_PV_CHANGES

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	if _cible.pv_actuels < _cible.stats_max["pv"] * seuil:
		_cible.statuts_volatils["priorite"] = true
		return true
	return false
