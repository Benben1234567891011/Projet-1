extends Control

@onready var email: LineEdit = $LineEditEmail
@onready var pseudo: LineEdit = $LineEditPseudo
@onready var mdp: LineEdit = $LineEditMpd
@onready var mdp2 = $LineEditMpd2
@onready var confirmer: Button = $ButtonCreer
@onready var connexion: Button = $ButtonConnexion
@onready var btn_visible_1: Button = $ButtonVisible
@onready var btn_visible_2: Button = $ButtonVisible2

func _ready() -> void:
	ResourceLoader.load_threaded_request("res://Scenes/connexion_compte.tscn")
	ResourceLoader.load_threaded_request("res://Scenes/SelectionPersonnage.tscn")
	confirmer.pressed.connect(_on_bouton_creer_pressed)
	connexion.pressed.connect(_on_aller_a_connexion)
	btn_visible_1.pressed.connect(_on_mdp1_visible)
	btn_visible_2.pressed.connect(_on_mdp2_visible)
	if SupabaseManager:
		print("oksupabase")
		SupabaseManager.inscription_reussie.connect(_on_succes)

func _on_mdp1_visible():
	mdp.secret = !mdp.secret

func _on_mdp2_visible():
	mdp2.secret = !mdp2.secret

func _on_bouton_creer_pressed() -> void:
	var v_email = email.text.strip_edges()
	var v_pseudo = pseudo.text.strip_edges()
	var v_mdp = mdp.text
	var v_conf = mdp2.text
	
	# 1. Vérifications
	if v_pseudo.length() < 3 or "@" in v_pseudo:
		print("erreurpseudo")
		return
	if v_mdp.length() < 6:
		print("erreurmdpt")
		return
	if v_mdp != v_conf:
		print("erreurmdp2")
		return
	if not "@" in v_email:
		print("erreuremail")
		return
	
	# L'astuce : Faux email pour l'Auth, mais on garde le vrai pour la table
	var email_technique = v_pseudo.to_lower() + "@aovena.com"
	
	Global.compte_email = v_email
	Global.compte_pseudo = v_pseudo
	
	SupabaseManager.inscrire(email_technique, v_pseudo, v_mdp, v_email)

func _on_succes():
	# Sauvegarde locale automatique pour "Rester connecté"
	SaveManager.sauvegarder_identifiants(pseudo.text, mdp.text)
	
	print("ok")
	
	# Direction la suite !
	TransitionManager.instance.changer_scene("res://Scenes/SelectionPersonnage.tscn", "")

func _on_aller_a_connexion():
	TransitionManager.instance.changer_scene("res://Scenes/connexion_compte.tscn", "")
