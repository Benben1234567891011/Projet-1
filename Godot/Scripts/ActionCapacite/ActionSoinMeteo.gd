extends ActionCapacite
class_name ActionSoinMeteo

@export_group("Soins par défaut (Sans météo)")
@export_range(0.0, 1.0) var ratio_normal: float = 0.5

@export_group("Modificateurs météo")
@export var ratios_meteo: Dictionary = {
	"SOLEIL": 0.66,
	"PLUIE": 0.25,
	"GRELE": 0.25,
	"TEMPETE_SABLE": 0.25
}

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String) -> String:
	if not "pv_actuels" in lanceur: return "ECHEC"
	var ratio = ratio_normal
	if ratios_meteo.has(meteo_actuelle):
		ratio = ratios_meteo[meteo_actuelle]
	var montant_soin = floor(lanceur.stats_max["pv"] * ratio)
	if montant_soin <= 0: montant_soin = 1
	var anciens_pv = lanceur.pv_actuels
	lanceur.pv_actuels = clampi(lanceur.pv_actuels + montant_soin, 0, lanceur.stats_max["pv"])
	var soin_reel = lanceur.pv_actuels - anciens_pv
	print("🌿 ", lanceur.nom, " a récupéré ", soin_reel, " PV (Météo : ", meteo_actuelle, ")")
	return "OK"
