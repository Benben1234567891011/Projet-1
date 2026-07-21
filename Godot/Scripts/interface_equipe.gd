extends CanvasLayer
class_name InterfaceEquipe

static var instance: InterfaceEquipe

var premier_selectionne: int = -1 # [+] Stocke l'index du 1er poke cliqué

@onready var bouton_fermer: Button = $BoutonFermer

func _ready():
	visible = false
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		slot.p_index = i
		slot.pressed.connect(func(): _on_slot_clique(i))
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

func _on_slot_clique(idx: int):
	if premier_selectionne == -1:
		if idx < Global.equipe_objets.size():
			premier_selectionne = idx
			print("Sélection : ", Global.equipe_objets[idx].nom)
	else:
		Global.permuter_pokemon_equipe(premier_selectionne, idx)
		premier_selectionne = -1
		actualiser_interface()
