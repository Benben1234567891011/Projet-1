extends CanvasLayer
class_name InterfaceEquipeCombat

static var instance: InterfaceEquipeCombat

@onready var bouton_fermer: Button = $BoutonFermer

var peut_modif_equipe: bool = true

func _ready():
	visible = false
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		slot.p_index = i
	actualiser_interface()
	bouton_fermer.pressed.connect(fermer)

func _init() -> void:
	instance = self

func ouvrir():
	visible = true
	actualiser_interface()

func fermer():
	visible = false

func actualiser_interface():
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		if i < Global.equipe_objets.size():
			slot.actualiser(Global.equipe_objets[i])
		else:
			slot.actualiser(null)

func fermer_tous_les_menus():
	for slot in $Slots.get_children():
		if slot.has_node("PanelResume"):
			slot.get_node("PanelResume").visible = false
