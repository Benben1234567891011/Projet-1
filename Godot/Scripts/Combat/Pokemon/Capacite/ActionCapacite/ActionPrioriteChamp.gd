extends ActionCapacite
class_name ActionPrioriteChamp

enum Champs {HERBU, ELECRTIFIE, PSYCHIQUE, BRUMEUX}
@export var champs_requis: Array[Champs] = [Champs.HERBU]
@export var bonus_priorite: int = 1

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func modifier_priorite(champ_actuel: String, _meteo: String, _lanceur: PokemonInstance, _cible: PokemonInstance, priorite_actuelle: int) -> int:
	for c in champs_requis:
		if champ_actuel == str(c):
			print("⚡ Priorité augmentée par le terrain : +", bonus_priorite)
			return priorite_actuelle + bonus_priorite
	return priorite_actuelle
