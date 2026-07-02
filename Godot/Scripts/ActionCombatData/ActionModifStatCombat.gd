extends ActionCombatData
class_name ActionModifStatCombat

@export_enum("adversaire", "porteur") var cible = "adversaire"
@export_enum("attaque", "defense", "attaque speciale", "defense speciale", "vitesse", "precision", "esquive") var stat: String = "attaque"
@export var etages: int = 0

func executer_effet(porteur: Resource, adversaire: Resource):
	var cible_finale = adversaire
	if cible == "adversaire":
		cible_finale = adversaire
	else:
		cible_finale = porteur
	cible_finale.modifier_etage_stat(stat, etages)
