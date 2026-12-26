extends Area2D

@export var scene_cible: String
@export var spawn_point_cible: String
@export_enum("haut", "bas", "gauche", "droite") var direction_arrivee: String = "bas"
@export var musique_de_la_zone: AudioStream
@export var modes_transition: Array[TransitionManager.Modes] = [TransitionManager.Modes.NORMAL]

func _on_body_entered(body):
	if body.is_in_group("Joueur"):
		print("dececheent par : ", body)
		if TransitionManager:
			TransitionManager.direction_arrivee = direction_arrivee
			SoundManager.prochaine_musique = musique_de_la_zone
			TransitionManager.changer_scene(scene_cible, spawn_point_cible, modes_transition.pick_random())
