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
			tout_fermer()
			InterfaceInventaire.instance.state = InterfaceInventaire.instance.State.OVERWORLD
			InterfaceInventaire.instance.ouvrir()
		else:
			InterfaceInventaire.instance.fermer()
	if event.is_action_pressed("bouton_equipe"):
		if InterfaceEquipeCombat.instance.visible != true:
			tout_fermer()
			InterfaceEquipeCombat.instance.ouvrir()
			InterfaceEquipeCombat.instance.state = InterfaceEquipeCombat.instance.State.OVERWORLD
		else:
			InterfaceEquipeCombat.instance.fermer()
	if event.is_action_pressed("bouton_courrier"):
		if InterfaceCourrier.instance.visible != true:
			tout_fermer()
			InterfaceCourrier.instance.ouvrir()
		else:
			InterfaceCourrier.instance.fermer()
	if event.is_action_pressed("bouton_son"):
		if InterfaceSon.instance.visible != true:
			tout_fermer()
			InterfaceSon.instance.ouvrir()
		else:
			InterfaceSon.instance.fermer()

func _mettre_a_jour_argent():
	if not Global.personnage_actif: return
	if Global.personnage_actif.argent:
		var montant_actuel = Global.personnage_actif.argent
		label_argent.text = str(montant_actuel) + " ₽"
	else:
		label_argent.text = "0 ₽"

func tout_fermer():
	InterfaceConnexion.instance.fermer()
	InterfaceEquipeCombat.instance.fermer()
	InterfaceInventaire.instance.fermer()
	InterfaceCourrier.instance.fermer()
	InterfaceSon.instance.fermer()
	panel_menu.visible = false
