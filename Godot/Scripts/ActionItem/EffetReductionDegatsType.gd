extends ActionItem
class_name EffetReductionDegatsType

@export_group("Paramètres de la baie")
@export var type_concerne: PokemonEspece.PokemonType = PokemonEspece.PokemonType.FEU
@export var multiplicateur_degats: float = 0.5

func _init() -> void:
	self.declencheur = Trigger.SUR_CALCUL_DEGATS

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	var type_attaque = _contexte.get("type_attaque", -1)
	var est_super_efficace = _contexte.get("est_super_efficace", false)
	if type_attaque == type_concerne and est_super_efficace:
		if "degats" in _contexte:
			_contexte["degats"] = int(_contexte["degats"] * multiplicateur_degats)
		return true
	return false
