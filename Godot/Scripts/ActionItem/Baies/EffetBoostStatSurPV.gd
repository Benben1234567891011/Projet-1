extends ActionItem
class_name EffetBoostStatSurPV

@export_group("Configuration du Boost")
@export var stats_concernee: Array[ModifStat] = []
@export var seuil_pv_ratio: float = 0.25

func _init() -> void:
	self.declencheur = Trigger.SUR_PV_CHANGES

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	if _cible.pv_actuels < _cible.stats_max["pv"] * seuil_pv_ratio:
		for s in stats_concernee:
			_cible.modifier_etage_stat(s.statistique, s.etages)
		return true
	return false
