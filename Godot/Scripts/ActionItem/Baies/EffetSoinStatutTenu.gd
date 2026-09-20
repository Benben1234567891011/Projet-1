extends ActionItem
class_name EffetSoinStatutTenu

@export var statuts_a_soigner: Array[CapaciteData.StatutMajeur] = [CapaciteData.StatutMajeur.PARALYSIE]

func _init() -> void:
	self.declencheur = Trigger.SUR_STATUT_RECU

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	for statut in statuts_a_soigner:
		if _cible.statut == statut:
			_cible.statut = CapaciteData.StatutMajeur.AUCUN
			_cible.nb_tours_statut = 0
			return true
	return false
