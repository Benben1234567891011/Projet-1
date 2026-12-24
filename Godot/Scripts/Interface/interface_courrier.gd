extends CanvasLayer

class_name InterfaceCourrier

@onready var bouton_recus = $BoutonRecus
@onready var bouton_envoyes = $BoutonEnvoyes
@onready var bouton_envoyer = $BoutonEnvoyer
@onready var bouton_fermer = $BoutonFermer
@onready var liste_messages = $ScrollContainer/VBoxContainer

@onready var panel_recu = $PanelRecu
@onready var label_expediteur = $PanelRecu/LabelExpediteur
@onready var label_titre = $PanelRecu/LabelTitre
@onready var label_date = $PanelRecu/LabelDate
@onready var contenu = $PanelRecu/RichTextLabel

@onready var panel_envoye = $PanelEnvoye
@onready var label_destinataire = $PanelEnvoye/LabelDestinataire
@onready var label_titre_envoye = $PanelEnvoye/LabelTitre
@onready var rich_text_label_contenu = $PanelEnvoye/RichTextLabelContenu

@onready var panel_envoyer = $PanelEnvoyer
@onready var line_edit_destinataire = $PanelEnvoyer/LineEditDestinataire
@onready var line_edit_titre = $PanelEnvoyer/LineEditTitre
@onready var text_edit_contenu = $PanelEnvoyer/TextEditContenu
@onready var bouton_envoyer_message = $PanelEnvoyer/ButtonEnvoyerMessage

var onglet_actuel: String = "recus"

static var instance: InterfaceCourrier

func _ready():
	instance = self
	visible = false
	bouton_recus.pressed.connect(func(): _changer_onglet("recus"))
	bouton_envoyes.pressed.connect(func(): _changer_onglet("envoyes"))
	bouton_envoyer.pressed.connect(func(): _changer_onglet("envoyer"))
	bouton_fermer.pressed.connect(fermer)
	bouton_envoyer_message.pressed.connect(_on_bouton_envoyer_message_pressed)

func ouvrir():
	visible = true
	panel_envoye.visible = false
	panel_envoyer.visible = false
	_changer_onglet("recus")

func fermer():
	visible = false

func _changer_onglet(onglet: String):
	onglet_actuel = onglet
	_vider_detail()
	SupabaseManager.rafraichir_sauvegarde_cloud(func(succes: bool):
		_rafraichir_liste()
	)

func _rafraichir_liste():
	for enfant in liste_messages.get_children():
		enfant.queue_free()
	
	var msgs = []
	if onglet_actuel == "recus":
		panel_recu.visible = true
		panel_envoye.visible = false
		panel_envoyer.visible = false
		msgs = Global.get_messages_recus()
	elif onglet_actuel == "envoyes":
		panel_recu.visible = false
		panel_envoye.visible = true
		panel_envoyer.visible = false
		msgs = Global.get_messages_envoyes()
	else:
		panel_recu.visible = false
		panel_envoye.visible = false
		panel_envoyer.visible = true
	
	for msg in msgs:
		var btn = Button.new()
		btn.text = msg.titre
		btn.pressed.connect(func(): _afficher_message(msg))
		btn.add_theme_font_override("font", load("res://pokemon-emerald.ttf"))
		btn.add_theme_font_size_override("font_size", 30)
		liste_messages.add_child(btn)

func _afficher_message(msg: Message):
	if onglet_actuel == "recus":
		msg.lu = true
		label_expediteur.text = "Expéditeur : " + msg.expediteur
		label_titre.text = "Titre : " + msg.titre
		label_date.text = "Date : " + msg.date
		contenu.text = msg.contenu
	elif onglet_actuel == "envoyes":
		label_destinataire.text = "Destinataire : " + msg.destinataire
		label_titre_envoye.text = "Titre : " + msg.titre
		rich_text_label_contenu.text = msg.contenu

func _vider_detail():
	label_expediteur.text = "Expéditeur :"
	label_titre.text = "Titre :"
	label_date.text = "Date :"
	contenu.text = ""

func _on_bouton_envoyer_message_pressed():
	var nouveau_msg = Message.new()
	nouveau_msg.id = _get_date_actuelle()
	nouveau_msg.expediteur = Global.personnage_actif.nom
	nouveau_msg.destinataire = line_edit_destinataire.text
	nouveau_msg.titre = line_edit_titre.text
	nouveau_msg.contenu = text_edit_contenu.text
	nouveau_msg.date = _get_date_actuelle()
	nouveau_msg.type = "envoye"
	
	bouton_envoyer.disabled = true
	
	SupabaseManager.envoyer_message_cloud(line_edit_destinataire.text, nouveau_msg, func(succes: bool):
		if succes:
			print("Le destinataire existe ! On valide l'envoi dans notre boîte locale.")
			Global.ajouter_message(nouveau_msg)
			SaveManager.sauvegarder()
		else:
			print("Impossible d'envoyer : ce destinataire n'existe pas !")
		bouton_envoyer.disabled = false
	)
	
	line_edit_destinataire.text = ""
	line_edit_titre.text = ""
	text_edit_contenu.text = ""

func _get_date_actuelle():
	var datetime = Time.get_datetime_dict_from_system()
	return "%02d/%02d/%04d %02dh%02dmin%02ds" % [datetime.day, datetime.month, datetime.year, datetime.hour, datetime.minute, datetime.second]
