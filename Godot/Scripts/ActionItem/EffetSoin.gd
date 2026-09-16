extends ActionItem
class_name EffetSoinPV

@export_enum("MONTANT", "POURCENTAGE") var type_soin = "MONTANT"

@export_group("Montant")
@export var montant_soin: int = 20

@export_group("Pourcentage")
@export_range(0, 100) var pourcentage_soin: int = 25

func appliquer_effet(_cible: Resource, _contexte: Dictionary = {}) -> bool:
	if not "pv_actuels" in _cible or not "stats_max" in _cible: return false
	if _cible.pv_actuels >= _cible.stats_max["pv"]: return false
	var montant_final = 0
	if type_soin == "MONTANT":
		montant_final = montant_soin
	else:
		montant_final = floor(_cible.stats_max["pv"] * (pourcentage_soin/100.0))
	if type_soin == "POURCENTAGE" and montant_final == 0:
		montant_final = 1
	if montant_final <= 0: return false
	_cible.pv_actuels = clampi(_cible.pv_actuels + montant_final, 0, _cible.stats_max["pv"])
	print("💊 Soin de ", montant_final, " PV sur ", _cible.nom)
	return true
