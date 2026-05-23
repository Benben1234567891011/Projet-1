extends Node2D

# Ce scrip sert juste à dire au jeu : "Je suis un endroit ou le joueur peut apparaître"


func _enter_tree():
	add_to_group("PointsApparition") # On s'inscrit dans le groupe global
	
func _exit_tree():
	remove_from_group("PointsApparition") # On se retire si on change de niveau
