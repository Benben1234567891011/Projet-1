extends Node

var input_vector = Vector2.ZERO

@onready var Joueur = $".."
@onready var joystick = $"../InterfaceMobile/VirtualJoystick"

func _ready() :
	if OS.has_feature("pc") and not DisplayServer.is_touchscreen_available():
		$"../InterfaceMobile".hide()
		
func _process(_delta: float) -> void: 
	
	var h = Input.get_axis("ui_left", "ui_right")
	var v = Input.get_axis("ui_up", "ui_down")
	
	# 1. JOYSTICK (Priorité absolue)
	if joystick and joystick.is_pressed:
		h = joystick.output.x
		v = joystick.output.y
		
	if abs(h) > abs(v):
		input_vector = Vector2(sign(h), 0)
	elif abs(v) > 0:
		input_vector = Vector2(0, sign(v))
	else :
		input_vector = Vector2.ZERO
			
	# 3. ENVOI DE L'ORDRE AU NOEUDMOUVEMENT
	var mouvement_node = get_parent().get_node("Mouvement")
	
	if TransitionManager._en_transition == false:
		if mouvement_node:
			if input_vector != Vector2.ZERO:
				# Envoie la direction  (Haut, Bas, Gauche ou Droite)
				mouvement_node.ecouter_input_continu(input_vector)
			else:
				# COMMANDE D'ARRET : Règle ton problème d'animation
				mouvement_node.est_a_l_arret()
		else :
			print("ERREUR : Le noeud Mouvement est introuvable")
	
