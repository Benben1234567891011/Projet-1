extends Node


func _ready() -> void:
	await get_tree().process_frame
	
	var triggers = get_tree().get_nodes_in_group("SceneTrigger")
	
	for trigger in triggers:
		if trigger.scene_cible != "":
			ResourceLoader.load_threaded_request(trigger.scene_cible)
