extends BaseEtapeCinematique
class_name CineJouerME

@export var me_stream: AudioStream = null

func executer(manager: Node):
	await manager._etape_jouer_me(me_stream)
