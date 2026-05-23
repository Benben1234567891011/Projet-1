extends Control

@onready var pseudo: LineEdit = $LineEditPseudo
@onready var mdp: LineEdit = $LineEditMpd
@onready var confirmer: Button = $ButtonConnexion
@onready var creer: Button = $ButtonCreer
@onready var btn_visble: Button = $ButtonVisible

func _ready() -> void:
	ResourceLoader.load_threaded_request("res://Scenes/creation_compte.tscn")
	ResourceLoader.load_threaded_request("res://Scenes/liste_personnages.tscn")
	confirmer.pressed.connect(_on_connexion_pressed)
	creer.pressed.connect(_on_aller_a_creation)
	btn_visble.pressed.connect(_on_mdp_visible)
	if SupabaseManager:
		SupabaseManager.connexion_reussie.connect(_on_succes)
		SupabaseManager.connexion_echouee.connect(_on_error)
	var save = SaveManager.charger_identifiants()
	if save.has("id") and save.has("pass"):
		pseudo.text = save["id"]
		mdp.text = save["pass"]
		print("Identifiants chargés depuis l'appareil.")

func _on_connexion_pressed():
	var v_pseudo = pseudo.text.strip_edges()
	var v_mdp = mdp.text
	if v_pseudo == "" or v_mdp == "": return
	
	Global.compte_pseudo = v_pseudo
	
	SupabaseManager.connecter(v_pseudo, v_mdp)

func _on_mdp_visible():
	mdp.secret = !mdp.secret

func _on_succes():
	# On sauvegarde les identifiants pour le "rester connecté"
	SaveManager.sauvegarder_identifiants(pseudo.text, mdp.text)
	
	# Direction la suite !
	TransitionManager.instance.changer_scene("res://Scenes/liste_personnages.tscn", "")

func _on_error(msg):
	if msg == "OFFLINE":
		_tenter_connexion_hors_ligne()
	else:
		print("Erreur de connexion : ", msg)

func _on_aller_a_creation():
	TransitionManager.instance.changer_scene("res://Scenes/creation_compte.tscn", "")

func _tenter_connexion_hors_ligne():
	# 1. On récupère les identifiants enregistrés sur le tel lors de la dernière connexion réussie
	var local_info = SaveManager.charger_identifiants()
	
	if local_info.has("id") and local_info.has("pass"):
		# 2. On vérifie si ce que l'utilisateur tape correspond au cach
		var v_pseudo = pseudo.text.strip_edges()
		var v_mdp = mdp.text
		if v_pseudo == local_info["id"] and v_mdp == local_info["pass"]:
			print("Identifiants corrects (Cache local). Entrée hors-ligne.")
			Global.compte_pseudo = v_pseudo
			Global.charger_hors_ligne()
		else:
			print("Mauvais identifiants pour le mode hors-ligne.")
	else:
		print("Aucune donnée de connexion locale trouvée. Connectez-vous une fois avec internet.")
