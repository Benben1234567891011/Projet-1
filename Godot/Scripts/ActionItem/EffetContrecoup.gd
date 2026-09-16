extends ActionItem
class_name EffetContrecoup

@export_group("Configuration de l'effet")
@export var categorie: CapaciteData.Categorie = CapaciteData.Categorie.PHYSIQUE
@export var valeur_recul: float = 0.125

func _init() -> void:
	self.declencheur = Trigger.SUR_CALCUL_DEGATS

func appliquer_effet(_cible: PokemonInstance, _contexte: Dictionary = {}) -> bool:
	var categorie_utilisee = _contexte.get("categorie", 0)
	var adversaire = _contexte.get("lanceur", null)
	if categorie_utilisee == categorie:
		var degats_finaux = int(adversaire.stats_max["pv"] * valeur_recul)
		adversaire.pv_actuels = clampi(adversaire.pv_actuels - degats_finaux, 0, adversaire.stats_max["pv"])
		return true
	return false
