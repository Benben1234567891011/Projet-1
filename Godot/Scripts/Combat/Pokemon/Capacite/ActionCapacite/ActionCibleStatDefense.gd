extends ActionCapacite
class_name ActionCibleStatDefense

@export var defense_alternative: ModifStat.Stat = ModifStat.Stat.DEFENSE

func _init():
	moment = MomentExecution.SUR_CALCUL_PUISSANCE

func get_stat_defense_alternative() ->  ModifStat.Stat:
	return defense_alternative
	
