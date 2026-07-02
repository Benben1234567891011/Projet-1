extends ActionCapacite
class_name ActionBoostSiStatut

@export var statuts_declencheurs: Array[CapaciteData.StatutMajeur] = [
	CapaciteData.StatutMajeur.POISON,
	CapaciteData.StatutMajeur.PARALYSIE,
	CapaciteData.StatutMajeur.BRULURE
]
@export var multiplicateur: float = 2.0

func _init():
	moment = MomentExecution.SUR_CALCUL_PUISSANCE

func calculer_boost_puissance(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> float:
	if statuts_declencheurs.has(lanceur.statut):
		print("Statut : Puissance multipliee !")
		return multiplicateur
	return 1.0
