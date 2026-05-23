extends Node


func _ready() -> void:
	await get_tree().process_frame
	
	var triggers = get_tree().get_nodes_in_group("SceneTrigger")
	
	for trigger in triggers:
		if trigger.scene_cible != "":
			ResourceLoader.load_threaded_request(trigger.scene_cible)
		if trigger.musique_de_la_zone != null:
			var chemin_musique = trigger.musique_de_la_zone.resource_path
			ResourceLoader.load_threaded_request(chemin_musique)
