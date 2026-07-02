extends ActionCombatData
class_name ActionBoostTypePV

@export var type_requis: CapaciteData.MoveType = CapaciteData.MoveType.PLANTE
@export var multiplicateur: float = 1.5
@export var seuil_pv_ratio: float = 0.33

func executer_boost(porteur: PokemonInstance, capacite: CapaciteData) -> float:
	if capacite.type != type_requis: return 1.0
	var ratio_actuel = float(porteur.pv_actuels) / float(porteur.stats_max["pv"])
	if ratio_actuel <= seuil_pv_ratio:
		return multiplicateur
	return 1.0
