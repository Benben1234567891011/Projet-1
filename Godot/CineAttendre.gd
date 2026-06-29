extends BaseEtapeCinematique
class_name CineAttendre

@export var duree_secondes: float = 1.0

func executer(manager: Node):
	await manager.get_tree().create_timer(duree_secondes).timeout
