extends ActionCapacite
class_name ActionBoostSiCibleStatut

@export var statuts_requis: Array[CapaciteData.StatutMajeur] = [
	CapaciteData.StatutMajeur.POISON,
	CapaciteData.StatutMajeur.POISON_GRAVE
]
@export var multiplicateur: float = 2.0

func _init():
	moment = MomentExecution.SUR_CALCUL_PUISSANCE

func calculer_boost_puissance(_lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> float:
	if statuts_requis.has(cible.statut):
		print("🧪 Attaque : La cible a le bon statut ! Dégâts doublés.")
		return multiplicateur
	return 1.0
