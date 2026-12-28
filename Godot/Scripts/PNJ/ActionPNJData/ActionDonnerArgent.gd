extends ActionPNJData
class_name ActionDonnerArgent

@export var montant: int = 0

func executer(pnj: CharacterBody2D):
	if montant > 0:
		Global.ajouter_argent(montant)
