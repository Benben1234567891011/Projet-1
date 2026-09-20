extends ActionItem
class_name EffetSoinSeuil

@export var seuil_pv_ratio: float = 0.5
@export_enum("MONTANT", "POURCENTAGE") var type_soin = "MONTANT"

@export_group("Montant")
@export var montant_soin: int = 0

@export_group("Pourcentage")
@export var pourcentage_soin: float = 0.25

func _init() -> void:
	self.declencheur = Trigger.SUR_PV_CHANGES

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	var ratio_actuel = float(_cible.pv_actuels) / float(_cible.stats_max["pv"])
	if ratio_actuel < seuil_pv_ratio:
		var soin = montant_soin if type_soin == "MONTANT" else floor(_cible.stats_max["pv"] * pourcentage_soin)
		_cible.pv_actuels = clampi(_cible.pv_actuels + int(soin), 0, _cible.stats_max["pv"])
		return true
	return false
