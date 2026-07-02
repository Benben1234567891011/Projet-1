extends ActionCapacite
class_name ActionVampigraine

@export var type_immunise: CapaciteData.MoveType = CapaciteData.MoveType.PLANTE

func executer_effet_special(lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if cible.espece.type_1 == type_immunise or cible.espece.type_2 == type_immunise:
		print("❌ ", cible.nom, " est de type Plante, Vampigraine échoue !")
		return "ECHEC"
	if cible.statuts_volatils.has("vampigraine"):
		print("❌ ", cible.nom, " a déjà une Vampigraine !")
		return "ECHEC"
	cible.statuts_volatils["vampigraine"] = lanceur
	print("🌱 Une graine a été plantée sur ", cible.nom, " !")
	return "OK"
