extends ActionCapacite
class_name ActionAttaqueBloquante

@export var nb_tours_min: int = 2
@export var nb_tours_max: int = 3

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.tours_bloque <= 0:
		lanceur.tours_bloque = randi_range(nb_tours_min, nb_tours_max)
		print("🌸 ", lanceur.nom, " commence sa Capacite pour ", lanceur.tours_bloque, " tours !")
	lanceur.tours_bloque -= 1
	if lanceur.tours_bloque <= 0:
		lanceur.statuts_volatils["confusion"] = randi_range(2, 5)
		print("🌀 ", lanceur.nom, " fatigue et devient confus !")
	return "OK"
