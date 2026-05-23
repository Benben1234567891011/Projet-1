extends Node2D

enum LevelName { BOURG_SEREIN }

@export_group("Réglages du Niveau")
@export var nom_du_niveau: LevelName

@export_group("Limites de la Caméra")
@export var limite_haut: int = 0
@export var limite_bas: int = 1184
@export var limite_gauche: int = 0
@export var limite_droite: int = 2016

func _ready():
	print("Niveau chargé : ", LevelName.keys()[nom_du_niveau])
