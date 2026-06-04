extends Control

@onready var conteneur_liste: VBoxContainer = $ScrollContainer/VBoxContainer
@onready var nouveau: Button = $ButtonNouveau
@onready var deco: Button = $ButtonDeconnexion
var musique_depart = preload("res://Audio/bgm/lyra.ogg")

func _ready():
	ResourceLoader.load_threaded_request("res://Scenes/SelectionPersonnage.tscn")
	ResourceLoader.load_threaded_request("res://Scenes/connexion_compte.tscn")
	ResourceLoader.load_threaded_request("res://Scenes/Maisons/interieur_maison_1_etage_1.tscn")
	nouveau.pressed.connect(_on_nouveau_perso)
	deco.pressed.connect(_on_deconnexion)
	
	if Global.est_pret:
		print("UI : Les persos sont déjà là.")
		print("UI Web: Nombre de persos détectés = ", Global.personnages.size())
		_generer_boutons()
	else:
		print("Attente du signal personnages_prets...")
		if not Global.personnages_prets.is_connected(_generer_boutons):
			Global.personnages_prets.connect(_generer_boutons)

func _generer_boutons():
	# On s'assure de ne pas connecter le signal deux fois
	if Global.personnages_prets.is_connected(_generer_boutons):
		Global.personnages_prets.disconnect(_generer_boutons)
	# Nettoie la liste actuelle
	for enfant in conteneur_liste.get_children():
		enfant.queue_free()
	
	if Global.personnages.is_empty():
		print("ERREUR : La liste Global.personnages est vide au moment de l'affichage !")
		return
	
	for perso in Global.personnages:
		print("Affichage du bouton pour : ", perso.nom)
		var btn = Button.new()
		
		var style_rouge = StyleBoxFlat.new()
		style_rouge.bg_color = Color(0.8, 0.1, 0.1)
		style_rouge.set_corner_radius_all(10)
		style_rouge.set_border_width_all(2)
		style_rouge.border_color = Color.WHITE
		
		var style_hover = style_rouge.duplicate()
		style_hover.bg_color = Color(1.0, 0.2, 0.2)
		
		btn.add_theme_stylebox_override("normal", style_rouge)
		btn.add_theme_stylebox_override("hover", style_hover)
		btn.add_theme_stylebox_override("pressed", style_rouge)
		
		btn.text = perso.nom
		btn.custom_minimum_size.y = 100
		
		btn.add_theme_color_override("font_color", Color.WHITE)
		btn.add_theme_font_size_override("font_size", 50)
		btn.add_theme_font_override("font", load("res://pokemon-emerald.ttf"))
			
		# Quand on clique, on charge ce perso précis
		btn.pressed.connect(func(): _lancer_partie(perso))
		conteneur_liste.add_child(btn)

func _lancer_partie(perso_objet: Personnage):
	Global.personnage_actif = perso_objet
	MultiplayerManager.demarrer_mmo()
	SoundManager.prochaine_musique = musique_depart
	Global.set_etat("mere_a_donne_sac", false)
	Global.personnage_actif.argent = 0
	if "aller_chercher_rival" in Global.personnage_actif.etat_jeu:
		Global.set_etat("aller_chercher_rival", "")
	Global.personnage_actif.rival_nom = ""
	TransitionManager.instance.changer_scene("res://Scenes/Maisons/interieur_maison_1_etage_1.tscn", "SpawnDepart")

func _on_nouveau_perso():
	TransitionManager.instance.changer_scene("res://Scenes/SelectionPersonnage.tscn", "")

func _on_deconnexion():
	SupabaseManager.est_connecte = false
	TransitionManager.instance.changer_scene("res://Scenes/connexion_compte.tscn", "")
