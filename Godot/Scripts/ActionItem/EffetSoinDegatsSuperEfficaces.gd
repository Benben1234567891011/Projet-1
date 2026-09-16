extends ActionItem
class_name EffetSoinDegatsSuperEfficaces

@export_group("Configuration des soins")
@export_enum("POURCENTAGE", "MONTANT") var mode_soin = "POURCENTAGE"
@export var pourcentage: float = 0.25
@export var montant: int = 0

func _init() -> void:
	self.declencheur = Trigger.SUR_CALCUL_DEGATS

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	var est_super_efficace = _contexte.get("est_super_efficace", false)
	var montant_final = _cible.stats_max["pv"] * pourcentage if mode_soin == "POURCENTAGE" else montant
	if est_super_efficace:
		_cible.pv_actuels = clampi(_cible.pv_actuels + montant_final, 0, _cible.stats_max["pv"])
		return true
	return false
