extends ActionPNJData
class_name ActionJouerME

@export var son_me: AudioStream

func executer(pnj: CharacterBody2D):
	if son_me:
		await SoundManager.play_me(son_me)
