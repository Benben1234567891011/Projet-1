extends BaseEtapeCinematique
class_name CineDialogue

@export var nom: String = ""
@export_multiline var texte: String = ""

func executer(manager: Node):
	await manager._etape_dialogue(nom, texte)
