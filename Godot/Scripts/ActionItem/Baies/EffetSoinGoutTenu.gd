extends ActionItem
class_name EffetSoinGoutTenu

@export var seuil_ratio: float = 0.25
@export var ratio_soin: float = 0.3333333333333333333
@export var saveur_baie: NatureData.Gouts = NatureData.Gouts.EPICE

func _init() -> void:
	self.declencheur = Trigger.SUR_STATUT_RECU

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	var ratio_actuel = float(_cible.pv_actuels) / float(_cible.stats_max["pv"])
	if ratio_actuel < seuil_ratio:
		var montant_soin = floor(_cible.stats_max["pv"] * ratio_soin)
		_cible.pv_actuels = clampi(_cible.pv_actuels + int(montant_soin), 0, _cible.stats_max["pv"])
		if _cible.nature.gout_deteste == saveur_baie:
			BattleManager.appliquer_statut_volatil(_cible, "confusion", randi_range(2, 5))
		return true
	return false
