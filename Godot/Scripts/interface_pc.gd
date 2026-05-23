extends CanvasLayer

@onready var bouton_courrier = $BoutonCourrier
@onready var bouton_fermer = $BoutonFermer

func _ready() -> void:
	visible = false
	bouton_courrier.pressed.connect(_on_courrier)
	bouton_fermer.pressed.connect(_on_fermer)

func _on_courrier():
	visible = false
	var interface_courrier = get_tree().current_scene.find_child("InterfaceCourrier", true, false)
	if interface_courrier:
		interface_courrier.ouvrir()

func _on_fermer():
	visible = false
