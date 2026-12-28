extends Control

@onready var bouton_garcon: Button = $Button2
@onready var color_rect_garcon: ColorRect = $ColorRectGarcon
@onready var bouton_fille: Button = $Button
@onready var color_rect_fille: ColorRect = $ColorRectFille
@onready var line_edit: LineEdit = $LineEdit
@onready var bouton_valider: Button = $ButtonValider
var musique_depart = preload("res://Audio/bgm/lyra.ogg")

var genre_choisi: String = ""

func _ready() -> void:
	color_rect_garcon.visible = false
	color_rect_fille.visible = false
	
	ResourceLoader.load_threaded_request("res://Scenes/Map/Maisons/interieur_maison_1_etage_1.tscn")
	
	bouton_garcon.pressed.connect(_on_garcon_choisi)
	bouton_fille.pressed.connect(_on_fille_choisi)
	bouton_valider.pressed.connect(_on_valider)

func _on_garcon_choisi():
	genre_choisi = "garcon"
	color_rect_fille.visible = false
	color_rect_garcon.visible = true

func _on_fille_choisi():
	genre_choisi = "fille"
	color_rect_garcon.visible = false
	color_rect_fille.visible = true 

func _on_valider():
	if genre_choisi == "":
		return
	if line_edit.text.strip_edges() == "":
		return
	
	bouton_valider.disabled = true
	print("Vérification du nom sur le serveur...")
	
	var nom_choisi = line_edit.text.strip_edges()
	
	SupabaseManager.verifier_nom_personnage_unique(nom_choisi, func(est_unique: bool):
		if est_unique:
			print("Succès : Le nom est libre ! Création en cours...")
			var perso = Personnage.new()
			perso.nom = line_edit.text.strip_edges()
			perso.genre = genre_choisi
			Global.personnages.append(perso)
			Global.personnage_actif = perso
			
			var msg = Message.new()
			msg.expediteur = "Maman"
			msg.destinataire = Global.joueur_nom
			msg.titre = "Bonne chance !"
			msg.contenu = "Bienvenue dans l'aventure, " + Global.joueur_nom + "!"
			msg.type = "recu"
			msg.lu = false
			Global.ajouter_message(msg)
			
			SaveManager.sauvegarder()
			MultiplayerManager.demarrer_mmo()
			SoundManager.prochaine_musique = musique_depart
			TransitionManager.instance.changer_scene("res://Scenes/Map/Maisons/interieur_maison_1_etage_1.tscn", "SpawnDepart")
		else:
			print("Échec : Ce pseudo de personnage est déjà utilisé.")
		bouton_valider.disabled = false
	)
