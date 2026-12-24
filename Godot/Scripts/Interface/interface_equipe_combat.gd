extends CanvasLayer
class_name InterfaceEquipeCombat

static var instance: InterfaceEquipeCombat

@onready var bouton_fermer: Button = $BoutonFermer

enum State {OVERWORLD, OBJET, BATTLE, BATTLE_KO}

var state = State.OVERWORLD

var peut_modif_equipe: bool = true

signal poke_choisi

signal interface_fermee

func _ready():
	visible = false
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		slot.p_index = i
	actualiser_interface()
	bouton_fermer.pressed.connect(_on_bouton_fermer_pressed)

func _init() -> void:
	instance = self

func ouvrir():
	visible = true
	actualiser_interface()

func fermer():
	visible = false
	interface_fermee.emit()

func actualiser_interface():
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		if i < Global.equipe_objets.size():
			slot.actualiser(Global.equipe_objets[i])
		else:
			slot.actualiser(null)

func tout_mettre_ignore():
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		if i < Global.equipe_objets.size():
			slot.sub_viewport_container.mouse_filter = Control.MOUSE_FILTER_IGNORE

func tout_mettre_pass():
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		if i < Global.equipe_objets.size():
			slot.sub_viewport_container.mouse_filter = Control.MOUSE_FILTER_PASS

func fermer_tous_les_menus():
	for slot in $Slots.get_children():
		slot._on_retour_pressed()

func _on_bouton_fermer_pressed():
	if state == State.BATTLE_KO: return
	fermer()
