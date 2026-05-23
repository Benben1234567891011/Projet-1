extends Node

func changer_scene(chemin_scene: String, nom_spawn: String):
	if TransitionManager.instance:
		TransitionManager.instance.changer_scene(chemin_scene, nom_spawn)
