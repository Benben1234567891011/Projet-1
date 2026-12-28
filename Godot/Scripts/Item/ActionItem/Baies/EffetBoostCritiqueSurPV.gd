extends ActionItem
class_name EffetBoostCritiqueSurPV

@export_group("Configuration du Boost")
@export var nombre_d_etages: int = 1
@export var seuil_pv_ratio: float = 0.25

func _init() -> void:
	self.declencheur = Trigger.SUR_PV_CHANGES

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	if _cible.pv_actuels < _cible.stats_max["pv"] * seuil_pv_ratio:
		_cible.modifier_taux_critique(nombre_d_etages)
		return true
	return false
