extends ActionItem
class_name EffetExtensionDuree

@export_enum("METEO", "PROTECTION") var type_concerne = "METEO"
@export var bonus_duree: int = 3

func appliquer_effet(_cible: PokemonInstance = null, _contexte: Dictionary = {}) -> bool:
	var cible_type = _contexte.get("type", "")
	if cible_type == type_concerne:
		if "duree" in _contexte:
			_contexte["duree"] += bonus_duree
			return true
	return false
