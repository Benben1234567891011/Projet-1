extends Node2D

func interagir():
	var interface_pc = get_tree().current_scene.find_child("InterfacePC", true, false)
	if interface_pc:
		interface_pc.visible = true
