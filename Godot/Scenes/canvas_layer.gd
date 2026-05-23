extends CanvasLayer

@onready var panel_menu: Panel = $PanelMenu
@onready var bouton_courrier: TouchScreenButton = $PanelMenu/Bouton_courrier

func _ready() -> void:
	panel_menu.visible = false
	bouton_courrier.pressed.connect(_on_ouvrir_courrier)

func _input(event):
	if event.is_action_pressed("bouton_b"):
		panel_menu.visible = false
	if event.is_action_pressed("bouton_menu"):
		if panel_menu.visible != true:
			panel_menu.visible = true
		else:
			panel_menu.visible = false

func _on_ouvrir_courrier():
	if not panel_menu.visible: return
	panel_menu.visible = false
	var interface_courrier = get_tree().root.find_child("InterfaceCourrier", true, false)
	if interface_courrier:
		interface_courrier.ouvrir()
	else:
		print("Erreur : InterfaceCourrier introuvable ! Vérifie le nom du nœud.")
