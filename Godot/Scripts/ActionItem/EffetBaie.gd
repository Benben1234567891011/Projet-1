extends ActionItem
class_name EffetBaie

enum Fermete {
	TRES_TENDRE,
	TENDRE,
	FERME,
	TRES_FERME,
	SUPER_FERME
}

@export var fermete: Fermete = Fermete.FERME

@export var epicee: bool = true
@export var seche: bool = true
@export var sucree: bool = true
@export var amere: bool = true
@export var acide: bool = true
