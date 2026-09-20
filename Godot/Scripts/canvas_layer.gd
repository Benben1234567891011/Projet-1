extends CanvasLayer

@onready var panel_menu: Panel = $PanelMenu
@onready var bouton_courrier: TouchScreenButton = $PanelMenu/Bouton_courrier
@onready var bouton_son: TouchScreenButton = $PanelMenu/Bouton_son
@onready var bouton_menu_sac: TouchScreenButton = $PanelMenu/bouton_sac
@onready var bouton_sac: TouchScreenButton = $bouton_sac
@onready var label_argent: Label = $LabelArgent

func _ready() -> void:
	panel_menu.visible = false
	bouton_sac.visible = false
	bouton_menu_sac.visible = false
	bouton_courrier.pressed.connect(_on_ouvrir_courrier)
	bouton_son.pressed.connect(_on_ouvrir_son)

func _process(delta: float) -> void:
	if Global.personnage_actif and Global.personnage_actif.etat_jeu.has("mere_a_donne_sac"):
		if Global.personnage_actif.etat_jeu["mere_a_donne_sac"] == true:
			bouton_sac.visible = true
			bouton_menu_sac.visible = true
		else:
			bouton_sac.visible = false
			bouton_menu_sac.visible = false
	else:
		bouton_sac.visible = false
		bouton_menu_sac.visible = false
	_mettre_a_jour_argent()

func _input(event):
	if event.is_action_pressed("bouton_b"):
		panel_menu.visible = false
	if event.is_action_pressed("bouton_menu"):
		if panel_menu.visible != true:
			panel_menu.visible = true
		else:
			panel_menu.visible = false
	if event.is_action_pressed("bouton_sac"):
		if InterfaceInventaire.instance.visible != true:
			InterfaceInventaire.instance.ouvrir()
		else:
			InterfaceInventaire.instance.fermer()
	if event.is_action_pressed("bouton_equipe"):
		if InterfaceEquipe.instance.visible != true:
			InterfaceEquipe.instance.ouvrir()
		else:
			InterfaceEquipe.instance.fermer()

func _on_ouvrir_courrier():
	if not panel_menu.visible: return
	panel_menu.visible = false
	var interface_courrier = get_tree().root.find_child("InterfaceCourrier", true, false)
	if interface_courrier:
		interface_courrier.ouvrir()
	else:
		print("Erreur : InterfaceCourrier introuvable ! Vérifie le nom du nœud.")

func _on_ouvrir_son():
	if not panel_menu.visible: return
	panel_menu.visible = false
	var interface_son = get_tree().root.find_child("InterfaceSon", true, false)
	if interface_son:
		interface_son.ouvrir()
	else:
		print("Erreur : InterfaceSon introuvable ! Vérifie le nom du nœud.")

func _mettre_a_jour_argent():
	if not Global.personnage_actif: return
	if Global.personnage_actif.argent:
		var montant_actuel = Global.personnage_actif.argent
		label_argent.text = str(montant_actuel) + " ₽"
	else:
		label_argent.text = "0 ₽"
