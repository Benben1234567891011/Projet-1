extends ActionCapacite
class_name ActionForceNature

@export var mapping_environnements: Dictionary = {
	"BATIMENTS_CHEMINS_DES_VILLES": null,
	"GROTTES": null,
	"GROTTES_ENNEIGEES_GLACEES": null,
	"HAUTES_HERBES_FLEURS_ROUTE": null,
	"NEIGE": null,
	"OCEAN_GROTTES_DE_LA_PLAGE": null,
	"PARC_VOLCANIQUE": null,
	"STEPPES": null,
	"ULTRA-DIMENSION": null,
	"HAUTE_ATMOSPHERE": null
}
@export var mapping_champs: Dictionary = {
	"CHAMP_BRUMEUX": null,
	"CHAMP_ELECTRIFIE": null,
	"CHAMP_PSYCHIQUE": null,
	"CHAMP_HERBU": null
}

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	var battle = lanceur.get_tree().root.find_child("BattleManager", true, false)
	if not battle: return "OK"
	var capa_finale: CapaciteData = null
	if battle.terrain_actuel != "NORMAL" and mapping_champs.has(battle.terrain_actuel):
		capa_finale = mapping_champs[battle.terrain_actuel]
	elif mapping_environnements.has(battle.environnement_actuel):
		capa_finale = mapping_environnements[battle.environnement_actuel]
	if capa_finale:
		print("🌿 Force Nature se transforme en ", capa_finale.nom, " !")
		return "TRANSFORMER_" + capa_finale.resource_path
	return "OK"
