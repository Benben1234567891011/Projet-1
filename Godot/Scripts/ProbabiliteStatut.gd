extends Resource
class_name ProbabiliteStatut

@export var statut: CapaciteData.StatutMajeur = CapaciteData.StatutMajeur.AUCUN
@export_range(0, 100) var chance: float = 10.0
