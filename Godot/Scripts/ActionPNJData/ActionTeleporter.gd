extends ActionPNJData
class_name ActionTeleporter

@export var cible_path: String = ""
@export var position_pixels: Vector2

func executer(pnj: CharacterBody2D):
	var cible = Global.get_tree().current_scene.get_node(cible_path)
	cible.global_position = position_pixels
