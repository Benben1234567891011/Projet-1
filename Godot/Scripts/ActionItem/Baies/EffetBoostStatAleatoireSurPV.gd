extends ActionItem
class_name EffetBoostStatAleatoireSurPV

@export_group("Configuration du Boost")
@export var stats_acceptees: Array[ModifStat.Stat] = [ModifStat.Stat.ATTAQUE, ModifStat.Stat.DEFENSE, ModifStat.Stat.ATTAQUE_SPE, ModifStat.Stat.DEFENSE_SPE, ModifStat.Stat.VITESSE, ModifStat.Stat.ESQUIVE, ModifStat.Stat.PRECISION]
@export var nombre_d_etages: int = 2
@export var seuil_pv_ratio: float = 0.25

func _init() -> void:
	self.declencheur = Trigger.SUR_PV_CHANGES

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	if _cible.pv_actuels < _cible.stats_max["pv"] * seuil_pv_ratio:
		var numero_stat_choisie = randi_range(1, stats_acceptees.size()) -1
		var stat_choisie = stats_acceptees[numero_stat_choisie]
		_cible.modifier_etage_stat(stat_choisie, nombre_d_etages)
		return true
	return false
