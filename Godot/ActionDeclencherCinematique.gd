extends ActionPNJData
class_name ActionDeclencherCinematique

func executer(pnj: CharacterBody2D):
	await pnj._action_declancher_cinematique()
