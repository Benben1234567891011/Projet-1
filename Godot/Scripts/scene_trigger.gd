extends Area2D

@export var scene_cible: String
@export var spawn_point_cible: String
@export_enum("haut", "bas", "gauche", "droite") var direction_arrivee: String = "bas"
@export var musique_de_la_zone: AudioStream
@export var mode_transition: TransitionManager.Modes = TransitionManager.Modes.NORMAL

func _on_body_entered(body):
	if body.is_in_group("Joueur"):
		if TransitionManager:
			OS.set_environment("DIRECTION_ARRIVEE", direction_arrivee)
			SoundManager.prochaine_musique = musique_de_la_zone
			TransitionManager.changer_scene(scene_cible, spawn_point_cible, mode_transition)
		else:
			OS.set_environment("PROCHAIN_SPAWN", spawn_point_cible)
			get_tree().change_scene_to_file(scene_cible)
