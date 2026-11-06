extends ActionCapacite
class_name ActionMultiFrappe

@export var chances: Dictionary = {
	2: 35, # 2 coups : 35%
	3: 35, # 3 coups : 35%
	4: 15, # 4 coups : 15%
	5: 15 # 5 coups : 15%
}

func _init():
	moment = MomentExecution.SUR_PROPRIETES

func calculer_nombre_de_coups() -> int:
	var jet_de_des = randi_range(1, 100)
	var cumul = 0
	
	for nb_coups in chances.keys():
		cumul += chances[nb_coups]
		if jet_de_des <= cumul:
			return nb_coups
	return 2
