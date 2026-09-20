extends Resource
class_name SlotRencontreData

@export var pokemon: PokemonEspece
@export_range(1, 100) var niveau_min: int = 2
@export_range(1, 100) var niveau_max: int = 5
@export_range(0.1, 100) var pourcentage: float = 20.0
