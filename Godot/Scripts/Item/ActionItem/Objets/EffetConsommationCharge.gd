extends ActionItem
class_name EffetConsommationCharge

func _init() -> void:
	self.declencheur = Trigger.AUCUN

func appliquer_effet(_cible: PokemonInstance = null, _contexte: Dictionary = {}) -> bool:
	return true
