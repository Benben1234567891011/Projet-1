extends ActionPNJData
class_name ActionTeleporter

@export var cible: Node2D
@export var position_pixels: Vector2

func executer(pnj: CharacterBody2D):
	cible.global_position = position_pixels
