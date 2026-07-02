extends Resource
class_name ModifStat

enum Stat { ATTAQUE, DEFENSE, ATTAQUE_SPE, DEFENSE_SPE, VITESSE, ESQUIVE, PRECISION, AUCUNE }

@export var statistique: Stat = Stat.ATTAQUE
@export_range(-6, 6) var etages: int = 1
@export_range(0, 100) var chances: float = 100.0
