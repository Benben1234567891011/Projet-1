extends ActionPNJData
class_name ActionDeclencherCinematique

@export var _script: ScriptCinematique

func executer(pnj: CharacterBody2D):
	if _script:
		await pnj._action_declencher_cinematique(_script)
